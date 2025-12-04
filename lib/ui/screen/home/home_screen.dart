// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:weathers/app/controller/search_controller/bloc/search_bloc.dart';
import 'package:weathers/ui/widget/background/background_widget.dart';
import 'package:weathers/ui/widget/containers/containers_widget.dart';
import 'package:weathers/ui/widget/search_view/search_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BackgroundWidget(
      floatingActionButton: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          if (state.isPopUp) {
            return SizedBox();
          } else {
            return FloatingActionButton(
              onPressed: () {
                context.read<SearchBloc>().add(SearchBoxOpen());
              },
              child: Icon(Icons.search),
            );
          }
        },
      ),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    Gap(50.h),
                    Text(
                      "MY LOCATION",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Gap(5.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.location_on,
                          color: Colors.white,
                          size: 20.sp,
                        ),
                        Gap(3.w),
                        Text(
                          "Rangpu Bangladesh",
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    Gap(10.h),
                    ContainersWidget(
                      width: double.infinity,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "location",
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              "30°",
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontSize: 80.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              "Colud",
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Gap(35.h),

                    ContainersWidget(
                      width: double.infinity,
                      height: 100.h,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/humidity.png",
                                color: Color(0xffffffff),
                                width: 30.sp,
                              ),
                              Text("Humidity%"),
                            ],
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/windy.png",
                                color: Color(0xffffffff),
                                width: 30.sp,
                              ),
                              Text("Humidity%"),
                            ],
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/eye.png",
                                color: Color(0xffffffff),
                                width: 30.sp,
                              ),
                              Text("Humidity%"),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Gap(20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "Hourly Weathers",
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    Gap(2.h),
                    ContainersWidget(
                      width: double.infinity,
                      height: 100.h,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: 10,
                        separatorBuilder: (context, index) => Gap(20.w),
                        itemBuilder: (context, index) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("10 AM"),
                              Text("Icon"),
                              Text("10°"),
                            ],
                          );
                        },
                      ),
                    ),
                    Gap(20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "Future Weathers",
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    Gap(2.h),

                    ContainersWidget(
                      width: double.infinity,
                      height: 150.h,
                      child: ListView.separated(
                        itemCount: 7,
                        separatorBuilder: (_, _) => Gap(20.h),
                        itemBuilder: (_, index) {
                          return Row(
                            children: [
                              Expanded(child: Text("Day")),
                              Expanded(child: Text("icon")),
                            ],
                          );
                        },
                      ),
                    ),
                    Gap(100.h),
                  ],
                ),
              ),
            ),
          ),

          //search screen viwe
          BlocBuilder<SearchBloc, SearchState>(
            builder: (context, state) {
              if (state.isPopUp) {
                return GestureDetector(
                  onTap: () {
                    context.read<SearchBloc>().add(SearchBoxClose());
                  },
                  child: SearchView(),
                );
              }
              return SizedBox();
            },
          ),
        ],
      ),
    );
  }
}
