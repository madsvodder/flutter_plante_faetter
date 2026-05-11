import 'package:flutter/material.dart';
import 'package:flutter_plante_faetter/main.dart';
import 'package:flutter_plante_faetter/models/plant.dart';
import 'package:flutter_plante_faetter/screens/plant_overview.dart';
import 'package:flutter_plante_faetter/services/backend_service.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AllPlantsOverview extends StatefulWidget {
  const AllPlantsOverview({super.key});

  @override
  State<AllPlantsOverview> createState() => _AllPlantsOverviewState();
}

class _AllPlantsOverviewState extends State<AllPlantsOverview> {
  final BackendService _backendService = getIt<BackendService>();
  List<Plant> _plants = [];
  bool _isLoading = true;

  Future<void> refreshPlants() async {
    setState(() => _isLoading = true);
    _plants = await _backendService.fetchPlants();
    setState(() {
      _isLoading = false;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Plants refreshed 🌿')),
      );
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => refreshPlants());
  }

  void navigateToPlant(Plant plant) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PlantOverview(plant: plant)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F9F1),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: refreshPlants,
        color: const Color(0xFF3A7D44),
        child: CustomScrollView(
          slivers: [
            // Big decorative header
            SliverToBoxAdapter(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2D5A27), Color(0xFF3A7D44)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(36),
                    bottomRight: Radius.circular(36),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '🌿',
                      style: TextStyle(fontSize: 40),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'My Plants',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${_plants.length} plant${_plants.length == 1 ? '' : 's'} being monitored',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.75),
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // Section label
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'All plants',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade500,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 10)),

            // Plant cards
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final plant = _plants[index];
                    return _PlantCard(
                      plant: plant,
                      onTap: () => navigateToPlant(plant),
                    );
                  },
                  childCount: _plants.length,
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ),
      ),
    );
  }
}

class _PlantCard extends StatelessWidget {
  final Plant plant;
  final VoidCallback onTap;

  const _PlantCard({required this.plant, required this.onTap});

  // Cycle through a few soft greens for variety
  static const _cardColors = [
    Color(0xFFDCEFD8),
    Color(0xFFD4EAD0),
    Color(0xFFCBE8C5),
    Color(0xFFE2F0DD),
  ];

  @override
  Widget build(BuildContext context) {
    final color = _cardColors[plant.id % _cardColors.length];

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Row(
              children: [
                // Icon circle
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3A7D44).withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: FaIcon(
                      FontAwesomeIcons.seedling,
                      color: Color(0xFF2D5A27),
                      size: 22,
                    ),
                  ),
                ),
                const SizedBox(width: 16),

                // Name & subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plant.plantName,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A3A1F),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Tap to view readings',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),

                // Arrow
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF3A7D44),
                  size: 26,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}