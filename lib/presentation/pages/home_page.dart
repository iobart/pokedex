import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/pokedex_card.dart';
import '../widgets/skeleton_loader.dart';
import '../providers/pokemon_provider.dart';
import '../providers/favorites_provider.dart';
import 'error_page.dart';
import 'favorites_page.dart';
import 'pokemon_detail_page.dart';
import 'profile_page.dart';
import 'regions_page.dart';
import '../../main.dart';
import '../../core/constants/app_config.dart';

const List<Map<String, dynamic>> kPokemonTypes = [
  {'name': 'normal', 'label': 'Normal'},
  {'name': 'fire', 'label': 'Fuego'},
  {'name': 'water', 'label': 'Agua'},
  {'name': 'electric', 'label': 'Eléctrico'},
  {'name': 'grass', 'label': 'Planta'},
  {'name': 'ice', 'label': 'Hielo'},
  {'name': 'fighting', 'label': 'Lucha'},
  {'name': 'poison', 'label': 'Veneno'},
  {'name': 'ground', 'label': 'Tierra'},
  {'name': 'flying', 'label': 'Volador'},
  {'name': 'psychic', 'label': 'Psíquico'},
  {'name': 'bug', 'label': 'Bicho'},
  {'name': 'rock', 'label': 'Roca'},
  {'name': 'ghost', 'label': 'Fantasma'},
  {'name': 'dragon', 'label': 'Dragón'},
  {'name': 'steel', 'label': 'Acero'},
  {'name': 'fairy', 'label': 'Hada'},
];

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  final List _items = <dynamic>[]; // holds PokemonModel
  final List _allItems = <dynamic>[]; // all loaded pokemons for filtering
  final Set<String> _selectedTypes = <String>{}; // selected filter types
  int _offset = 0;
  final int _limit = 20;
  bool _isLoading = false;
  String _searchQuery = '';
  int _selectedIndex = 0;
  StreamSubscription? _loadingSubscription;

  @override
  void dispose() {
    _loadingSubscription?.cancel();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadInitialPage();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200 && !_isLoading) {
        _offset += _limit;
        _loadPage(_offset);
      }
    });
  }

  Future<void> _loadInitialPage() async {
    setState(() {
      _isLoading = true;
      _items.clear();
      _allItems.clear();
    });

    try {
      final repo = ref.read(pokemonRepositoryProvider);
      final stream = repo.fetchPokemonsProgressive(offset: _offset, limit: _limit, batchSize: 5);

      _loadingSubscription = stream.listen(
        (batch) {
          if (!mounted) return;
          setState(() {
            _items.clear();
            _items.addAll(batch);
            _allItems.clear();
            _allItems.addAll(batch);
          });
        },
        onDone: () {
          if (!mounted) return;
          setState(() {
            _isLoading = false;
          });
          if (_items.isEmpty) {
            _showErrorPage();
          }
        },
        onError: (error) {
          if (!mounted) return;
          setState(() {
            _isLoading = false;
          });
          _showErrorPage();
        },
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      _showErrorPage();
    }
  }
  
  void _showErrorPage() {
    navigatorKey.currentState?.pushReplacement(
      MaterialPageRoute(
        builder: (_) => ErrorPage(
          onRetry: () {
            navigatorKey.currentState?.pushReplacement(
              MaterialPageRoute(builder: (_) => const HomePage()),
            );
          },
          title: 'Sin conexión',
          imagePath: AssetKey.pescadoImage,
          description: 'No pudimos cargar la información en este momento. Verifica tu conexión o intenta nuevamente más tarde.',
        ),
      ),
    );
  }

  Future<void> _loadPage(int offset) async {
    setState(() {
      _isLoading = true;
    });
    try {
      final provider = pokemonListProvider(offset: offset, limit: _limit);
      final page = await ref.read(provider.future);
      setState(() {
        _items.addAll(page);
        _allItems.addAll(page);
      });
    } catch (e) {
      debugPrint('Error loading more pokémon: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterPokemons(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
      _applyFilters();
    });
  }

  void _applyFilters() {
    if (_searchQuery.isEmpty && _selectedTypes.isEmpty) {
      _items.clear();
      _items.addAll(_allItems);
    } else {
      _items.clear();
      _items.addAll(_allItems.where((pokemon) {
        final matchesSearch = _searchQuery.isEmpty ||
            pokemon.name.toLowerCase().contains(_searchQuery);

        final matchesType = _selectedTypes.isEmpty ||
            (pokemon.typeNames != null &&
             pokemon.typeNames!.any((type) => _selectedTypes.contains(type.toLowerCase())));

        return matchesSearch && matchesType;
      }).toList());
    }
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final tempSelectedTypes = Set<String>.from(_selectedTypes);
        
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              padding: const EdgeInsets.all(20),
              height: MediaQuery.of(context).size.height * 0.6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Filtrar por tipo',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 2.5,
                      ),
                      itemCount: kPokemonTypes.length,
                      itemBuilder: (context, index) {
                        final typeData = kPokemonTypes[index];
                        final typeName = typeData['name'] as String;
                        final typeLabel = typeData['label'] as String;
                        final isSelected = tempSelectedTypes.contains(typeName);
                        
                        return GestureDetector(
                          onTap: () {
                            setModalState(() {
                              if (isSelected) {
                                tempSelectedTypes.remove(typeName);
                              } else {
                                tempSelectedTypes.add(typeName);
                              }
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected 
                                  ? const Color(0xFFEF5350).withOpacity(0.1)
                                  : Colors.grey[100],
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isSelected 
                                    ? const Color(0xFFEF5350)
                                    : Colors.grey[300]!,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: Text(
                                      typeLabel,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: isSelected 
                                            ? FontWeight.bold 
                                            : FontWeight.normal,
                                        color: isSelected 
                                            ? const Color(0xFFEF5350)
                                            : Colors.black87,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: Icon(
                                    isSelected 
                                        ? Icons.check_box 
                                        : Icons.check_box_outline_blank,
                                    color: isSelected 
                                        ? const Color(0xFFEF5350)
                                        : Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: Colors.grey),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Cancelar',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _selectedTypes.clear();
                              _selectedTypes.addAll(tempSelectedTypes);
                              _applyFilters();
                            });
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFEF5350),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Aplicar',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _clearFilters() {
    setState(() {
      _selectedTypes.clear();
      _searchController.clear();
      _searchQuery = '';
      _applyFilters();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 16),
            child: SafeArea(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextField(
                            controller: _searchController,
                            onChanged: _filterPokemons,
                            decoration: InputDecoration(
                              hintText: 'Procurar Pokémon...',
                              prefixIcon: const Icon(Icons.search, color: Colors.grey),
                              suffixIcon: _searchQuery.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(Icons.clear, color: Colors.grey),
                                      onPressed: () {
                                        _searchController.clear();
                                        _filterPokemons('');
                                      },
                                    )
                                  : null,
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: _showFilterBottomSheet,
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: _selectedTypes.isNotEmpty
                                ? const Color(0xFFEF5350)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _selectedTypes.isNotEmpty
                                  ? const Color(0xFFEF5350)
                                  : Colors.grey[300]!,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.filter_list,
                            color: _selectedTypes.isNotEmpty
                                ? Colors.white
                                : Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_selectedTypes.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEF5350).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.check_circle,
                                size: 16,
                                color: Color(0xFFEF5350),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Se encontraron ${_items.length} resultados',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFFEF5350),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ..._selectedTypes.map((type) {
                          final typeLabel = kPokemonTypes.firstWhere(
                            (t) => t['name'] == type,
                            orElse: () => {'label': type},
                          )['label'] as String;

                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF5350).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFEF5350),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  typeLabel,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFFEF5350),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedTypes.remove(type);
                                      _applyFilters();
                                    });
                                  },
                                  child: const Icon(
                                    Icons.close,
                                    size: 14,
                                    color: Color(0xFFEF5350),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        GestureDetector(
                          onTap: _clearFilters,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.close,
                                  size: 14,
                                  color: Colors.black54,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Quitar filtro',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          Expanded(
            child: _isLoading && _items.isEmpty
                ? ListView.builder(
                    controller: _scrollController,
                    itemCount: 10,
                    padding: const EdgeInsets.all(16),
                    itemBuilder: (context, index) {
                      return const PokemonCardSkeleton();
                    },
                  )
                : _items.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 80,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'No se encontraron Pokémon',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                    controller: _scrollController,
                    itemCount: _items.length + (_isLoading ? 1 : 0),
                    padding: const EdgeInsets.all(16),
                    itemBuilder: (context, index) {
                      if (index < _items.length) {
                        final pokemon = _items[index];
                        final favorites = ref.watch(favoritesProvider);
                        final isFavorite = favorites.any((p) => p.id == pokemon.id);
                        if (pokemon.typeNames == null || pokemon.imageUrl == null) {
                          return const PokemonCardSkeleton();
                        }
                        return PokedexCard(
                          pokemon: pokemon,
                          isFavorite: isFavorite,
                          onToggleFavorite: () {
                            ref.read(favoritesProvider.notifier).toggleFavorite(pokemon);
                          },
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PokemonDetailPage(
                                  pokemonName: pokemon.name,
                                ),
                              ),
                            );
                          },
                        );
                      }
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 0) {
            setState(() => _selectedIndex = 0);
          } else if (index == 1) {
            setState(() => _selectedIndex = 1);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const RegionsPage()),
              (route) => route.isFirst,
            );
          } else if (index == 2) {
            setState(() => _selectedIndex = 2);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesPage()),
              (route) => route.isFirst,
            );
          } else if (index == 3) {
            setState(() => _selectedIndex = 3);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
              (route) => route.isFirst,
            );
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFEF5350),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.apps),
            label: 'Pokedex',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: 'Regiones',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
