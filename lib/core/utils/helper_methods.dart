import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';

String _getErrorMessageFromResponse(Map<String, dynamic> json) {
  final errorsJson = json['errors'] as Map<String, dynamic>?;

  if (errorsJson == null || errorsJson.isEmpty) {
    if (json['message'] != null) {
      return json['message'] as String;
    }
    return '';
  }

  final errorMessages = errorsJson.entries.map((entry) {
    final messages = entry.value as List<dynamic>;
    return messages.first as String;
  }).toList();

  return errorMessages.join('\n');
}

String mapException(Object error) {
  if (error is DioException) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return "Connection timed out. Please check your internet connection and try again.";
    }

    if (error.type == DioExceptionType.connectionError) {
      return "No internet connection. Please connect and try again.";
    }

    if (error.type == DioExceptionType.cancel) {
      return "Request was cancelled.";
    }

    // Server responded with error status
    if ((error.response != null && error.response?.data['status'] == false) ||
        (error.response?.data['status'] == null)) {
      final errorMessage = _getErrorMessageFromResponse(error.response!.data);
      if (errorMessage.isNotEmpty) {
        return errorMessage;
      }
    }
  }

  return "An unexpected error occurred. Please try again.";
}

Role getRole(String role) {
  switch (role) {
    case 'user':
      return Role.user;
    case 'admin':
      return Role.admin;
    case 'manager':
      return Role.manager;
    default:
      return Role.user;
  }
}

void showSnackBar(String message, BuildContext context) => ScaffoldMessenger.of(
  context,
).showSnackBar(SnackBar(content: Text(message)));
