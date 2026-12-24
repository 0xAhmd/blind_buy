import 'package:flutter/material.dart';

import '../assets.dart';
import 'models.dart';


const bleuDeChanel = Product(
  brand: 'CHANEL',
  name: 'Bleu de Chanel',
  tint: Color(0xFF14375E),
  image: AppAssets.bleuHero,
  hero: AppAssets.bleuHero,
);
const hawasIce = Product(brand: 'AL-RASASI', name: 'Hawas Ice', tint: Color(0xFF1F6A8F), image: AppAssets.hawasIce);
const oudWood = Product(brand: 'TOM FORD', name: 'Oud Wood EDP', tint: Color(0xFFB8651B), image: AppAssets.oudWood);
const hommeIntense = Product(brand: 'DIOR', name: 'Homme Intense', tint: Color(0xFF8A5A14), image: AppAssets.onboarding2);
const pacificChill = Product(brand: 'LOUIS VUITTON', name: 'Pacific Chill', tint: Color(0xFF2E8F8A), image: AppAssets.pacificChill);
const leBeauNarcisse = Product(brand: 'JEAN PAUL GAULTIER', name: 'Le Beau Narcisse', tint: Color(0xFF2F7FA6), image: AppAssets.jeanPaulGaultier);
const godOfFire = Product(brand: 'STEPHANE HUMBERT LUCAS', name: 'God of Fire', tint: Color(0xFF2C6E7A), image: AppAssets.godOfFire);
const aventus = Product(brand: 'CREED', name: 'Aventus', tint: Color(0xFF4A4F58), image: AppAssets.aventus);

// Dior products for the brand page.
const hommeCologne = Product(brand: 'DIOR', name: 'Homme Cologne', tint: Color(0xFF4A7FB0), image: AppAssets.hommeCologne);
const sauvageElixir = Product(brand: 'DIOR', name: 'Sauvage Elixir', tint: Color(0xFF1F3552), image: AppAssets.sauvageElixir);
const missDior = Product(brand: 'DIOR', name: 'Miss Dior', tint: Color(0xFFB04A6E), image: AppAssets.missDior);

const products = [oudWood, hommeIntense, hawasIce, bleuDeChanel, leBeauNarcisse, godOfFire];
const trendingProducts = [bleuDeChanel, hawasIce, oudWood, hommeIntense];
const wishlistProducts = [hawasIce, hommeIntense, pacificChill, bleuDeChanel, leBeauNarcisse, aventus];
const cartItems = [hommeIntense, bleuDeChanel, godOfFire];
const diorProducts = [hommeCologne, hommeIntense, sauvageElixir, missDior];

// ---- Product details ------------------------------------------------------

const noteFilters = ['citrus', 'woody', 'aromatic', 'smoky', 'fresh spicy'];

const scentPyramid = <String, List<String>>{
  'Top': ['Grapefruit', 'Lemon', 'Mint', 'Pink Pepper'],
  'Heart': ['Ginger', 'Jasmine'],
  'Base': ['Sandalwood', 'Patchouli'],
};

const mainAccords = [
  Accord('Aquatic', 0.88),
  Accord('Fresh', 0.78),
  Accord('Aromatic', 0.60),
  Accord('Spicy', 0.38),
  Accord('Woody', 0.42),
];

const brandBlurb =
    'Dior (Christian Dior) is a premier French luxury fashion house renowned for its timeless '
    'elegance, high-fashion couture, iconic handbags, and best-selling beauty collections. '
    'Founded in 1946, the brand revolutionized women\'s fashion with the "New Look" and '
    'continues to define modern global luxury today.';

// ---- Orders / tracking ----------------------------------------------------

const orders = [
  Order(id: 'BB-4892', date: 'May 6, 2026', status: OrderStatus.shipped, product: hommeIntense, quantity: 1),
  Order(id: 'BB-4891', date: 'May 6, 2026', status: OrderStatus.delivered, product: bleuDeChanel, quantity: 2),
];

const trackingEvents = [
  TrackingEvent(title: 'In Transit', place: 'Philadelphia, PA - Sortation Facility', time: 'Today at 6:32 PM'),
  TrackingEvent(title: 'Departed Facility', place: 'Chicago, IL - Distribution Center', time: 'March 14 at 11:45 PM'),
  TrackingEvent(title: 'In Transit', place: 'Denver, CO - Sortation Facility', time: 'March 14 at 11:41 AM'),
  TrackingEvent(title: 'Package Shipped', place: 'Los Angeles, CA - Origin Facility', time: 'March 14 at 5:30 AM'),
  TrackingEvent(title: 'Order Processed', place: 'Atary Fulfillment Center', time: 'March 13 at 3:45 PM'),
];

// ---- Notifications --------------------------------------------------------

const notificationGroups = ['Today', 'Yesterday', 'This Week'];

const notifications = [
  AppNotification(
    group: 'Today',
    icon: Icons.inventory_2_outlined,
    title: 'Your order has shipped',
    message: 'Louis Vuitton Imagination 100ml is on its way. Expected delivery May 10.',
    time: '1 hr ago',
  ),
  AppNotification(
    group: 'Today',
    icon: Icons.auto_awesome,
    title: 'New drop — Limited Stock',
    message: 'Roja Parfums Elysium just landed. Only 12 bottles available.',
    time: '4 hr ago',
  ),
  AppNotification(
    group: 'Yesterday',
    icon: Icons.star_rounded,
    title: 'Gojo, leave a review',
    message: 'How are you finding Creed Aventus? Share your thoughts with the community.',
    time: 'Yesterday, 3:42 PM',
  ),
  AppNotification(
    group: 'This Week',
    icon: Icons.article_outlined,
    title: 'New article published',
    message: 'EDT vs EDP vs Parfum: What\'s the actual difference? Read now in Learn.',
    time: 'Friday, 3:42 PM',
  ),
  AppNotification(
    group: 'This Week',
    icon: Icons.local_offer_outlined,
    title: 'Weekend offer: 15% off samples',
    message: 'Try before you commit. All sample sets 15% off this weekend only.',
    time: 'Wednesday, 3:42 PM',
  ),
];

// ---- Learn ----------------------------------------------------------------

const articles = [
  Article(category: 'Featured Articles', title: 'Why Oud is the most expensive ingredient in perfumery', readTime: '6 min read'),
  Article(category: 'Beginner', title: 'EDT vs EDP vs Parfum — What\'s the Difference?'),
  Article(category: 'Buying Guide', title: 'The Blind Buy Bible: How to Buy Without Smelling', readTime: '8 min read'),
];

// ---- Checkout -------------------------------------------------------------

/// (title, subtitle, price label, shipping cost)
const deliveryOptions = [
  ('Standard Delivery', '3–5 business days', 'Free', 0.0),
  ('Express Delivery', 'Next business day', '+\$10', 10.0),
];

const addresses = [
  Address(
    name: 'Gojo Satoru',
    line: '14 Al Haram Street, Apt 6B Giza, Cairo Governorate, 12511 Egypt',
    label: 'Home',
  ),
  Address(
    name: 'Gojo Satoru',
    line: 'Smart Village, Bldg B2 6th of October City, 12577 Egypt',
    label: 'Work',
  ),
];

const savedCards = [
  SavedCard(title: 'Visa ending in 2345', expiry: 'Expires 09/27', isDefault: true),
  SavedCard(title: 'Mastercard ending in 2034', expiry: 'Expires 03/30'),
];
