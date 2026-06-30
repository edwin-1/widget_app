import 'package:flutter/material.dart';

class MenuItems {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  const MenuItems({
    required this.title, 
    required this.subTitle, 
    required this.link, 
    required this.icon
  });
}

const appMenuItems = <MenuItems>[

  MenuItems(
    title: 'Botones', 
    subTitle: 'Varios botones en flutter', 
    link: '/buttons', 
    icon: Icons.smart_button_outlined
  ),

  MenuItems(
    title: 'Tarjetas', 
    subTitle: 'Un contenedor estilizado', 
    link: '/cards', 
    icon: Icons.credit_card
  ),

  MenuItems(
    title: 'Progress Indicators', 
    subTitle: 'Generales y Controlados', 
    link: '/progress', 
    icon: Icons.refresh_rounded
  ),

  MenuItems(
    title: 'Snackbars y dialogos', 
    subTitle: 'Indicadores en pantalla', 
    link: '/snackbars', 
    icon: Icons.info_outline
  ),

  MenuItems(
    title: 'Animated Container', 
    subTitle: 'Stateful widget', 
    link: '/animated', 
    icon: Icons.check_box_outline_blank_rounded
  ),

  MenuItems(
    title: 'UI controls + tiles', 
    subTitle: 'Una serie de controles de flutter', 
    link: '/ui-controls', 
    icon: Icons.car_rental_outlined
  ),

  MenuItems(
    title: 'Introduccion a la aplicacion', 
    subTitle: 'Tutorial introductorio', 
    link: '/tutorial', 
    icon: Icons.accessible_rounded
  ),

  MenuItems(
    title: 'InfiniteScroll y Pull', 
    subTitle: 'Listas infinitas y pull to resfrest', 
    link: '/infinite', 
    icon: Icons.list_alt_rounded
  ),

  MenuItems(
    title: 'Counter', 
    subTitle: 'contador de numeros', 
    link: '/counter', 
    icon: Icons.add,
  ),

  MenuItems(
    title: 'Tema colores', 
    subTitle: 'Tema para cambiar colores', 
    link: '/theme-screen', 
    icon: Icons.color_lens_outlined,
  ),


];