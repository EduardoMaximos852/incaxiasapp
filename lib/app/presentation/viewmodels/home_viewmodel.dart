import 'package:flutter/material.dart';
import 'package:myapp/app/domain/entities/attraction.dart';
import 'package:myapp/app/domain/entities/category.dart';

class HomeViewModel extends ChangeNotifier {
  final String mainTitle = 'O melhor do turismo em Caxias!';
  final String attractionsByNeighborhoodTitle = 'Atrativos por bairros';
  final String attractionsByNeighborhoodSubtitle =
      'Vamos descobrir o que é mais interessante';
  final String recentAttractionsTitle = 'Atrativos recentes';
  final String recentAttractionsSubtitle = 'O que isso poderia acontecer';

  final Attraction featuredAttraction = Attraction(
    name: 'Oktoberfest',
    image: 'assets/images/oktoberfest.jpeg',
    category: 'Eventos',
    rating: 4.8,
  );

  final List<Category> categories = [
    Category(name: 'Bares e Pubs', icon: Icons.local_bar),
    Category(name: 'Compras', icon: Icons.shopping_cart),
    Category(name: 'Eventos', icon: Icons.event),
    Category(name: 'Gastronomia', icon: Icons.restaurant),
    Category(name: 'Hospedagem', icon: Icons.hotel),
    Category(name: 'Roteiros', icon: Icons.map),
    Category(name: 'Serviços', icon: Icons.work),
    Category(name: 'Mais', icon: Icons.more_horiz),
  ];

  final List<Attraction> attractionsByNeighborhood = [
    Attraction(
      name: 'Novembro',
      image: 'assets/images/novembro.jpg',
      category: 'Bairro',
      rating: 4.5,
    ),
    Attraction(
      name: 'Bom Pastor',
      image: 'assets/images/bom_pastor.jpg',
      category: 'Bairro',
      rating: 4.2,
    ),
    Attraction(
      name: 'Casa de Pedra',
      image: 'assets/images/casa_de_pedra.jpg',
      category: 'Bairro',
      rating: 4.9,
    ),
  ];

  final List<Attraction> recentAttractions = [
    Attraction(
      name: 'Na Montanha Eco Space',
      image: 'assets/images/na_montanha.jpg',
      category: 'Hospedagem',
      rating: 4.7,
    ),
  ];
}
