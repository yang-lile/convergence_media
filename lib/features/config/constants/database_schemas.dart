import 'package:convergence_media/features/app/entities/app_config_model.dart';
import 'package:convergence_media/features/user/entities/nav_user_model.dart';
import 'package:convergence_media/features/user/entities/news_user_model.dart';
import 'package:convergence_media/features/user/entities/token_model.dart';
import 'package:isar/isar.dart';

const schemas = <CollectionSchema<dynamic>>[
  NavUserModelSchema,
  NewsUserModelSchema,
  TokenModelSchema,
  AppConfigModelSchema,
];
