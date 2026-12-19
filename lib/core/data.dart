import 'package:homme_nouveau/models/article.dart';
import 'package:homme_nouveau/models/bookmark_list.dart';
import 'package:homme_nouveau/models/thematic.dart';

const _sampleImage1 =
    'https://images.unsplash.com/photo-1548625149-fc4a29cf7092?w=800&q=80';
const _sampleImage2 =
    'https://images.unsplash.com/photo-1504052434569-70ad5836ab65?w=800&q=80';
const _sampleImage3 =
    'https://images.unsplash.com/photo-1548625149-fc4a29cf7092?w=800&q=80';
const _sampleHeroImage =
    'https://images.unsplash.com/photo-1548625149-fc4a29cf7092?w=1200&q=80';
const _coverImage =
    'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&q=80';

final List<String> articleFilters = [
  'TOUT',
  'À LA UNE',
  'CHRONIQUES',
  'CULTURE',
  'ÉDITION',
  'SOCIÉTÉ',
];

final List<Article> featuredArticles = [
  const Article(
    id: 'featured-1',
    title: 'Des paroles et des actes',
    imageUrl: _sampleHeroImage,
    tags: ['À LA UNE'],
    isHighlighted: true,
  ),
];

final List<Article> articles = [
  const Article(
    id: '1',
    title: 'Euthanasie : Vers l’accélération du processus de liquidation',
    subtitle:
        'Le Sénat a adopté en première lecture le projet de loi « fin de vie ».',
    imageUrl: _sampleImage1,
    tags: ['À LA UNE', 'ÉGLISE', 'ÉDUCATION', 'PHILOSOPHIE'],
    date: 'Publié le 10 Juin 2025',
    authorName: 'Solène Grange',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=solene',
    excerpt:
        'Le chiffre seul est parlant. Mais au-delà des statistiques, c\'est un visage qui frappe : celui d\'un catholicisme enraciné, joyeux, priant, structuré.',
    content: '''Le chiffre seul est parlant. Mais au-delà des statistiques +17 % de croissance en 2025, +13 % par an sur les trois dernières années, c'est un visage qui frappe : celui d'un catholicisme enraciné, joyeux, priant, structuré. Une Église qui marche, et qui le fait non pour protester ou défendre, mais pour confesser : Christus regnat.

Le thème de cette 43e édition du pèlerinage de Notre-Dame de Chrétienté s'inscrivait dans une année chargée : 100e anniversaire de l'encyclique Quas Primas, 1 000 ans de la cathédrale de Chartres, 350 ans du message du Sacré-Cœur à Paray-le-Monial, 1 700 ans du concile de Nicée. Autant d'échos puissants à la question centrale : le Christ est-il encore Roi pour notre génération ?

Pendant l'homélie de la messe de la Pentecôte, Mgr Athanasius Schneider a interrogé : « Qu'est-ce que cela signifie d'être chrétien, d'être catholique ? ». L'évêque auxiliaire d'Astana a livré une réponse claire : « Cela signifie que le Christ est Roi de ma vie. Cela signifie ne jamais avoir honte de confesser le Christ et la vérité de la foi catholique. Cela signifie observer les commandements de Dieu, avec l'aide de sa grâce, la pureté de l'âme et la chasteté du corps, le pardon mutuel et la charité persévérante envers le prochain. ».

Être catholique, a-t-il conclu, n'est pas seulement adhérer à une tradition ou à une morale. C'est d'abord et avant tout reconnaître la seigneurie du Christ sur chaque aspect de notre vie.''',
  ),
  const Article(
    id: '2',
    title: 'Chartres 2025 : « Pour qu’il règne »',
    subtitle: 'Ils étaient 19 000 sur les routes de Chartres.',
    imageUrl: _sampleImage2,
    tags: ['À LA UNE', 'ÉGLISE'],
    date: 'Publié le 9 Juin 2025',
    authorName: 'Père Daniel',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=daniel',
    excerpt:
        'Des visages jeunes, des familles entières, des prêtres, des étrangers venus de 40 pays.',
    content:
        'Des visages jeunes, des familles entières, des prêtres, des étrangers venus de 40 pays, des récents convertis, des fidèles de toujours.',
  ),
  const Article(
    id: '3',
    title: '1ers samedis de Fatima (3/9) | Notre-Dame des Victoires',
    subtitle: 'Une série à découvrir chaque premier samedi du mois.',
    imageUrl: _sampleImage3,
    tags: ['CULTURE', 'HISTOIRE'],
    date: 'Publié le 8 Juin 2025',
    authorName: 'Marie Dupont',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=marie',
    excerpt: 'Notre-Dame des Victoires, un sanctuaire du cœur de Paris.',
    content:
        'Au cœur de Paris, le sanctuaire Notre-Dame des Victoires accueille chaque premier samedi du mois une messe et une conférence consacrées au message de Fatima.',
  ),
];

final List<Thematic> thematics = [
  const Thematic(
    id: '1',
    title: 'ANNÉE DU CHRIST ROI',
    imageUrl: 'https://images.unsplash.com/photo-1548625149-fc4a29cf7092?w=600&q=80',
  ),
  const Thematic(
    id: '2',
    title: 'ART ET PATRIMOINE',
    imageUrl: 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?w=600&q=80',
  ),
  const Thematic(
    id: '3',
    title: 'BENOÎT XVI',
    imageUrl: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&q=80',
  ),
  const Thematic(
    id: '4',
    title: 'BIOÉTHIQUE',
    imageUrl: 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600&q=80',
  ),
  const Thematic(
    id: '5',
    title: 'CARÊME',
    imageUrl: 'https://images.unsplash.com/photo-1504052434569-70ad5836ab65?w=600&q=80',
  ),
  const Thematic(
    id: '6',
    title: 'CHRÉTIENS DANS LE MONDE',
    imageUrl: 'https://images.unsplash.com/photo-1548625149-fc4a29cf7092?w=600&q=80',
  ),
  const Thematic(
    id: '7',
    title: 'DOCTRINE SOCIALE',
    imageUrl: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=600&q=80',
  ),
  const Thematic(
    id: '8',
    title: 'ÉDUCATION',
    imageUrl: 'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=600&q=80',
  ),
];

final List<BookmarkList> bookmarkLists = [
  const BookmarkList(id: '1', title: 'Liste de lecture', articleCount: 4),
  const BookmarkList(id: '2', title: 'Vie spi.', articleCount: 12),
  const BookmarkList(id: '3', title: 'Intéressants', articleCount: 8),
];

final String bimensuelPdfUrl =
    'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf';
final String bimensuelCoverUrl = _coverImage;
