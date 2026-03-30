import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/constants/color_palette.dart';
import 'package:hrmware/core/model/menu_icon.dart';
import 'package:hrmware/widget/icon_container.dart';

class ListConstants {
  static final List<IconData> bottomNavigationBarMenu = [
    Icons.home_outlined,
    Icons.currency_rupee_outlined,
    Icons.query_builder,
    Icons.calendar_month_outlined,
  ];

  static final List<MenuIcon> mainMenu = [
    MenuIcon(
      title: "Organization",
      icon: const Image(image: AssetImage('assets/images/organization.png'), height: AppConstants.size24, color: ColorPalette.primary),
    ),
    MenuIcon(
      title: "News & Tips",
      icon: const Image(image: AssetImage('assets/images/news-tips.png'), height: AppConstants.size24, color: ColorPalette.primary),
    ),
    MenuIcon(
      title: "My Expense",
      icon: const Image(image: AssetImage('assets/images/reimbursement.png'), height: AppConstants.size24, color: ColorPalette.primary),
    ),
    MenuIcon(
      title: "Advance Salary",
      icon: const Image(image: AssetImage('assets/images/payday-advance.png'), height: AppConstants.size24, color: ColorPalette.primary),
    ),
  ];

  static List<Map<String, dynamic>> get profileOptions {
    return [
      {
        'index': 0,
        'title': "Profile Settings",
        'icon': const IconContainer(
          icon: Image(image: AssetImage('assets/images/profile-edit.png'), height: 22, color: ColorPalette.primary),
        ),
      },
      {
        'index': 1,
        'title': "Documents",
        'icon': const IconContainer(
          icon: Image(image: AssetImage('assets/images/document.png'), height: 22, color: ColorPalette.primary),
        ),
      },
      {
        'index': 2,
        'title': "Get Free HR Expert Support",
        'icon': const IconContainer(icon: Icon(Icons.help_outline, size: 20, color: ColorPalette.primary)),
      },
      {
        'index': 3,
        'title': "Change Password",
        'icon': IconContainer(icon: Image.asset('assets/images/rotation-lock.png', color: ColorPalette.primary, height: 20)),
      },
      {'index': 4, 'title': "Logout", 'icon': const IconContainer(icon: Icon(Icons.logout, size: 20, color: ColorPalette.primary))},
    ];
  }

  static List<Map<String, dynamic>> get documentsData {
    return [
      {'index': 0, 'title': "Aadhar Card", 'description': 'N.A.', 'date': '14-11-2025'},
      {'index': 1, 'title': "Pan Card", 'description': 'N.A.', 'date': '16-11-2025'},
      {'index': 2, 'title': "Voter Card", 'description': 'N.A.', 'date': '22-11-2025'},
      {'index': 3, 'title': "E-Bill", 'description': 'N.A.', 'date': '30-11-2025'},
      {'index': 4, 'title': "10th Registration", 'description': 'N.A.', 'date': '1-12-2025'},
      {'index': 5, 'title': "	10th Admit Card", 'description': 'N.A.', 'date': '14-11-2025'},
      {'index': 6, 'title': "	10th Result", 'description': 'N.A.', 'date': '14-11-2025'},
      {'index': 7, 'title': "	10th Certificate", 'description': 'N.A.', 'date': '14-11-2025'},
      {'index': 8, 'title': "Aadhar Card", 'description': 'N.A.', 'date': '14-11-2025'},
      {'index': 9, 'title': "Aadhar Card", 'description': 'N.A.', 'date': '14-11-2025'},
      {'index': 10, 'title': "Aadhar Card", 'description': 'N.A.', 'date': '14-11-2025'},
      {'index': 11, 'title': "Aadhar Card", 'description': 'N.A.', 'date': '14-11-2025'},
    ];
  }

  static List<Map<String, dynamic>> get expenseData {
    return [
      {
        'requestId': '#ADV001',
        'employeeId': 'VYA0002',
        'status': 'Paid',
        'statusBackground': ColorPalette.greenContainer,
        'statusTextColor': ColorPalette.approved,
        'description': 'Client Meeting Lunch',
        'expenseAmount': '\$ 750.00',
        'AmountApproved': '\$ 600.00',
        'isApproved': true,
        'approvedBy': 'Anand 1 Singh',
        'approvedDate': '15-09-2025',
        'approvedTime': '07:44 PM',
        'items': [
          {
            'index': '01',
            'title': 'Meals',
            'amount': '\$250.00',
            'date': '12-09-2025',
            'description': 'Client Meeting Lunch - Q3 planning.',
            'pdf': 'restaurant_bill.pdf',
          },
          {
            'index': '02',
            'title': 'Travel',
            'amount': '\$350.00',
            'date': '13-09-2025',
            'description': 'Taxi fare to client office and back',
            'pdf': 'taxi_receipt.pdf',
          },
        ],
      },
      {
        'requestId': '#ADV002',
        'employeeId': 'VYA0002',
        'status': 'Pending',
        'statusBackground': ColorPalette.yellowContainer,
        'statusTextColor': ColorPalette.inProgress,
        'description': 'Team Offsite Travel Expenses',
        'expenseAmount': '\$ 150.00',
        'AmountApproved': '\$ 150.00',
        'isApproved': false,
        'approvedBy': 'N/A',
        'approvedDate': 'N/A',
        'approvedTime': 'N/A',
        'items': [
          {
            'index': '01',
            'title': 'Hotel',
            'amount': '\$250.00',
            'date': '14-09-2025',
            'description': 'Stay for Client Meeting',
            'pdf': 'hotel_bill.pdf',
          },
          {
            'index': '02',
            'title': 'Travel',
            'amount': '\$350.00',
            'date': '15-09-2025',
            'description': 'Taxi fare to client office and back',
            'pdf': 'taxi_receipt.pdf',
          },
        ],
      },
      {
        'requestId': '#ADV003',
        'employeeId': 'VYA0002',
        'status': 'Rejected',
        'statusBackground': ColorPalette.redContainer,
        'statusTextColor': ColorPalette.error,
        'description': 'Office Supplies Purchase',
        'expenseAmount': '\$ 50.00',
        'AmountApproved': '\$ 0.00',
        'isApproved': false,
        'approvedBy': 'N/A',
        'approvedDate': 'N/A',
        'approvedTime': 'N/A',
        'items': [],
      },
    ];
  }

  static List<Map<String, dynamic>> get advanceSalaryData {
    return [
      {
        'requestId': '#ADV0001',
        'requestDate': 'Oct 26, 2023',
        'status': 'Approved',
        'statusBackground': ColorPalette.greenContainer,
        'statusTextColor': ColorPalette.approved,
        'amount': '\$ 500.00',
        'returnType': 'Installment',
        'repaymentPlan': 'Monthly',
        'installments': '5',
        'firstDeduction': 'Nov, 2023',
        'deductionCycle': '\$ 100.00',
      },
      {
        'requestId': '#ADV0002',
        'requestDate': 'Sep 15, 2023',
        'status': 'Pending',
        'statusBackground': ColorPalette.yellowContainer,
        'statusTextColor': ColorPalette.inProgress,
        'amount': '\$ 1,200.00',
        'returnType': 'Installment',
        'repaymentPlan': 'Monthly',
        'installments': '12',
        'firstDeduction': 'Oct, 2023',
        'deductionCycle': '\$ 100.00',
      },
      {
        'requestId': '#ADV0003',
        'requestDate': 'Aug 02, 2023',
        'status': 'Rejected',
        'statusBackground': ColorPalette.redContainer,
        'statusTextColor': ColorPalette.error,
        'amount': '\$ 300.00',
        'returnType': 'One Time',
        'repaymentPlan': 'N/A',
        'installments': 'N/A',
        'firstDeduction': 'Sep, 2023',
        'deductionCycle': '\$ 300.00',
      },
    ];
  }

  static List<Map<String, dynamic>> get expenseClaimData {
    return [
      {
        'category': 'Travel Expense',
        'amount': '125.50',
        'date': '15/03/2024',
        'attachment': 'taxi_receipt.pdf',
        'description':
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis sodales semper lectus, sit amet blandit nunc imperdiet at. Quisque vulputate mollis felis sit amet tincidunt. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Vivamus eu condimentum augue, pellentesque egestas odio.',
      },
      {
        'category': 'Office Expense',
        'amount': '42.00',
        'date': '14/05/2024',
        'attachment': '',
        'description':
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis sodales semper lectus, sit amet blandit nunc imperdiet at. Quisque vulputate mollis felis sit amet tincidunt. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Vivamus eu condimentum augue, pellentesque egestas odio.',
      },
      {
        'category': 'Travel Expense',
        'amount': '125.50',
        'date': '15/03/2024',
        'attachment': 'taxi_receipt.pdf',
        'description':
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis sodales semper lectus, sit amet blandit nunc imperdiet at. Quisque vulputate mollis felis sit amet tincidunt. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Vivamus eu condimentum augue, pellentesque egestas odio.',
      },
      {
        'category': 'Office Expense',
        'amount': '42.00',
        'date': '14/05/2024',
        'attachment': '',
        'description':
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis sodales semper lectus, sit amet blandit nunc imperdiet at. Quisque vulputate mollis felis sit amet tincidunt. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Vivamus eu condimentum augue, pellentesque egestas odio.',
      },
      {
        'category': 'Travel Expense',
        'amount': '125.50',
        'date': '15/03/2024',
        'attachment': 'taxi_receipt.pdf',
        'description':
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis sodales semper lectus, sit amet blandit nunc imperdiet at. Quisque vulputate mollis felis sit amet tincidunt. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Vivamus eu condimentum augue, pellentesque egestas odio.',
      },
      {
        'category': 'Office Expense',
        'amount': '42.00',
        'date': '14/05/2024',
        'attachment': '',
        'description':
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis sodales semper lectus, sit amet blandit nunc imperdiet at. Quisque vulputate mollis felis sit amet tincidunt. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Vivamus eu condimentum augue, pellentesque egestas odio.',
      },
      {
        'category': 'Travel Expense',
        'amount': '125.50',
        'date': '15/03/2024',
        'attachment': 'taxi_receipt.pdf',
        'description':
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis sodales semper lectus, sit amet blandit nunc imperdiet at. Quisque vulputate mollis felis sit amet tincidunt. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Vivamus eu condimentum augue, pellentesque egestas odio.',
      },
      {
        'category': 'Office Expense',
        'amount': '42.00',
        'date': '14/05/2024',
        'attachment': '',
        'description':
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis sodales semper lectus, sit amet blandit nunc imperdiet at. Quisque vulputate mollis felis sit amet tincidunt. Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Vivamus eu condimentum augue, pellentesque egestas odio.',
      },
    ];
  }

  static List<Map<String, dynamic>> returnType = [
    {'id': '0', 'type': 'One Time', 'value': 'one_time'},
    {'id': '1', 'type': 'Installment', 'value': 'installments'},
  ];

  static List<Map<String, dynamic>> repaymentPlan = [
    {'id': '0', 'type': 'One Time', 'value': 'one_time'},
    {'id': '1', 'type': 'Monthly', 'value': 'monthly'},
  ];

  static List<Map<String, dynamic>> status = [
    {'id': 0, 'type': 'Started Working'},
    {'id': 1, 'type': 'In Progress'},
    {'id': 2, 'type': 'Completed'},
  ];

  static List<Map<String, dynamic>> leavesType = [
    {'id': 0, 'type': 'Sick Leave'},
    {'id': 1, 'type': 'Casual Leave'},
  ];

  static List<Map<String, dynamic>> yesOrNo = [
    {'id': 1, 'type': 'Yes'},
    {'id': 0, 'type': 'No'},
  ];
}
