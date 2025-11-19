import 'package:flutter/material.dart';
import 'package:hrmware/core/utils/extensions.dart';
import 'package:hrmware/features/news_and_tips/presentation/widget/news_list.dart';
import 'package:hrmware/features/news_and_tips/presentation/widget/tips_list.dart';

class NewsAndTipsScreen extends StatefulWidget {
  const NewsAndTipsScreen({super.key});

  @override
  State<NewsAndTipsScreen> createState() => _NewsAndTipsScreenState();
}

class _NewsAndTipsScreenState extends State<NewsAndTipsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Tab> myTabs = const [
    Tab(
      child: Text(
        'News',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    Tab(
      child: Text(
        'Tips',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: myTabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: context.colorScheme.onSecondary,
          title: Text(
            "News & Tips",
            style: context.textTheme.titleMedium!.copyWith(color: context.colorScheme.onPrimary, fontWeight: FontWeight.bold),
          ),
          leading: BackButton(
            color: context.colorScheme.onPrimary,
          ),
          bottom: TabBar(controller: _tabController, tabs: myTabs),
        ),
        body: SafeArea(
          child: TabBarView(
            controller: _tabController,
            children: const [
              NewsList(),
              TipsList(),
            ],
          ),
        ),
      ),
    );
  }
}
