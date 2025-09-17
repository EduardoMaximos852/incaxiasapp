import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/app/domain/entities/attraction.dart';
import 'package:myapp/app/domain/entities/category.dart';
import 'package:myapp/app/presentation/viewmodels/home_viewmodel.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<HomeViewModel>(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, viewModel.featuredAttraction),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    viewModel.mainTitle,
                    style: theme.textTheme.displayMedium,
                  ),
                  const SizedBox(height: 24),
                  _buildCategoryGrid(context, viewModel.categories),
                  const SizedBox(height: 24),
                  Text(
                    viewModel.attractionsByNeighborhoodTitle,
                    style: theme.textTheme.displaySmall,
                  ),
                  Text(viewModel.attractionsByNeighborhoodSubtitle),
                  const SizedBox(height: 16),
                  _buildAttractionList(viewModel.attractionsByNeighborhood),
                  const SizedBox(height: 24),
                  Text(
                    viewModel.recentAttractionsTitle,
                    style: theme.textTheme.displaySmall,
                  ),
                  Text(viewModel.recentAttractionsSubtitle),
                  const SizedBox(height: 16),
                  _buildRecentAttractionList(viewModel.recentAttractions),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomAppBar(context),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/add_attraction'),
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildHeader(BuildContext context, Attraction attraction) {
    return Stack(
      children: [
        Image.asset(
          attraction.image,
          height: 250,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Positioned(
          top: 40,
          right: 16,
          child: IconButton(
            icon: const Icon(
              Icons.qr_code_scanner,
              color: Colors.white,
              size: 30,
            ),
            onPressed: () => context.go('/qr_scanner'),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryGrid(BuildContext context, List<Category> categories) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return _buildCategoryItem(context, category);
      },
    );
  }

  Widget _buildCategoryItem(BuildContext context, Category category) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: () => context.go('/category/${category.name}'),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: theme.colorScheme.primary.withAlpha(25),
            child: Icon(category.icon, size: 30, color: theme.primaryColor),
          ),
          const SizedBox(height: 8),
          Text(
            category.name,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildAttractionList(List<Attraction> attractions) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: attractions.length,
        itemBuilder: (context, index) {
          final attraction = attractions[index];
          return _buildAttractionCard(attraction);
        },
      ),
    );
  }

  Widget _buildAttractionCard(Attraction attraction) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: Image.asset(
              attraction.image,
              height: 120,
              width: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            attraction.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentAttractionList(List<Attraction> attractions) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: attractions.length,
      itemBuilder: (context, index) {
        final attraction = attractions[index];
        return _buildRecentAttractionCard(attraction);
      },
    );
  }

  Widget _buildRecentAttractionCard(Attraction attraction) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                attraction.image,
                height: 80,
                width: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    attraction.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(attraction.category),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(attraction.rating.toString()),
                      const Icon(Icons.star, size: 16, color: Colors.amber),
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

  BottomAppBar _buildBottomAppBar(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildBottomAppBarItem(
            context,
            icon: Icons.home,
            route: '/',
            label: 'Início',
          ),
          _buildBottomAppBarItem(
            context,
            icon: Icons.explore,
            route: '/discover',
            label: 'Descobrir',
          ),
          const SizedBox(width: 48), // The space for the FAB
          _buildBottomAppBarItem(
            context,
            icon: Icons.favorite,
            route: '/favorites',
            label: 'Favoritos',
          ),
          _buildBottomAppBarItem(
            context,
            icon: Icons.person,
            route: '/profile',
            label: 'Perfil',
          ),
        ],
      ),
    );
  }

  Widget _buildBottomAppBarItem(
    BuildContext context, {
    required IconData icon,
    required String route,
    required String label,
  }) {
    final bool isCurrentRoute = ModalRoute.of(context)?.settings.name == route;
    final theme = Theme.of(context);

    return IconButton(
      icon: Icon(
        icon,
        color: isCurrentRoute ? theme.primaryColor : Colors.grey,
      ),
      onPressed: () => context.go(route),
      tooltip: label,
    );
  }
}
