import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:training_app/core/utils/constants.dart';
import 'package:training_app/features/task/data/datasources/task_datasource.dart';
import 'package:training_app/features/task/data/models/task_model.dart';

class TaskRemoteDatasource implements TaskDatasource {
  TaskRemoteDatasource(this._client);

  final http.Client _client;

  @override
  Future<void> createTask({
    required String title,
    required String tag,
    required DateTime createdAt,
  }) async {
    final String createdAtString = createdAt.toIso8601String();
    final response = await _client.post(
      Uri.parse("$kBaseUrl/tasks"),
      body: jsonEncode({
        "tag": tag,
        "title": title,
        "createdAt": createdAtString,
      }),
    );
  }

  @override
  Future<List<TaskModel>> getAllTasks() async {
    final response = await _client.get(Uri.parse("$kBaseUrl/tasks"));
    final responseBody = response.body;
    final List<Map<String, dynamic>> responseObjs = jsonDecode(responseBody);
    final result = responseObjs.map((obj) => TaskModel.fromMap(obj)).toList();
    return result;
  }
}
