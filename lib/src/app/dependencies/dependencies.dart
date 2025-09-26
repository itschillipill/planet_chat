import 'package:planet_chat/src/auth/cubit/auth_cubit.dart';
import 'package:planet_chat/src/chat/cubit/chat_cubit.dart';
import 'package:planet_chat/src/utils/storage/storage.dart';

abstract interface class Dependencies {
  Storage get storage;
  AuthCubit get authCubit;
  ChatCubit get chatCubit;
}
