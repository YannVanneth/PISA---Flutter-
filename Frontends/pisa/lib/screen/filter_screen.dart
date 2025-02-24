import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SilterScreen extends StatefulWidget {
  const SilterScreen({super.key});

  @override
  State<SilterScreen> createState() => _SilterScreenState();
}

class _SilterScreenState extends State<SilterScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.05,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    spacing: 15,
                    children: [
                      SvgPicture.asset(
                        'assets/icons/iconfilter.svg',
                      ),
                      const Text(
                        'Soup Category',
                        style: TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 15,
                ),
              ),
              SliverGrid.builder(
                itemCount: 10,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing:
                      (66 / MediaQuery.sizeOf(context).width) * 100,
                  mainAxisSpacing:
                      (66 / MediaQuery.sizeOf(context).width) * 100,
                ),
                itemBuilder: (context, index) => content(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget content() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 5,
            offset: Offset(0, 0),
          )
        ],
      ),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
              ),
              child: CachedNetworkImage(
                imageUrl:
                    'https://spicygelato.kitchen/wp-content/uploads/2022/05/PXL_20210820_191533648-1024x805.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('ឆាឡុកឡាក់'),
                Text('ឆ្ងុយឆ្ងាញ់ថែមទាំងមានបន្លែ'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
