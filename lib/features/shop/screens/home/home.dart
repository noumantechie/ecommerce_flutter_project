import 'package:flutter/material.dart';
import 'package:flutterproject/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:flutterproject/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:flutterproject/common/widgets/layouts/grid_layout.dart';
import 'package:flutterproject/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:flutterproject/common/widgets/texts/section_heading.dart';
import 'package:flutterproject/features/shop/controllers/product/product_controller.dart';
import 'package:flutterproject/features/shop/screens/all_products/all_products.dart';
import 'package:flutterproject/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:flutterproject/features/shop/screens/home/widgets/home_categories.dart';
import 'package:flutterproject/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:flutterproject/utils/constants/image_strings.dart';
import 'package:flutterproject/utils/constants/sizes.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    return Scaffold(
      // appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //header
            APrimaryHeaderContainer(
              child: Column(
                children: [
                  //appbar
                  const AHomeAppBar(),
                  const SizedBox(height: Asizes.spaceBtwSections),

                  //search bar
                  ASearchContainer(text: 'Search in Store'),

                  const SizedBox(height: Asizes.spaceBtwSections),

                  //categories
                  Padding(
                    padding: EdgeInsets.only(left: Asizes.defaultSpace),
                    child: Column(
                      children: [
                        //heading
                        ASectionHeading(
                          title: 'Popular Categories',
                          showActionButton: false,
                          textColor: Colors.white,
                        ),
                        const SizedBox(height: Asizes.spaceBtwItems),

                        //categories
                        AHomeCategories(),
                      ],
                    ),
                  ),
                  SizedBox(height: Asizes.spaceBtwSections),
                ],
              ),
            ),

            //body (white part)
            Padding(
              padding: const EdgeInsets.all(Asizes.defaultSpace),
              child: Column(
                children: [
                  //promo slider
                  APromoSlider(
                    banners: [
                      AImages.promoBanner4,
                      AImages.promoBanner7,
                      AImages.promoBanner2,
                      AImages.promoBanner1,
                      AImages.promoBanner8,
                      AImages.promoBanner5,
                      AImages.promoBanner6,
                      AImages.promoBanner3,
                    ],
                  ),

                  const SizedBox(height: Asizes.spaceBtwSections),

                  ASectionHeading(
                    title: 'Popular Products',
                    onPressed: () => Get.to(
                      () => AllProducts(
                        title: 'Popular Products',
                        futureMethod: controller.fetchAllFeaturedProducts(),
                      ),
                    ),
                  ),
                  SizedBox(height: Asizes.spaceBtwItems),

                  // popular products
                  Obx(() {
                    if (controller.isLoading.value) {
                      return AHomeAppBar();
                    }

                    if (controller.featuredProducts.isEmpty) {
                      return Center(
                        child: Text(
                          'No Data Found!',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      );
                    }
                    return AGridLayout(
                      itemCount: controller.featuredProducts.length,
                      itemBuilder: (_, index) => AProductCardVertical(
                        product: controller.featuredProducts[index],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
