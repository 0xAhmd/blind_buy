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
  Article(
    category: 'Featured Articles',
    title: 'Why Oud is the most expensive ingredient in perfumery',
    readTime: '6 min read',
    body: [
      'Oud, also called agarwood, is not a flower or a wood you can simply harvest. It comes from the Aquilaria tree, and it only becomes valuable after the tree is infected by a particular mould.',
      'To protect itself, the tree fills its heartwood with a dark, resinous substance. That resin is what perfumers distil into oud oil. A healthy tree with no infection has almost none of it.',
      'The process is slow and unpredictable. It can take decades for a tree to produce a meaningful amount of resin, and only a fraction of wild trees ever do. Over-harvesting has made wild agarwood rare, and its trade is now controlled in many countries.',
      'Quality also varies a lot. Oil from old, wild resin smells deep, leathery and slightly sweet, while cheaper or synthetic oud tends to smell flat and smoky. That gap in quality is a big part of the gap in price.',
      'This is why a small bottle of real oud fragrance can cost more than a larger bottle of almost anything else. When you shop for oud, look at how it is blended. It is often softened with rose, amber or vanilla, which makes the strong note easier to wear.',
    ],
  ),
  Article(
    category: 'Beginner',
    title: "EDT vs EDP vs Parfum — What's the Difference?",
    body: [
      'The difference between Eau de Toilette, Eau de Parfum and Parfum is mainly how much fragrance oil is mixed into the alcohol. More oil means a stronger scent that usually lasts longer.',
      'Eau de Toilette (EDT) usually contains about 5 to 15 percent fragrance oil. It feels lighter and fresher, which is why it suits warm weather and daytime. Expect a few hours of wear.',
      'Eau de Parfum (EDP) usually contains about 15 to 20 percent. It sits closer to the skin, lasts longer, and is a good all-round choice.',
      'Parfum, sometimes called extrait, is usually 20 to 30 percent or more. It is the richest and longest-lasting, and a small amount goes a long way.',
      'These ranges are guidelines, not rules, because every brand sets its own. The same name in a different concentration can also smell different, not just stronger, since perfumers rebalance the notes. If you are buying blind, EDP is a safe middle ground.',
    ],
  ),
  Article(
    category: 'Buying Guide',
    title: 'The Blind Buy Bible: How to Buy Without Smelling',
    readTime: '8 min read',
    body: [
      'Buying a fragrance you have never smelled sounds risky, but a few habits make it much safer.',
      'Start with the notes, not the name. Read the top, heart and base notes, and compare them with scents you already love. If you like woody and amber, a fragrance built on those will likely work for you.',
      'Check the accords chart. It shows which note families dominate, so you can see at a glance whether something is fresh, sweet, smoky or spicy.',
      'Choose the concentration for how you will wear it. EDT suits warm days and the office, while EDP or Parfum suit evenings and cooler weather.',
      'Read opinions from people who share your taste, and pay attention to longevity and projection, since those vary the most between wearers.',
      'Buy a small size first if you can, and always check the return policy. Wear it for a full day before you decide, because the scent changes as it settles on your skin.',
    ],
  ),
];

/// Products shown when a mood is tapped on Home.
const moodProducts = <String, List<Product>>{
  'Woody': [oudWood, bleuDeChanel, hommeIntense, aventus],
  'Aquatic': [hawasIce, pacificChill, hommeCologne, bleuDeChanel],
  'Smoky': [aventus, godOfFire, oudWood],
  'Aromatic': [sauvageElixir, hommeCologne, bleuDeChanel],
  'Spicy': [sauvageElixir, godOfFire, hommeIntense],
  'Gourmand': [leBeauNarcisse, missDior, pacificChill],
};

// ---- Checkout -------------------------------------------------------------

const deliveryOptions = [
  DeliveryOption(title: 'Standard Delivery', subtitle: '3–5 business days', priceLabel: 'Free', cost: 0, days: 5),
  DeliveryOption(title: 'Express Delivery', subtitle: 'Next business day', priceLabel: '+\$10', cost: 10, days: 1),
];

