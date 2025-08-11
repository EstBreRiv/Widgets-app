import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MenuItems {
  final String title;
  final String subTile;
  final String link;
  final IconData icon;

  const MenuItems({
    required this.title,
    required this.subTile,
    required this.link,
    required this.icon,
  });
}

const appMenuItems = <MenuItems>[
  MenuItems(
    title: 'Botones',
    subTile: 'Varios botones en Flutter',
    link: '/buttons',
    icon: Icons.smart_button_outlined,
  ),

  
  MenuItems(
    title: 'Tarjetas',
    subTile: 'Un contenedor estilizado',
    link: '/card',
    icon: Icons.credit_card,
  ),
];
