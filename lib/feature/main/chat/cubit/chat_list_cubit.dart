import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/chat_model.dart';
import '../model/doctor_model.dart';
import '../service/chat_service.dart';
import 'chat_list_state.dart';

class ChatListCubit extends Cubit<ChatListState> {
  final FirebaseAuth firebaseAuth;

  ChatListCubit(this.firebaseAuth) : super(ChatListInitial()) {
    getAll();
  }
  var doctorList = <DoctorModel>[];
  var allChats = <Chat>[];
  Future<void> getAll() async {
    allChats = await ChatDBService().getChats(userId: firebaseAuth.currentUser?.uid ?? '');
    doctorList = await ChatDBService().getAllDoctors();
    emit(ChatListFetchedAll());
  }

  Future<void> getAllMessages() async {
    allChats = await ChatDBService().getChats(userId: firebaseAuth.currentUser?.uid ?? '');
  }
}
