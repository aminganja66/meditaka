import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditaka/core/const/app_colors.dart';
import 'package:meditaka/core/const/app_images.dart';
import 'package:meditaka/core/styles/font_styles.dart';
import 'package:meditaka/features/home/presuntation/widgets/home_title_text.dart';
import 'package:staggered_grid_view/flutter_staggered_grid_view.dart';

class HomePage extends StatelessWidget {
  static MaterialPageRoute route() =>
      MaterialPageRoute(builder: (context) => HomePage());
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 66,
        leading: Container(
          margin: .only(left: 16, bottom: 5),
          decoration: BoxDecoration(
            color: AppColors.buttonGreen,
            borderRadius: .circular(15),
          ),
          child: Image.asset(AppImages.homeUserPng),
        ),
        actions: [
          Container(
            height: 50,
            width: 50,
            margin: .only(right: 16),
            decoration: BoxDecoration(
              color: AppColors.buttonGreen,
              borderRadius: .circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SvgPicture.asset(AppImages.homeMenuSvg),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: .symmetric(horizontal: 20),
        child: SingleChildScrollView(
          padding: .zero,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(height: 10),
              HomeTitleText(),
              SizedBox(height: 24),
              CategoryList(),
              SizedBox(height: 24),
              HedingWithSeeMore(title: 'Latest update'),
              SizedBox(height: 26),
              HommeBanner(),
              SizedBox(height: 16),
              MostPopularGrid(),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: ["", "", "", ""]
          .map(
            (e) => Column(
              spacing: 14,
              mainAxisAlignment: .center,
              children: [
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    color: AppColors.buttonGreen,
                    borderRadius: .circular(15),
                  ),
                  child: Image.asset(AppImages.stressReliefPng),
                ),
                Text(
                  'Stress Relief',
                  style: AppFontStyles.boldPtSansTextStyle(
                    fontSize: 12,
                    color: AppColors.deeoGrayTexrColor,
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}

class HedingWithSeeMore extends StatelessWidget {
  final String title;
  const HedingWithSeeMore({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          title,
          style: AppFontStyles.boldPtSerifTextStyle(
            fontSize: 24,
            color: AppColors.whiteTextColor,
          ),
        ),
        Text(
          'See All',
          style: AppFontStyles.boldPtSansTextStyle(
            fontSize: 16,
            color: AppColors.buttonGreen,
          ),
        ),
      ],
    );
  }
}

class HommeBanner extends StatelessWidget {
  const HommeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(20),
      decoration: BoxDecoration(
        color: AppColors.containerBackgroundColor,
        borderRadius: .circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  'Focused & Mindfulness',
                  style: AppFontStyles.boldPtSerifTextStyle(
                    fontSize: 20,
                    color: AppColors.whiteTextColor,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'involves focusing on something intently as a way of staying.',
                  style: AppFontStyles.regularPtSansTextStyle(
                    fontSize: 12,
                    color: AppColors.deeoGrayTexrColor,
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  padding: .symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.buttonGreen,
                    borderRadius: .circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(AppImages.playArrowSvg),
                      SizedBox(width: 6),
                      Text(
                        'Start Session',
                        style: AppFontStyles.regularPtSansTextStyle(
                          fontSize: 12,
                          color: AppColors.whiteTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SvgPicture.asset(AppImages.homeBannerSvg),
        ],
      ),
    );
  }
}

class MostPopularGrid extends StatelessWidget {
  const MostPopularGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return StaggeredGridView.extent(
      physics: NeverScrollableScrollPhysics(),
      maxCrossAxisExtent: 200,
      shrinkWrap: true,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      staggeredTiles: [
        StaggeredTile.extent(1, 60),
        StaggeredTile.extent(1, 180),
        StaggeredTile.extent(1, 180),
        StaggeredTile.extent(1, 60),
      ],
      children: [
        RichText(
          text: TextSpan(
            text: 'Most\n',
            style: AppFontStyles.boldPtSerifTextStyle(
              fontSize: 24,
              color: AppColors.whiteTextColor,
            ),
            children: [
              TextSpan(
                text: 'Popular',
                style: AppFontStyles.boldPtSerifTextStyle(
                  fontSize: 24,
                  color: AppColors.secondPrimaryOrange,
                ),
              ),
            ],
          ),
        ),
        Image.asset(AppImages.mediPlay1Png),
        Image.asset(AppImages.mediPlay2Png),
        Container(
          decoration: BoxDecoration(
            color: AppColors.secondPrimaryOrange,
            borderRadius: .circular(20),
          ),
          child: Center(
            child: Text(
              'Explore more',
              style: AppFontStyles.boldPtSansTextStyle(
                fontSize: 16,
                color: AppColors.primmaryGreen,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
