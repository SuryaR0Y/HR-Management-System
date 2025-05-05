import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/dashboard/dashboard_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification_count/notification_count_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/list_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/app_bar_action_widget.dart';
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
    context.read<NotificationCountBloc>().add(NotificationCountLoadEvent());
  }

  AppBar dashboardAppBar() => AppBar(
        backgroundColor: context.colorScheme.surface,
        leading: InkWell(
          onTap: () => {print("huhhfklmwf"), context.push('/profile')},
          child: const Padding(
            padding: EdgeInsets.only(
                left: AppConstants.spacing10,
                top: AppConstants.spacing5,
                bottom: AppConstants.spacing5),
            child: CustomCircularAvatar(),
          ),
        ),
        titleSpacing: 5,
        title: RichText(
          text: TextSpan(
              text: 'Hey! Suva\n',
              style: context.textTheme.bodySmall
                  ?.copyWith(fontWeight: FontWeight.bold),
              children: [
                TextSpan(
                    text: StringConstants.welcomeBack,
                    style: context.textTheme.bodySmall?.copyWith(
                      fontSize: AppConstants.fontSize9,
                    )),
              ]),
        ),
        actions: const [AppBarActionWidget()],
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: dashboardAppBar(),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacing10,
                horizontal: AppConstants.spacing15),
            child: BlocBuilder<DashboardBloc, DashboardState>(
              builder: (context, state) {
                if (state is DashboardError) {
                  return SizedBox(
                    height: context.height * .80,
                    child: Text(state.error),
                  );
                } else if (state is DashboardLoaded) {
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
                } else {
                  return SizedBox(
                    height: context.height * .80,
                    child: const Loader(),
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
