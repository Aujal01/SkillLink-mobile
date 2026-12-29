import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/network/api_client.dart';
import '../../models/gig_model.dart';
import '../../repositories/gig_repository.dart';
import '../../viewmodels/gig_discovery_viewmodel.dart';

class DiscoveryScreen extends StatelessWidget {
  const DiscoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          GigDiscoveryViewModel(GigRepository(ApiClient()))..loadGigs(),
      child: const _DiscoveryView(),
    );
  }
}

class _DiscoveryView extends StatelessWidget {
  const _DiscoveryView();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<GigDiscoveryViewModel>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Explore services',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              const Text('Find a helpful peer in your neighborhood.',
                  style: TextStyle(color: Color(0xFF68736B))),
              const SizedBox(height: 16),
              TextField(
                onChanged: viewModel.setQuery,
                decoration: const InputDecoration(
                  hintText: 'Search services or people',
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: Icon(Icons.tune),
                ),
              ),
              const SizedBox(height: 13),
              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: viewModel.categories.map((category) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 7),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: viewModel.category == category,
                        selectedColor: AppColors.primary,
                        backgroundColor: const Color(0xFFF1F5F2),
                        labelStyle: TextStyle(
                          color: viewModel.category == category
                              ? Colors.white
                              : AppColors.slate,
                          fontSize: 11,
                        ),
                        onSelected: (_) => viewModel.setCategory(category),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: viewModel.isLoading
              ? const Center(child: CircularProgressIndicator())
              : viewModel.error != null
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child:
                            Text('Could not load services: ${viewModel.error}'),
                      ),
                    )
                  : viewModel.filteredGigs.isEmpty
                      ? const Center(
                          child: Text('No services found. Try another search.'))
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 7, 16, 16),
                          itemCount: viewModel.filteredGigs.length,
                          itemBuilder: (context, index) =>
                              _GigCard(gig: viewModel.filteredGigs[index]),
                        ),
        ),
      ],
    );
  }
}

class _GigCard extends StatelessWidget {
  const _GigCard({required this.gig});

  final GigModel gig;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
      child: Padding(
        padding: const EdgeInsets.all(13),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF3ED),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(_iconFor(gig.category), color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(gig.category.toUpperCase(),
                      style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(gig.title,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('${gig.provider} · ${gig.location}',
                      style: const TextStyle(
                          fontSize: 11, color: Color(0xFF68736B))),
                  const SizedBox(height: 7),
                  Text(gig.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, height: 1.35)),
                  const SizedBox(height: 9),
                  Row(
                    children: [
                      const Icon(Icons.star,
                          size: 15, color: Color(0xFFE4A72E)),
                      const SizedBox(width: 3),
                      Text('${gig.rating}',
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w600)),
                      const Spacer(),
                      Text('NPR ${gig.priceNpr}',
                          style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconFor(String category) {
    switch (category.toLowerCase()) {
      case 'design':
        return Icons.palette_outlined;
      case 'home services':
        return Icons.home_repair_service_outlined;
      case 'tutoring':
        return Icons.menu_book_outlined;
      case 'photography':
        return Icons.camera_alt_outlined;
      case 'writing':
        return Icons.edit_outlined;
      default:
        return Icons.auto_awesome_outlined;
    }
  }
}
