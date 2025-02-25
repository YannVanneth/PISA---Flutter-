import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_carousel/infinite_carousel.dart';
import 'package:readmore/readmore.dart';

List<Map<String, dynamic>> dataURL = [
  {
    "food-01":
        "https://i.pinimg.com/736x/81/8f/13/818f139c8adae48b010d9e5202348289.jpg"
  }
];

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  var controller = InfiniteScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            _detailContents(),
          ],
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

  Widget _detailContents(
      {String title = "បុកកាពិត្រីផ្លាធូ",
      String description =
          "ម្ហូបបុកកាពិត្រីផ្លាធូមានចំណុចពិសេសជាច្រើនដែលធ្វើឱ្យវាមានរសជាតិឆ្ងាញ់ និងទាក់ទាញ​​ មានរសជាតិផ្អែម ប្រៃ ហឹរ និងជូរ ដែលរួមបញ្ចូលគ្នាយ៉ាងចុះសម្រុង។ រសជាតិនេះបានមកពីគ្រឿងផ្សំដូចជា កាពិ ខ្ទឹមស ម្ទេស ស្ករស ទឹកត្រី និងក្រូចឆ្មារ។",
      double ratingValue = 3.5}) {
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
            width: MediaQuery.sizeOf(context).width / 2,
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
        children: [
          ReadMoreText(
            description,
            textAlign: TextAlign.justify,
            trimCollapsedText: " មើលលម្អិត",
            trimExpandedText: " see less",
            trimLines: 5,
            trimMode: TrimMode.Line,
          )
        ],
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 20,
        children: [
          titleSection(),
          bodySection(),
        ],
      ),
    );
  }
}
