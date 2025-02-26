import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';
import 'package:infinite_carousel/infinite_carousel.dart';
import 'package:pisa/core/widgets/pisa_widgets.dart';
import 'package:pisa/features/details/state/detail_state.dart';

List<Map<String, dynamic>> dataURL = [
  {
    "food-01":
        "https://i.pinimg.com/736x/81/8f/13/818f139c8adae48b010d9e5202348289.jpg"
  }
];

class DetailScreen extends StatelessWidget {
  DetailScreen({super.key, this.isExpanded = false});

  var isExpanded = false;

  var controller = InfiniteScrollController();

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: DetailState(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text("detail_title".tr),
          leading: GestureDetector(
            onTap: () => Get.back(),
            child: Icon(Icons.arrow_back),
          ),
        ),
        body: SafeArea(
          child: Column(
            spacing: 20,
            children: [
              _buildCarousel(),
              _detailContents(
                  isExpanded: controller.isExpanded, controller: controller),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCarousel() {
    return SizedBox(
      height: 300,
      child: InfiniteCarousel.builder(
        itemCount: 4,
        itemExtent: 400,
        center: true,
        anchor: 0.0,
        velocityFactor: 0.8,
        onIndexChanged: (index) {},
        controller: controller,
        axisDirection: Axis.horizontal,
        loop: true,
        physics: AlwaysScrollableScrollPhysics(),
        itemBuilder: (context, itemIndex, realIndex) {
          return _carouselCartItem(child: detailFigures());
        },
      ),
    );
  }

  Widget _carouselCartItem({required Widget? child}) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: NetworkImage(dataURL[0]['food-01']), fit: BoxFit.cover),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      child: Center(
        child: child,
      ),
    );
  }

  Widget detailFigures() {
    return Container(
        decoration: BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(8)),
    ));
  }

  Widget _detailContents({
    String title = "បុកកាពិត្រីផ្លាធូ",
    String description =
        "ម្ហូបបុកកាពិត្រីផ្លាធូមានចំណុចពិសេសជាច្រើនដែលធ្វើឱ្យវាមានរសជាតិឆ្ងាញ់ និងទាក់ទាញ​​ មានរសជាតិផ្អែម ប្រៃ ហឹរ និងជូរ ដែលរួមបញ្ចូលគ្នាយ៉ាងចុះសម្រុង។ រសជាតិនេះបានមកពីគ្រឿងផ្សំដូចជា កាពិ ខ្ទឹមស ម្ទេស ស្ករស ទឹកត្រី និងក្រូចឆ្មារ។",
    double ratingValue = 3.5,
    bool isExpanded = false,
    required DetailState controller,
  }) {
    Widget titleSection() {
      Widget ratingSection() {
        return Row(
          spacing: 3,
          children: [
            Icon(
              Icons.star,
              color: Colors.yellow,
            ),
            Text(
              ratingValue.toString(),
              style: TextStyle(fontSize: 16),
            )
          ],
        );
      }

      Widget rightSection() {
        return Row(
          spacing: 10,
          children: [ratingSection(), Icon(Icons.bookmark)],
        );
      }

      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: Get.width / 2,
            child: Text(
              title,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ),
          rightSection(),
        ],
      );
    }

    Widget bodySection() {
      return Column(
        spacing: 10,
        children: [
          PisaWidgets.readMoreText(
              isExpanded: controller.isExpanded,
              description: description,
              endTextWidget: Bounceable(
                  onTap: () => controller.toggleExpanded(),
                  child: Text("See more"))),
          Divider(),
        ],
      );
    }

    Widget lowerSection() {
      return Column(
        spacing: 30,
        children: [
          Column(
            spacing: 4,
            children: [
              PisaWidgets.userComment(),
              PisaWidgets.userComment(),
              PisaWidgets.userComment(),
              PisaWidgets.userComment(),
              PisaWidgets.userComment(),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: Get.width - 80,
                height: 50,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Comment",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ),
              ),
              Icon(Icons.comment),
            ],
          )
        ],
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        spacing: 20,
        children: [
          titleSection(),
          bodySection(),
          if (!isExpanded) lowerSection(),
        ],
      ),
    );
  }
}
