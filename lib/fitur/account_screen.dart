import 'package:app_abs/controllers/auth_controller.dart';
import 'package:app_abs/fitur/alamat%20pengiriman/shipping_address.dart';
import 'package:app_abs/fitur/pesanan/view/screens/myorder_screen.dart';
import 'package:app_abs/utils/app_textstyles.dart';
import 'package:app_abs/fitur/settings_screen.dart';
import 'package:app_abs/fitur/signin_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
  final screenSize = MediaQuery.of(context).size;
  final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Account',
          style: AppTextStyle.withColor(
            AppTextStyle.h3,
            isDark? Colors.white: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Get.to(()=> SettingsScreen()),
            icon: Icon(
              Icons.settings_outlined,
              color: isDark? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfile(context),
            const SizedBox(height: 24),
            _buildMenu(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfile(BuildContext context){
    final isDark =  Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark? Colors.grey[850] : Colors.grey[100],
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/images/avatar.jpg'),
          ),
          const SizedBox(height: 16),
          Text(
            'Miaw Miaw',
            style: AppTextStyle.withColor(
              AppTextStyle.h2,
              Theme.of(context).textTheme.bodyLarge!.color!,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'miaw@gmail.com',
            style: AppTextStyle.withColor(
              AppTextStyle.bodyMedium,
              isDark? Colors.grey[400]! : Colors.grey[600]!,
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: (){},
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 32,
                vertical: 12
              ),
              side: BorderSide(
                color: isDark? Colors.white70 : Colors.black12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Edit Profile',
              style: AppTextStyle.withColor(
                AppTextStyle.buttonMedium,
                Theme.of(context).textTheme.bodyLarge!.color!,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenu(BuildContext context){
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final menuItems = [
      {'icon': Icons.shopping_bag_outlined, 'title': 'Pesanan Saya'},
      {'icon': Icons.location_on_outlined, 'title': 'Almat Pengantaran'},
      {'icon': Icons.help_center, 'title': 'Pusat Bantuan'},
      {'icon': Icons.logout_outlined, 'title': 'Log Out'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: menuItems.map((items){
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: isDark ? Colors.black.withOpacity(0.2) : Colors.grey.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0,2),
                )
              ],
            ),
            child: ListTile(
              leading: Icon(
                items['icon'] as IconData,
                color: Theme.of(context).primaryColor,
              ),
              title: Text(
                items['title'] as String,
                style: AppTextStyle.withColor(
                  AppTextStyle.bodyMedium,
                  Theme.of(context).textTheme.bodyLarge!.color!,
                ),
              ),
              trailing: Icon(
                Icons.chevron_right, 
                color: isDark ? Colors.grey[400] : Colors.grey[600],
              ),
              onTap: () {
                if(items['title'] == 'Keluar'){
                    _showLogoutDialog(context);
                }else if (items['title'] == 'Pesanan Saya'){
                  Get.to(()=> MyOrderScreen());
                }else if (items['title'] == 'Alamat Pengiriman'){
                  Get.to(()=> const ShippingAddress());
                }else if (items['title'] == 'Help Center'){

                }
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context){
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    Get.dialog(
      AlertDialog(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 20,  
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.logout_rounded,
                color: Theme.of(context).primaryColor,
                size: 32,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Apakah Anda yakin ingin logout?',
              style: AppTextStyle.withColor(
                AppTextStyle.bodyMedium,
                isDark? Colors.grey[400]! : Colors.grey[600]!,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: ()=> Get.back(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(
                        color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Batal',
                      style: AppTextStyle.withColor(
                        AppTextStyle.buttonMedium,
                        Theme.of(context).textTheme.bodyLarge!.color!,
                      ),
                    )
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: (){
                      final AuthController authController = Get.find<AuthController>();
                      authController.login();
                      Get.offAll(()=> SignInScreen());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(
                        color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Keluar',
                      style: AppTextStyle.withColor(
                        AppTextStyle.buttonMedium,
                        Colors.white,
                      ),
                    )
                  ),
                ),
              ],
            ),
          ],
        ),
      )
    );
  }
}