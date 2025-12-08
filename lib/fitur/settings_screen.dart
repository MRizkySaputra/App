import 'package:app_abs/utils/app_textstyles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_abs/controllers/theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: ()=> Get.back(),
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark? Colors.white: Colors.black,
          ),
        ),
        title: Text(
          'Pengaturan',
          style: AppTextStyle.withColor(
            AppTextStyle.h3,
            isDark? Colors.white : Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              context,
              'Appearance',
              [
                _buildTheme(context),
              ],
            ),
            _buildSection(
              context, 'Notifikasi', [
                _buildSwitchTile(
                context,
                'Pemberitahuan',
                'Menerima pemberitahuan tentang pesanan dan promosi',
                false,
                ),
              ],
            ),
            _buildSection(
              context, 'Notifikasi', [
                _buildSwitchTile(
                context,
                'Notifikasi Email',
                'Menerima pembaruan email tentang pesanan Anda',
                true,
                ),
              ],
            ),
            _buildSection(
              context, 'Privacy', [
                _buildNavigationTile(
                context,
                'Kebijakan Privasi',
                'Lihat Kebijakan privasi kami',
                Icons.privacy_tip_outlined,
                ),
                _buildNavigationTile(
                context,
                'Ketentuan Layanan',
                'Baca ketentuan layanan kami',
                Icons.description_outlined,
                ),
              ],
            ),
            _buildSection(
              context,
              'Tentang',
              [
                _buildNavigationTile(
                  context,
                  'App Version',
                  'Beta Test',
                  Icons.info_outline,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> children){
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24,24,24,8),
          child: Text(
            title,
            style: AppTextStyle.withColor(
              AppTextStyle.h3,
              isDark? Colors.grey[400]! : Colors.grey[600]!,
            ),
          ),
        ),
        ...children
      ],
    );
  }
  Widget _buildTheme(BuildContext context){
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<ThemeController>(
      builder: (controller)=> Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: isDark? Colors.black : Colors.grey,
              blurRadius: 8,
              offset: const Offset(0, 2), 
            ),
          ],
        ),
        child: ListTile(
          leading: Icon(
            controller.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            color: Theme.of(context).primaryColor,
          ),
          title: Text(
            'Mode Gelap',
            style: AppTextStyle.withColor(
              AppTextStyle.bodyMedium,
              Theme.of(context).textTheme.bodyLarge!.color!,
            ),
          ),
          trailing: Switch.adaptive(
            value: controller.isDarkMode,
            onChanged: (value)=> controller.toggleTheme(),
            activeThumbColor: Color.fromARGB(255, 1, 67, 37),
            activeTrackColor: Color.fromARGB(255, 66, 93, 81),
          ),
        ),
      ),
    );
  }
  Widget _buildSwitchTile(
    BuildContext context,
    String title,
    String subtitle,
    bool initialValue,
  ){
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: isDark? Colors.black : Colors.grey,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        title: Text(
          title,
          style: AppTextStyle.withColor(
            AppTextStyle.bodyMedium,
            Theme.of(context).textTheme.bodyLarge!.color!,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: AppTextStyle.withColor(
            AppTextStyle.bodySmall,
            isDark? Colors.grey[400]! : Colors.grey[600]!,
          ),
        ),
        trailing: Switch.adaptive(
          value: initialValue,
          onChanged: (value){},
            activeThumbColor: Color.fromARGB(255, 1, 67, 37),
            activeTrackColor: Color.fromARGB(255, 66, 93, 81),
        ),
      ),
    );
  }

  Widget _buildNavigationTile(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black : Colors.grey,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: Theme.of(context).primaryColor,
        ),
        title: Text(
          title,
          style: AppTextStyle.withColor(
            AppTextStyle.bodyMedium,
            Theme.of(context).textTheme.bodyLarge!.color!,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: AppTextStyle.withColor(
            AppTextStyle.bodySmall,
            isDark ? Colors.grey[400]! : Colors.grey[600]!,
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          
        },
      ),
    );
  }
}