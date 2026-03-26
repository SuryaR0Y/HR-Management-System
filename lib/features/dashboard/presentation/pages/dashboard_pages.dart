import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/advance_salary/presentation/screens/advance_salary_screen.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/dashboard/dashboard_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/notification_count/notification_count_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/blocs/user_info/user_info_bloc.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/news_list_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/app_bar_action_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/quick_action_widget.dart';
import 'package:hrmware/features/dashboard/presentation/widgets/tips_list_widget.dart';
import 'package:hrmware/features/expense/presentation/screens/expense_screen.dart';
import 'package:hrmware/features/root/bloc/root_bloc.dart';
import 'package:hrmware/widget/custom_circular_avatar.dart';
import 'package:hrmware/widget/loader.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:permission_handler/permission_handler.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with WidgetsBindingObserver {
  var imageUrl = '';
  var name = '';

  late final DashboardBloc _dashboardBloc;
  late final NotificationCountBloc _notificationCountBloc;
  late final UserInfoBloc _userInfoBloc;

  bool isLocationPermissionDenied = false;
  bool isLocationServiceDisabled = false;

  @override
  void initState() {
    super.initState();
    // _initialCall();

    _dashboardBloc = context.read<DashboardBloc>();
    _dashboardBloc.add(DashboardLoadEvent());

    _notificationCountBloc = context.read<NotificationCountBloc>();
    _notificationCountBloc.add(NotificationCountLoadEvent());

    _userInfoBloc = context.read<UserInfoBloc>();
    _userInfoBloc.add(FetchUserInfoEvent());

    WidgetsBinding.instance.addObserver(this);
    checkLocationPermission();
    checkLocationService();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      checkLocationPermission();
      checkLocationService();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // void _initialCall() {
  //   context.read<DashboardBloc>().add(DashboardLoadEvent());
  //   context.read<NotificationCountBloc>().add(NotificationCountLoadEvent());
  //   context.read<UserInfoBloc>().add(FetchUserInfoEvent());
  // }

  Future<void> checkLocationPermission() async {
    final status = await Permission.location.status;

    if (status.isDenied || status.isPermanentlyDenied) {
      isLocationPermissionDenied = true;
    } else {
      isLocationPermissionDenied = false;
    }
  }

  Future<void> checkLocationService() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();

    setState(() {
      isLocationServiceDisabled = !serviceEnabled;
    });
  }

  Future<void> _handleLocationPermissionTap() async {
    final status = await Permission.location.status;

    if (status.isDenied) {
      final result = await Permission.location.request();

      if (result.isGranted) {
        setState(() {
          isLocationPermissionDenied = false;
        });
      }
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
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
            return LoadingAnimationWidget.beat(color: context.colorScheme.primary, size: AppConstants.size10);
          } else if (state is UserInfoLoaded) {
            return Padding(
              padding: const EdgeInsets.all(9),
              child: CustomCircularAvatar(url: imageUrl, name: name),
            );
          } else {
            return Padding(
              padding: const EdgeInsets.all(9),
              child: CustomCircularAvatar(url: '', name: name),
            );
          }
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
                  text: 'ID : ${state.userInfo.employeeId}',
                  style: context.textTheme.bodySmall?.copyWith(fontSize: AppConstants.fontSize9),
                ),
              ],
            ),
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
                          Text(StringConstants.somethingWentWrong, style: context.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w500)),
                          const Gap(AppConstants.spacing15),
                          Text(StringConstants.unknownError, style: context.textTheme.bodyMedium, textAlign: TextAlign.center),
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
                        isLocationPermissionDenied
                            ? Padding(
                                padding: const EdgeInsets.symmetric(vertical: 5),
                                child: InkWell(
                                  onTap: () {
                                    _handleLocationPermissionTap();
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: ColorPalette.redContainer,
                                      border: Border.all(color: ColorPalette.error, width: 0.3),
                                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                                    ),
                                    child: const Text(
                                      'Location permission is turned off. Tap here to turn it on.',
                                      style: TextStyle(color: ColorPalette.error),
                                    ),
                                  ),
                                ),
                              )
                            : isLocationServiceDisabled
                            ? Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: ColorPalette.redContainer,
                                    border: Border.all(color: ColorPalette.error, width: 0.3),
                                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                                  ),
                                  child: const Row(
                                    children: [
                                      Text('Please turn on your device location.', style: TextStyle(color: ColorPalette.error)),
                                      Spacer(),
                                    ],
                                  ),
                                ),
                              )
                            : const SizedBox(),
                        Text(
                          StringConstants.quickActions,
                          style: context.textTheme.titleMedium?.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: context.colorScheme.onPrimary,
                          ),
                        ),
                        const Gap(AppConstants.spacing10),
                        BlocBuilder<RootBloc, RootState>(
                          builder: (context, state) {
                            final RootBloc rootBloc = context.read<RootBloc>();
                            return Wrap(
                              spacing: 5,
                              runSpacing: 10,
                              children: [
                                QuickActionWidget(
                                  actionTitle: 'Request Leave',
                                  iconContainerColor: ColorPalette.iconContainer,
                                  icon: Icon(Icons.calendar_month_outlined, color: context.colorScheme.primary),
                                  action: () {
                                    rootBloc.add(OnBottomTapChangeEvent(3));
                                  },
                                ),
                                QuickActionWidget(
                                  actionTitle: 'My Attendance',
                                  iconContainerColor: ColorPalette.greenContainer,
                                  icon: const Icon(Icons.query_builder, color: ColorPalette.approved),
                                  action: () {
                                    rootBloc.add(OnBottomTapChangeEvent(2));
                                  },
                                ),
                                QuickActionWidget(
                                  actionTitle: 'Expense',
                                  iconContainerColor: ColorPalette.yellowContainer,
                                  icon: Image.asset('assets/images/reimbursement.png', height: 25, color: ColorPalette.inProgress),
                                  action: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return const ExpenseScreen();
                                        },
                                      ),
                                    );
                                  },
                                ),
                                QuickActionWidget(
                                  actionTitle: 'Advance Salary',
                                  iconContainerColor: ColorPalette.purpleContainer,
                                  icon: Image.asset('assets/images/payday-advance.png', height: 25, color: ColorPalette.primaryFixed),
                                  action: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return const AdvanceSalaryScreen();
                                        },
                                      ),
                                    );
                                  },
                                ),
                              ],
                            );
                          },
                        ),
                        const Gap(AppConstants.spacing10),
                        Text(
                          StringConstants.companyNews,
                          style: context.textTheme.titleMedium?.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: context.colorScheme.onPrimary,
                          ),
                        ),
                        const Gap(AppConstants.spacing10),
                        NewsListWidget(list: state.newsList),
                        const Gap(AppConstants.spacing10),
                        Text(
                          StringConstants.helpfulTips,
                          style: context.textTheme.titleMedium?.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: context.colorScheme.onPrimary,
                          ),
                        ),
                        const Gap(AppConstants.spacing10),
                        TipsListWidget(list: state.tipsList),
                      ],
                    ),
                  );
                } else {
                  return SizedBox(height: context.height * .80, child: const Loader());
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
