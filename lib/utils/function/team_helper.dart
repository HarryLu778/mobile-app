import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:winclub/constants/datasetting.dart';
import 'package:winclub/constants/strings.dart';
import 'package:winclub/data/network/constants/endpoints.dart';
import 'package:winclub/di/service_locator.dart';
import 'package:winclub/screen/login/store/login_store.dart';

class TeamsHelper {
  final String clientId = Strings.clientId;
  final String tenantId = Strings.tenantId;
  final String teamId = Strings.teamId;
  final String channelId = Strings.channelId;
  final UserStore _userStore = getIt<UserStore>();

  Future<String> refreshAccessToken(String refreshToken) async {
    print('refreshToken: $refreshToken');
    try {
      final uri = Uri.parse(
          'https://login.microsoftonline.com/$tenantId/oauth2/v2.0/token');
      final body = {
        'client_id': clientId,
        'scope': 'openid profile offline_access',
        'grant_type': 'refresh_token',
        'refresh_token': refreshToken,
      };

      final response = await http.post(uri, body: body);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _userStore.saveToken(data['refresh_token'] ?? '', false);
        DataSetting.accessToken = data['access_token'] ?? '';
        String officeLocation = await getEmailFromRefreshToken(data['access_token']);
        return officeLocation;
      } else {
        if (response.statusCode == 401) {
          DataSetting.accessToken = '';
          DataSetting.officeLocation = '';
          _userStore.logout();
        }
      }
    } catch (e) {
      print('Error: $e');
    }
    return '';
  }

  Future<bool> fetchAccessToken(String code) async {
    final tokenUrl =
        'https://login.microsoftonline.com/${Strings.tenantId}/oauth2/v2.0/token';

    final response = await http.post(
      Uri.parse(tokenUrl),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {
        'client_id': Strings.clientId,
        'grant_type': 'authorization_code',
        'code': code,
        'redirect_uri': Strings.redirectUri,
        'scope': 'openid profile offline_access',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      _userStore.saveToken(data['refresh_token'] ?? '', true);
      DataSetting.accessToken = data['access_token'] ?? '';
      getEmailFromRefreshToken(data['access_token']);
      return true;
    } else {
      return false;
    }
  }

  Future<TeamsMessageResponse> postMessageToTeams(
      String teamId, String channelId, Map<String, dynamic> message) async {
    final result = TeamsMessageResponse();

    if (DataSetting.accessToken != '') {
      try {
        final uri = Uri.parse(
            'https://graph.microsoft.com/v1.0/teams/$teamId/channels/$channelId/messages');
        final headers = {
          'Authorization': 'Bearer ${DataSetting.accessToken}',
          'Content-Type': 'application/json',
        };
        final body = jsonEncode(message);

        final response = await http.post(uri, headers: headers, body: body);
        if (response.statusCode == 201) {
          final data = jsonDecode(response.body);
          result.isSuccess = true;
          result.messageId = data['id'];
        }
      } catch (e) {
        print('Error: $e');
      }
    }

    return result;
  }

  Future<TeamsMessageResponse> postMessageReplyToTeams(
      String teamId,
      String channelId,
      String parentMessageId,
      Map<String, dynamic> message) async {
    if (parentMessageId.isEmpty) {
      return postMessageToTeams(teamId, channelId, message);
    }

    final result = TeamsMessageResponse();
    if (DataSetting.accessToken != '') {
      try {
        final uri = Uri.parse(
            'https://graph.microsoft.com/v1.0/teams/$teamId/channels/$channelId/messages/$parentMessageId/replies');
        final headers = {
          'Authorization': 'Bearer ${DataSetting.accessToken}',
          'Content-Type': 'application/json',
        };
        final body = jsonEncode(message);

        final response = await http.post(uri, headers: headers, body: body);
        if (response.statusCode == 201) {
          final data = jsonDecode(response.body);
          result.isSuccess = true;
          result.messageId = data['id'];
        }
      } catch (e) {
        print('Error: $e');
      }
    }

    return result;
  }

  Future<String> getEmailFromRefreshToken(String accessToken) async {
    final graphUrl = 'https://graph.microsoft.com/v1.0/me';
    final graphResponse = await http.get(
      Uri.parse(graphUrl),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    if (graphResponse.statusCode == 200) {
      final userJson = jsonDecode(graphResponse.body);
      print('userJson $userJson');
      return userJson['officeLocation'];
    } else {
      print('Failed to get user data: ${graphResponse.body}');
      return "";
    }
  }

  Future<int> sendRetireAccount(
      String username, String model, String platform, String mod) async {
    final apiDomain = '${Endpoints.baseUrl}/chat/send-message';
    final headers = {
      'Authorization': 'Bearer ${DataSetting.accessToken}',
      'Content-Type': 'application/json',
    };
    final Response = await http.post(
      Uri.parse(apiDomain),
      headers: headers,
      body: jsonEncode({'model': model, 'platform': platform, 'mod': mod}),
    );

    if (Response.statusCode == 200) {
      final userJson = jsonDecode(Response.body);
      print('data: ${userJson}');
    } else {
      print('ERR: ${Response.body}');
    }
    return Response.statusCode;
  }
}

class TeamsMessageResponse {
  String messageId;
  bool isSuccess;

  TeamsMessageResponse({
    this.messageId = '',
    this.isSuccess = false,
  });
}
