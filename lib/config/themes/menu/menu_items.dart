import 'package:flutter/material.dart';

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
    link: '/cards',
    icon: Icons.credit_card,
  ),

  MenuItems(
    title: 'Progress Indicators',
    subTile: 'Indicadores de progreso',
    link: '/progress',
    icon: Icons.replay_circle_filled,
  ),

  MenuItems(
    title: 'Snack Bars',
    subTile: 'Snack bars',
    link: '/snackbar',
    icon: Icons.settings_applications_sharp,
  ),


  MenuItems(
    title: 'Animated container',
    subTile: 'Watch animations',
    link: '/animated',
    icon: Icons.animation,
  ),


  MenuItems(
    title: 'UI Controls',
    subTile: 'Control the desing',
    link: '/uicontrol',
    icon: Icons.control_camera_rounded,
  ),


  MenuItems(
    title: 'App Tutorial',
    subTile: 'What the app tutorial',
    link: '/tutorial',
    icon: Icons.generating_tokens_outlined,
  ),
];
