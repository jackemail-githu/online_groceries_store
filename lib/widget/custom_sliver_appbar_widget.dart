import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../gen/assets.gen.dart';

class CustomSliverAppbarWidget extends StatelessWidget {
  const CustomSliverAppbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(onPressed: () {}, icon: SvgPicture.asset(Assets.icons.chevronLeft)),
          IconButton(onPressed: () {}, icon: SvgPicture.asset(Assets.icons.download))
        ],
      ),
      expandedHeight: 350,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: ClipRRect(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16),
              bottomRight: Radius.circular(16)
          ),
          child: Image.network(
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0PRHkKk5RhFuBgYiTrGXXwYmYNCZ8zCJQu57rZEbnM4XRLtircYZSflfWD-GJ2Tsx-WA&usqp=CAU",
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
