import 'package:flutter/material.dart';

class MenuItems {
  final String title;
  final String subtitle;
  final String link;
  final IconData icon;
  const MenuItems({
    required this.title,
    required this.subtitle,
    required this.link,
    required this.icon,
  });
}

const appMenuItems = <MenuItems>[
  MenuItems(
    title: 'Botones',
    subtitle: 'Varios botones en Flutter',
    link: '/buttons',
    icon: Icons.smart_button_outlined,
  ),
  MenuItems(
    title: 'Tarjetas',
    subtitle: 'Un contenedor estilizada',
    link: '/cards',
    icon: Icons.credit_card,
  ),
  MenuItems(
    title: 'Progress Indicators',
    subtitle: 'Indicadores de progreso en Flutter',
    link: '/progress',
    icon: Icons.refresh_rounded,
  ),
  MenuItems(
    title: 'Snackbars & Dialogs',
    subtitle: 'Snackbars & Dialogs en Flutter',
    link: '/snackbars',
    icon: Icons.chat_bubble_outline,
  ),
  MenuItems(
    title: 'Animated container',
    subtitle: 'Animaciones en Flutter (Stateful Widgets animados)',
    link: '/animated',
    icon: Icons.animation
  ),
  MenuItems(
    title:'UI Controls + Tiles',
    subtitle: 'Controles de UI en Flutter',
    link: '/ui-controls',
    icon: Icons.control_camera,
  ),
  MenuItems(
    title: 'Introduction App',
    subtitle: 'Introduccion a la app',
    link: '/tutorial',
    icon: Icons.school,
  ),
  MenuItems(
    title: 'Infinite Scroll',
    subtitle: 'Infinite Scroll en Flutter',
    link: '/infinite-scroll',
    icon: Icons.screen_rotation_alt,
  ),
  MenuItems(
    title: 'Counter Riverpod',
    subtitle: 'Counter Riverpod en Flutter',
    link: '/counter',
    icon: Icons.countertops_outlined,
  ),
  MenuItems(
    title: 'Theme Changer',
    subtitle: 'Theme Changer en Flutter con Riverpod',
    link: '/theme-changer',
    icon: Icons.color_lens_outlined,
  ),
];
