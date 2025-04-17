import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/list_widget.dart';
import 'package:hrmware/widget/custom_circular_avatar.dart';
import 'package:hrmware/widget/loader.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    _initialCall();
    super.initState();
  }

  void _initialCall() {
    context.read<DashboardBloc>().add(DashboardLoadEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: context.colorScheme.surface,
        leading: Container(
          padding: const EdgeInsets.all(10),
          child: InkWell(
            onTap: () => context.push(AppRoute.profileScreen),
            child: const CustomCircularAvatar(
              radius: AppConstants.radius20,
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hey, Suva',
              style: TextStyle(
                color: context.colorScheme.primary,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                fontFamily: "Poppins",
              ),
            ),
            Text(
              'Welcome back',
              style: TextStyle(
                color: context.colorScheme.primary,
                fontSize: 8,
                fontFamily: "Poppins",
              ),
            ),
          ],
        ),
        actions: const [
          // AppBarActionWidget(),
        ],
        titleTextStyle:
            TextStyle(fontSize: 20, color: context.colorScheme.primary),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacing10,
                horizontal: AppConstants.spacing15),
            child: BlocConsumer<DashboardBloc, DashboardState>(
              listener: (context, state) {
                if (state is NewsError) {
                  return context.showSnackBar(state.error);
                }
                if (state is TipsError) {
                  return context.showSnackBar(state.error);
                }
              },
              builder: (context, state) {
                if (state is DashboardInitial) {
                  return Container();
                }
                if (state is DashboardLoading) {
                  return SizedBox(
                    height: context.height * .80,
                    child: const Loader(),
                  );
                }
                if (state is DashboardLoaded) {
                  return Column(
                    children: [
                      ListWidget(
                          list: state.newsList,
                          title: 'Organization News',
                          isNews: true),
                      const Gap(AppConstants.spacing30),
                      ListWidget(
                          list: state.tipsList,
                          title: 'Tips For You',
                          isNews: false),
                    ],
                  );
                }
                return SizedBox(
                  height: context.height * .80,
                  child: const Center(
                    child: Text(
                      StringConstants.wentWrong,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
