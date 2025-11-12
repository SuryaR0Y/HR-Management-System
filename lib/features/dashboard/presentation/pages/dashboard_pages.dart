import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/config/routes/app_route.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/dashboard/dashboard_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification_count/notification_count_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/user_info/user_info_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/news_list_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/app_bar_action_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/quick_action_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/tips_list_widget.dart';
import 'package:hrmware/features/root/bloc/root_bloc.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  var imageUrl = '';
  var name = '';

  @override
  void initState() {
    _initialCall();
    super.initState();
  }

  void _initialCall() {
    context.read<DashboardBloc>().add(DashboardLoadEvent());
    context.read<NotificationCountBloc>().add(NotificationCountLoadEvent());
    context.read<UserInfoBloc>().add(FetchUserInfoEvent());
  }

  AppBar dashboardAppBar() => AppBar(
        backgroundColor: context.colorScheme.onSecondary,
        leading: InkWell(
          onTap: () => context.push('/profile'),
          child: BlocConsumer<UserInfoBloc, UserInfoState>(
            listener: (context, state) {
              if (state is UserInfoLoaded) {
                imageUrl = state.userInfo.profileImage;
                name = state.userInfo.name;
              }
            },
            builder: (context, state) {
              if (state is UserInfoLoading) {
                return LoadingAnimationWidget.beat(
                  color: context.colorScheme.primary,
                  size: AppConstants.size10,
                );
              }

              return Padding(
                padding: const EdgeInsets.all(9),
                child: CircleAvatar(
                  backgroundColor: context.colorScheme.primary,
                  child: Text(name.isNotEmpty ? name[0] : '',
                      style:
                          context.textTheme.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.bold, color: context.colorScheme.onSecondary)),
                ),
              );
            },
          ),
        ),
        titleSpacing: 2,
        title: BlocBuilder<UserInfoBloc, UserInfoState>(
          builder: (context, state) {
            if (state is UserInfoLoaded) {
              return RichText(
                text: TextSpan(
                    text: 'Hey! ${state.userInfo.firstName}\n',
                    style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
                    children: [
                      TextSpan(
                          text: StringConstants.welcomeBack,
                          style: context.textTheme.bodySmall?.copyWith(
                            fontSize: AppConstants.fontSize9,
                          )),
                    ]),
              );
            } else {
              return Container();
            }
          },
        ),
        actions: const [AppBarActionWidget()],
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: context.colorScheme.surface,
      appBar: dashboardAppBar(),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppConstants.spacing10, horizontal: AppConstants.spacing15),
            child: BlocBuilder<DashboardBloc, DashboardState>(
              builder: (context, state) {
                if (state is DashboardError) {
                  return Center(
                    child: SizedBox(
                      height: context.height * .80,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            StringConstants.somethingWentWrong,
                            style: context.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w500),
                          ),
                          const Gap(AppConstants.spacing15),
                          Text(
                            StringConstants.unknownError,
                            style: context.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (state is DashboardLoaded) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          StringConstants.quickActions,
                          style: context.textTheme.titleMedium
                              ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold, color: context.colorScheme.onPrimary),
                        ),
                        const Gap(AppConstants.spacing10),
                        BlocBuilder<RootBloc, RootState>(builder: (context, state) {
                          final RootBloc rootBloc = context.read<RootBloc>();
                          return Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              QuickActionWidget(
                                actionTitle: 'Request Leave',
                                iconContainerColor: ColorPalette.iconContainer,
                                icon: Icon(
                                  Icons.calendar_month_outlined,
                                  color: context.colorScheme.primary,
                                ),
                                action: () {
                                  rootBloc.add(OnBottomTapChangeEvent(3));
                                },
                              ),
                              QuickActionWidget(
                                actionTitle: 'My Attendance',
                                iconContainerColor: ColorPalette.greenContainer,
                                icon: const Icon(
                                  Icons.query_builder,
                                  color: ColorPalette.approved,
                                ),
                                action: () {
                                  rootBloc.add(OnBottomTapChangeEvent(2));
                                },
                              ),
                              QuickActionWidget(
                                actionTitle: 'Advance Salary',
                                iconContainerColor: ColorPalette.purpleContainer,
                                icon: const Image(
                                  image: AssetImage('assets/images/payday-advance.png'),
                                  height: AppConstants.size24,
                                  color: ColorPalette.primaryFixed,
                                ),
                                action: () {
                                  GoRouter.of(context).go(AppRoute.advance);
                                },
                              ),
                              QuickActionWidget(
                                actionTitle: 'My Expense',
                                iconContainerColor: ColorPalette.yellowContainer,
                                icon: const Image(
                                  image: AssetImage('assets/images/reimbursement.png'),
                                  height: AppConstants.size24,
                                  color: ColorPalette.inProgress,
                                ),
                                action: () {
                                  GoRouter.of(context).go(AppRoute.expense);
                                },
                              ),
                            ],
                          );
                        }),
                        const Gap(AppConstants.spacing10),
                        Text(
                          StringConstants.companyNews,
                          style: context.textTheme.titleMedium
                              ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold, color: context.colorScheme.onPrimary),
                        ),
                        const Gap(AppConstants.spacing10),
                        NewsListWidget(list: state.newsList),
                        const Gap(AppConstants.spacing10),
                        Text(
                          StringConstants.helpfulTips,
                          style: context.textTheme.titleMedium
                              ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold, color: context.colorScheme.onPrimary),
                        ),
                        const Gap(AppConstants.spacing10),
                        TipsListWidget(list: state.tipsList),
                      ],
                    ),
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
