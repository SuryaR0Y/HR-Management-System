import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hrmware/core/constants/string_constants.dart';
import 'package:hrmware/core/endpoints/app_endpoints.dart';
import 'package:hrmware/core/error/failures.dart';
import 'package:hrmware/core/network/dio_client.dart';
import 'package:hrmware/features/salary/data/models/salary_components_model.dart';
import 'package:hrmware/features/salary/data/models/salary_details_model.dart';
import 'package:hrmware/features/salary/domain/entities/salary_components.dart';
import 'package:hrmware/features/salary/domain/entities/salary_details.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';

abstract class SalaryRemoteDatasources {
  Future<List<SalaryDetails>> getSalary(int pageKey);
  Future<List<SalaryComponents>> getSalaryComponents(String salaryDetailsId);
  Future<void> downloadPaySlip(String salaryDetailsId, fileResponseType, response);
}

class SalaryRemoteDatasourcesImpl extends SalaryRemoteDatasources {
  final DioClient client;
  final _pageSize = 10;
  SalaryRemoteDatasourcesImpl({required this.client});

  @override
  Future<List<SalaryDetails>> getSalary(int pageKey) async {
    try {
      final response = await client.dio.get(
        AppEndpoints.salaryHistory,
        queryParameters: {"items_per_page": _pageSize, "page": pageKey},
      );
      if (response.statusCode == 200) {
        final List<dynamic> salaryList = response.data['data']['employee_salary_history_data'];
        final List<SalaryDetails> detailsList = [];
        for (int index = 0; index < salaryList.length; index++) {
          detailsList.add(SalaryDetailsModel.fromJson(salaryList[index]['salary_details']));
        }
        return detailsList;
      } else {
        throw const ServerFailure(StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<SalaryComponents>> getSalaryComponents(String salaryDetailsId) async {
    try {
      final response = await client.dio.get('${AppEndpoints.salary + salaryDetailsId}  ', queryParameters: {'salary_details_id': salaryDetailsId});

      if (response.statusCode == 200) {
        final List<dynamic> result = response.data['data']['salary_components'];

        return List.from(result.map((item) => SalaryComponentsModel.fromJson(item)));
      } else {
        throw ServerFailure(response.statusMessage ?? StringConstants.wentWrong);
      }
    } on DioException catch (e) {
      throw ServerFailure(e.response?.data['error_message']);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  // @override
  // Future<void> downloadPaySlip(String salaryDetailsId, fileResponseType, response) async {
  //   try {
  //     final result = await client.dio.get('${AppEndpoints.paySlip + salaryDetailsId}/generate',
  //         options: Options(responseType: ResponseType.bytes, followRedirects: false),
  //         queryParameters: {'file_response_type': fileResponseType, 'response': response});
  //     if (result.statusCode == 200) {
  //       // Extract filename from Content-Disposition
  //       String? contentDisposition = result.headers.value('content-disposition');
  //       String filename = "downloaded_file";
  //       if (contentDisposition != null && contentDisposition.contains("filename=")) {
  //         filename = contentDisposition.split("filename=")[1].replaceAll('"', '');
  //       }

  //       // Save to app's documents directory
  //       final dir = await getApplicationDocumentsDirectory();
  //       final file = File("${dir.path}/$filename");
  //       await file.writeAsBytes(result.data);

  //       print("File saved at: ${file.path}");
  //       return;
  //     } else {
  //       throw const ServerFailure(StringConstants.wentWrong);
  //     }
  //   } on DioException catch (err) {
  //     throw ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong);
  //   }
  // }

  @override
  Future<void> downloadPaySlip(String salaryDetailsId, fileResponseType, response) async {
    try {
      final result = await client.dio.get('${AppEndpoints.paySlip + salaryDetailsId}/generate',
          options: Options(responseType: ResponseType.bytes, followRedirects: false),
          queryParameters: {'file_response_type': fileResponseType, 'response': response});
      if (result.statusCode == 200) {
        final List<int> content = result.data;
        var uuid = const Uuid();
        String fileName = 'HRMWare_Pay_Slip_${uuid.v1()}.pdf';

        if (Platform.isAndroid) {
          //getting the storage directory for android
          Directory? storageDirectory = await getExternalStorageDirectory();
          //checking requesting for storage permission
          if (await Permission.manageExternalStorage.request().isGranted) {
            //getting app directory
            String appDirPath = '';
            List<String> storageDirectories = storageDirectory?.path.split('/') ?? [];
            if (storageDirectories.isEmpty) return;
            for (String folder in storageDirectories) {
              if (folder != 'Android') {
                appDirPath += '$folder/';
              } else {
                break;
              }
            }

            appDirPath += 'HRMWare/';
            Directory appDirectory = Directory(appDirPath);
            //creating directory if it doesn't exist already
            if (!await appDirectory.exists()) {
              appDirectory.create();
            }
            //creating file path
            File file = File('${appDirectory.path}$fileName');
            print('working - ${appDirectory.path}$fileName');

            if (!await file.exists()) {
              await file.create();
            }
            await file.writeAsBytes(content);
            return;
          }
        } else if (Platform.isIOS) {
          //getting application document directory
          Directory appDocumentDir = await getApplicationDocumentsDirectory();
          File file = File('${appDocumentDir.path}/$fileName');
          if (!await file.exists()) {
            file.writeAsBytes(content);
          }
          return;
        } else {
          throw const ServerFailure(StringConstants.wentWrong);
        }
      }
    } on DioException catch (err) {
      throw ServerFailure(err.response?.data['error_message'] ?? StringConstants.wentWrong);
    }
  }
}
