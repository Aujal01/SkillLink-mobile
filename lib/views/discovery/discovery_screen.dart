import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/network/api_client.dart';
import '../../repositories/gig_repository.dart';
import '../../viewmodels/gig_discovery_viewmodel.dart';

class DiscoveryScreen extends StatelessWidget {
  const DiscoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GigDiscoveryViewModel(GigRepository(ApiClient()))
        ..loadGigs(),
      child: const _DiscoveryView(),
    );
  }
}

class _DiscoveryView extends StatelessWidget {
  const _DiscoveryView();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<GigDiscoveryViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Discover services')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search services or locations',
                border: OutlineInputBorder(),
              ),
              onChanged: viewModel.setQuery,
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: viewModel.categories.map((category) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: viewModel.category == category,
                    onSelected: (_) => viewModel.setCategory(category),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: viewModel.isLoading
                ? const Center(child: CircularProgressIndicator())
                : viewModel.error != null
                    ? Center(child: Text('Could not load services: ${viewModel.error}'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: viewModel.filteredGigs.length,
                        itemBuilder: (context, index) {
                          final gig = viewModel.filteredGigs[index];
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(child: Text(gig.emoji)),
                              title: Text(gig.title),
                              subtitle: Text(
                                '${gig.provider} · ${gig.location}\n'
                                'NPR ${gig.priceNpr} · ★ ${gig.rating}',
                              ),
                              isThreeLine: true,
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
