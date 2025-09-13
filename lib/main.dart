import 'package:flutter/material.dart';
import 'dart:math';
import 'profile_screen.dart';


// Main function - entry point of the Flutter app
void main() {
  runApp(const PropertyListingApp());
}

// Root app widget with dark theme support
class PropertyListingApp extends StatelessWidget {
  const PropertyListingApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SG Properties',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF8F9FB),
        fontFamily: 'SF Pro Display',
      ),
      home: const ModernHomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

//  copyright-free apartment images from Unsplash
const List<String> apartmentImages = [
  "https://d2u1z1lopyfwlx.cloudfront.net/thumbnails/49be9a2c-1c76-56bc-9434-e3eb9430d768/aea87596-f96d-554b-b6b6-3f49ba6ea7ca.jpg",
  "https://thumbs.dreamstime.com/z/bedroom-normal-interior-single-bed-desk-apartment-78700813.jpg",
  "https://media.gettyimages.com/id/1312119004/photo/interior-of-home-office-with-computer-at-table.jpg?s=612x612&w=gi&k=20&c=-4dq9Znnn9ARCDT0jdjPaJ87Y_Grj99BsK5h9xe0t2c=",
  "https://d2u1z1lopyfwlx.cloudfront.net/thumbnails/c0fc3020-f662-5a40-8dfc-d82a15509691/6ad4acef-48c2-5472-9002-d2bef6c12304.jpg",
  "https://d2u1z1lopyfwlx.cloudfront.net/thumbnails/48d336b8-df9d-51fd-9ce4-73aef84202ec/e0768043-f16d-5667-a3cd-c51a212d68ac.jpg",
  "https://media.istockphoto.com/id/1365649825/photo/stylish-micro-apartment-for-one.jpg?s=612x612&w=0&k=20&c=B84a7PkFLhZGTG0GPDOxBs2yDjBvy2NHaqZw5_Vp878=",
  "https://media.gettyimages.com/id/1344083240/photo/modern-living-room.jpg?s=612x612&w=gi&k=20&c=Ke_Mlg1RinOP6pbv2bBbpu0lS4mJWQ2e4AE7stQ_d8Q=",
];


class Property {
  final int id;
  final String type;
  final String address;
  final String district;
  final int bedrooms;
  final int bathrooms;
  final int sizeSqft;
  final String tenure;
  final int priceSgd;
  final String listingType;
  final String facilities;
  final String developer;
  final int yearTop;
  final String mrtNearby;
  final double rating;
  final bool isFavorite;

  Property({
    required this.id,
    required this.type,
    required this.address,
    required this.district,
    required this.bedrooms,
    required this.bathrooms,
    required this.sizeSqft,
    required this.tenure,
    required this.priceSgd,
    required this.listingType,
    required this.facilities,
    required this.developer,
    required this.yearTop,
    required this.mrtNearby,
    required this.rating,
    this.isFavorite = false,
  });
}

// Enhanced mockup data with ratings
final List<Property> properties = [
  Property(
    id: 10001, type: 'Condo', address: '12 Holland Rd #12-02', district: 'D10',
    bedrooms: 3, bathrooms: 2, sizeSqft: 1200, tenure: 'Freehold',
    priceSgd: 2180000, listingType: 'Sale', facilities: 'Pool, Gym, BBQ',
    developer: 'Keppel Land', yearTop: 2017, mrtNearby: 'Holland Village', rating: 4.8,
  ),
  Property(
    id: 10002, type: 'HDB', address: '456A Bukit Batok St 33', district: 'D23',
    bedrooms: 4, bathrooms: 2, sizeSqft: 950, tenure: '99-Year',
    priceSgd: 548000, listingType: 'Sale', facilities: 'Near Park, School',
    developer: 'HDB', yearTop: 2010, mrtNearby: 'Bukit Batok', rating: 4.2,
  ),
  Property(
    id: 10003, type: 'Condo', address: '18 Marina Blvd #08-05', district: 'D01',
    bedrooms: 2, bathrooms: 2, sizeSqft: 1050, tenure: '99-Year',
    priceSgd: 1890000, listingType: 'Sale', facilities: 'Pool, Tennis, Gym',
    developer: 'Far East Org', yearTop: 2019, mrtNearby: 'Marina Bay', rating: 4.9,
  ),
  Property(
    id: 10004, type: 'Apartment', address: '122 Serangoon Ave 2 #01-03', district: 'D19',
    bedrooms: 1, bathrooms: 1, sizeSqft: 620, tenure: 'Freehold',
    priceSgd: 928000, listingType: 'Sale', facilities: 'Gym, Playground',
    developer: 'CDL', yearTop: 2013, mrtNearby: 'Serangoon', rating: 4.3,
  ),
  Property(
    id: 10005, type: 'Condo', address: '201 Zion Rd #17-09', district: 'D03',
    bedrooms: 2, bathrooms: 2, sizeSqft: 980, tenure: '99-Year',
    priceSgd: 1680000, listingType: 'Sale', facilities: 'Pool, Security, Parking',
    developer: 'Frasers Property', yearTop: 2016, mrtNearby: 'Great World', rating: 4.7,
  ),
  Property(
    id: 10006, type: 'HDB', address: '88 Bedok North Ave 4', district: 'D16',
    bedrooms: 3, bathrooms: 2, sizeSqft: 850, tenure: '99-Year',
    priceSgd: 496000, listingType: 'Sale', facilities: 'Market, School, MRT',
    developer: 'HDB', yearTop: 2005, mrtNearby: 'Bedok', rating: 4.1,
  ),
  Property(
    id: 10007, type: 'Condo', address: '55 Orchard Rd #23-05', district: 'D09',
    bedrooms: 4, bathrooms: 3, sizeSqft: 1550, tenure: 'Freehold',
    priceSgd: 3380000, listingType: 'Sale', facilities: 'Pool, Gym, Concierge',
    developer: 'UOL Group', yearTop: 2020, mrtNearby: 'Somerset', rating: 4.9,
  ),
  Property(
    id: 10008, type: 'Apartment', address: '71 Bukit Timah Rd #05-08', district: 'D21',
    bedrooms: 2, bathrooms: 1, sizeSqft: 710, tenure: 'Freehold',
    priceSgd: 1120000, listingType: 'Sale', facilities: 'Parking, Security',
    developer: 'Oxley Holdings', yearTop: 2014, mrtNearby: 'Beauty World', rating: 4.4,
  ),
];

class ModernHomeScreen extends StatefulWidget {
  const ModernHomeScreen({Key? key}) : super(key: key);

  @override
  State<ModernHomeScreen> createState() => _ModernHomeScreenState();
}

class _ModernHomeScreenState extends State<ModernHomeScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(),
            Expanded(
              child: _selectedTab == 0 ? _buildGridView() : _buildListView(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Morning! 👋',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              const Text(
                'Find Your Dream Home',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.notifications_outlined,
              color: Colors.indigo[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.search, color: Colors.grey[400]),
            const SizedBox(width: 12),
            const Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search location, property type...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.indigo[600],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.tune,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridView() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: properties.length,
        itemBuilder: (context, index) {
          return _buildPropertyCard(properties[index], isGrid: true);
        },
      ),
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.all(20.0),
      itemCount: properties.length,
      itemBuilder: (context, index) {
        return _buildPropertyCard(properties[index], isGrid: false);
      },
    );
  }

  Widget _buildPropertyCard(Property property, {required bool isGrid}) {
    final imageAsset = apartmentImages[property.id % apartmentImages.length];

    if (isGrid) {
      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(
                      imageAsset,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: const Icon(Icons.home, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        property.isFavorite ? Icons.favorite : Icons.favorite_border,
                        size: 16,
                        color: property.isFavorite ? Colors.red : Colors.grey[600],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getTypeColor(property.type),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        property.type,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _formatPrice(property.priceSgd),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      property.address.split(' ').take(3).join(' '),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _buildIconText(Icons.bed, '${property.bedrooms}'),
                        const SizedBox(width: 8),
                        _buildIconText(Icons.bathtub, '${property.bathrooms}'),
                        const Spacer(),
                        Row(
                          children: [
                            const Icon(Icons.star, size: 12, color: Colors.amber),
                            Text(
                              '${property.rating}',
                              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      // List view card
      return Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
              child: Image.network(
                imageAsset,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 120,
                    height: 120,
                    color: Colors.grey[200],
                    child: const Icon(Icons.home, color: Colors.grey),
                  );
                },
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _formatPrice(property.priceSgd),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.indigo,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getTypeColor(property.type),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            property.type,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      property.address,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _buildIconText(Icons.bed, '${property.bedrooms}'),
                        const SizedBox(width: 12),
                        _buildIconText(Icons.bathtub, '${property.bathrooms}'),
                        const SizedBox(width: 12),
                        _buildIconText(Icons.square_foot, '${property.sizeSqft}'),
                        const Spacer(),
                        Row(
                          children: [
                            const Icon(Icons.star, size: 14, color: Colors.amber),
                            Text(
                              ' ${property.rating}',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildIconText(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey[500]),
        const SizedBox(width: 2),
        Text(
          text,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(Icons.grid_view_rounded, 'Grid', 0),
          _buildNavItem(Icons.view_list_rounded, 'List', 1),
          _buildNavItem(Icons.person_outline, 'Profile', 2),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () {
        if (index == 2) { // Profile tab
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfileScreen()),
          );
        } else {
          setState(() => _selectedTab = index);
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.indigo[600] : Colors.grey[400],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? Colors.indigo[600] : Colors.grey[400],
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  String _formatPrice(int price) {
    if (price >= 1000000) {
      return 'S\$${(price / 1000000).toStringAsFixed(1)}M';
    } else if (price >= 1000) {
      return 'S\$${(price / 1000).toStringAsFixed(0)}K';
    }
    return 'S\$${price.toString()}';
  }

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'condo':
        return Colors.blue[600]!;
      case 'hdb':
        return Colors.green[600]!;
      case 'apartment':
        return Colors.orange[600]!;
      default:
        return Colors.grey[600]!;
    }
  }
}
