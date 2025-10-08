import 'dart:async';
import 'dart:convert';
import 'package:winclub/core/data/network/dio/dio_client.dart';
import 'package:winclub/data/network/constants/endpoints.dart';
import 'package:winclub/data/network/interceptors/status_code.dart';
import 'package:winclub/domain/entity/transaction/program.dart';
import 'package:winclub/domain/entity/transaction/transaction.dart';
import 'package:dio/dio.dart';

class AuthApi {
  final DioClient _dioClient;
  AuthApi(this._dioClient);

  Future<ProgramModelList> getListPrograms(String cageCode) async {
    try {
      final response = await _dioClient.dio
          .get(Endpoints.baseUrl + '/api/v2/ti/ti-program-active?cageCode=$cageCode',
              options: Options(validateStatus: (statusCode) {
        return StatusCode.instance.checkStatusCode(statusCode!);
      }));
      return ProgramModelList.fromJson(response.data);
    } catch (e) {
      throw e;
    }
  }

  Future<TransactionModelList> getListTransactions(String programId) async {
    try {
      final response = await _dioClient.dio.get(
          Endpoints.baseUrl + '/api/v2/ti/ti-transactions?programId=$programId',
          options: Options(validateStatus: (statusCode) {
        return StatusCode.instance.checkStatusCode(statusCode!);
      }));
      return TransactionModelList.fromJson(response.data);
    } catch (e) {
      throw e;
    }
  }

  Future<bool> postAddTITransactions(TITransactionParam transaction) async {
    try {
      await _dioClient.dio.post(
          Endpoints.baseUrl + '/api/v2/ti/ti-transactions',
          data: jsonEncode(transaction),
          options: Options(validateStatus: (statusCode) {
        return StatusCode.instance.checkStatusCode(statusCode!);
      }));
      return true;
    } catch (e) {
      throw e;
    }
  }

  Future<bool> postAddTIAddCapital(CapitalParam captital) async {
    try {
      await _dioClient.dio.post(Endpoints.baseUrl + '/api/v2/ti/ti-add-capital',
          data: jsonEncode(captital),
          options: Options(validateStatus: (statusCode) {
        return StatusCode.instance.checkStatusCode(statusCode!);
      }));
      return true;
    } catch (e) {
      throw e;
    }
  }
}
