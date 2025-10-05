import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 360;
    final horizontalPadding = isSmallScreen ? AppSpacing.md : AppSpacing.lg;
    
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header
              _buildProfileHeader(),
              
              SizedBox(height: isSmallScreen ? AppSpacing.lg : AppSpacing.xl),
              
              // Fluence Card
              _buildFluenceCard(),
              
              SizedBox(height: isSmallScreen ? AppSpacing.lg : AppSpacing.xl),
              
              // Stats Row
              _buildStatsRow(),
              
              SizedBox(height: isSmallScreen ? AppSpacing.lg : AppSpacing.xl),
              
              // Featured Offers
              _buildFeaturedOffers(),
              
              SizedBox(height: isSmallScreen ? AppSpacing.lg : AppSpacing.xl),
              
              // Top Merchants
              _buildTopMerchants(),
              
              // Bottom padding for navigation bar
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildProfileHeader() {
    return Row(
      children: [
        // Avatar with waving hand
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.primaryGold,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Center(
            child: Text(
              '👨‍💼',
              style: TextStyle(fontSize: 24),
            ),
          ),
        ),
        
        const SizedBox(width: AppSpacing.md),
        
        // Greeting text
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Hello ',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.grey800,
                      fontSize: 18,
                    ),
                  ),
                  const Text(
                    '👋',
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
              Text(
                'Ethan G.',
                style: AppTextStyles.h4.copyWith(
                  color: AppColors.grey900,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        
        // Search and notification icons
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.search,
                color: AppColors.grey700,
                size: 24,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.notifications_outlined,
                color: AppColors.grey700,
                size: 24,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFluenceCard() {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 360;
    final cardPadding = isSmallScreen ? AppSpacing.lg : AppSpacing.xl;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(cardPadding),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryGold,
            AppColors.primaryGold.withOpacity(0.8),
            const Color(0xFFE6B800),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryGold.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Fluence Card',
            style: AppTextStyles.h4.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: isSmallScreen ? 18 : 20,
            ),
          ),
          
          SizedBox(height: isSmallScreen ? 4 : AppSpacing.xs),
          
          Text(
            'Total cashback earned',
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.white.withOpacity(0.9),
              fontSize: isSmallScreen ? 12 : 14,
            ),
          ),
          
          SizedBox(height: isSmallScreen ? AppSpacing.md : AppSpacing.lg),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '7,820',
                      style: AppTextStyles.h1.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: isSmallScreen ? 28 : 36,
                      ),
                    ),
                  ),
                  Text(
                    'points',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: isSmallScreen ? 12 : 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 360;
    final spacing = isSmallScreen ? AppSpacing.sm : AppSpacing.md;
    
    return Row(
      children: [
        Expanded(
          child: _buildStatItem('Cashback earned', '\$1,230', AppColors.primaryGold),
        ),
        SizedBox(width: spacing),
        Expanded(
          child: _buildStatItem('Visits', '102', AppColors.primaryGold),
        ),
        SizedBox(width: spacing),
        Expanded(
          child: _buildStatItem('Referrals', '2', AppColors.primaryGold),
        ),
      ],
    );
  }

  Widget _buildStatItem(String label, String value, Color valueColor) {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 360;
    
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? AppSpacing.sm : AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.grey600,
                fontSize: isSmallScreen ? 10 : 12,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: isSmallScreen ? 4 : AppSpacing.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: AppTextStyles.h4.copyWith(
                color: valueColor,
                fontWeight: FontWeight.w700,
                fontSize: isSmallScreen ? 16 : 20,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedOffers() {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 360;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                'Featured Offers',
                style: AppTextStyles.h4.copyWith(
                  color: AppColors.grey900,
                  fontWeight: FontWeight.w600,
                  fontSize: isSmallScreen ? 18 : 20,
                ),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View all',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.primaryGold,
                      fontSize: isSmallScreen ? 12 : 14,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward,
                    size: isSmallScreen ? 14 : 16,
                    color: AppColors.primaryGold,
                  ),
                ],
              ),
            ),
          ],
        ),
        
        SizedBox(height: isSmallScreen ? AppSpacing.sm : AppSpacing.md),
        
        SizedBox(
          height: isSmallScreen ? 110 : 130,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildOfferCard(
                '25% Cashback on All Rides',
                'Limited time offer!',
                const Color(0xFFE8F4FD), // Light blue background for icon area
                '🚗',
              ),
              SizedBox(width: isSmallScreen ? AppSpacing.sm : AppSpacing.md),
              _buildOfferCard(
                'Get \$10 Cashback',
                'On your next order',
                const Color(0xFFFFE8D6), // Light orange background for icon area
                '🎁',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOfferCard(String title, String subtitle, Color iconBgColor, String emoji) {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 360;
    final cardWidth = isSmallScreen ? screenSize.width * 0.65 : 180.0;
    
    return Container(
      width: cardWidth,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Icon area with colored background
          Expanded(
            flex: isSmallScreen ? 5 : 6,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Container(
                  width: isSmallScreen ? 28 : 36,
                  height: isSmallScreen ? 28 : 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      emoji,
                      style: TextStyle(fontSize: isSmallScreen ? 16 : 20),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Text area with white background
          Expanded(
            flex: isSmallScreen ? 4 : 5,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 6 : 8,
                vertical: isSmallScreen ? 4 : 6,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.grey900,
                        fontWeight: FontWeight.w700,
                        fontSize: isSmallScreen ? 10 : 12,
                        height: 1.1,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: isSmallScreen ? 1 : 2),
                  Flexible(
                    child: Text(
                      subtitle,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.grey600,
                        fontSize: isSmallScreen ? 8 : 9,
                        fontWeight: FontWeight.w400,
                        height: 1.0,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopMerchants() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Top Merchants',
          style: AppTextStyles.h4.copyWith(
            color: AppColors.grey900,
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: AppSpacing.md),
        
        _buildMerchantItem('☕', 'The Coffee Club', 'Café', '15%'),
        const SizedBox(height: AppSpacing.md),
        _buildMerchantItem('💄', 'Sephora', 'Beauty', '10%'),
        const SizedBox(height: AppSpacing.md),
        _buildMerchantItem('📦', 'Amazon', 'E-Commerce', '5%'),
      ],
    );
  }

  Widget _buildMerchantItem(String emoji, String name, String category, String cashback) {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 360;
    final itemPadding = isSmallScreen ? AppSpacing.sm : AppSpacing.md;
    final spacing = isSmallScreen ? AppSpacing.sm : AppSpacing.md;
    
    return Container(
      padding: EdgeInsets.all(itemPadding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Row(
        children: [
          Container(
            width: isSmallScreen ? 36 : 40,
            height: isSmallScreen ? 36 : 40,
            decoration: BoxDecoration(
              color: AppColors.grey100,
              borderRadius: BorderRadius.circular(isSmallScreen ? 18 : 20),
            ),
            child: Center(
              child: Text(
                emoji,
                style: TextStyle(fontSize: isSmallScreen ? 16 : 20),
              ),
            ),
          ),
          
          SizedBox(width: spacing),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.grey900,
                    fontWeight: FontWeight.w600,
                    fontSize: isSmallScreen ? 14 : 16,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  category,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.grey600,
                    fontSize: isSmallScreen ? 10 : 12,
                  ),
                ),
              ],
            ),
          ),
          
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                cashback,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.primaryGold,
                  fontWeight: FontWeight.w700,
                  fontSize: isSmallScreen ? 14 : 16,
                ),
              ),
              Text(
                'Cashback',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.grey600,
                  fontSize: isSmallScreen ? 8 : 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryGold,
        unselectedItemColor: AppColors.grey500,
        selectedLabelStyle: AppTextStyles.bodySmall.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: AppTextStyles.bodySmall,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card),
            label: 'Wallet',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'Merchants',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}