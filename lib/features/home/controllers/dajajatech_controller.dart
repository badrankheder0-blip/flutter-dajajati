import 'package:dajajati/app/core/http/api_error.dart';
import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/home/data/enum/ai_role.dart';
import 'package:dajajati/features/home/data/params/ai_chat_params.dart';
import 'package:dajajati/features/home/domain/entities/ai_conversation_entity.dart';
import 'package:dajajati/features/home/domain/entities/ai_message_entity.dart';
import 'package:dajajati/features/home/domain/repository/ai_repository.dart';
import 'package:dajajati/features/profile/controllers/profile_controller.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DajajatechController extends GetxController with ApiHelperMixin {
  final profileController = Get.find<ProfileController>();
  late TextEditingController chatController;
  final _aiRepo = Get.find<AiRepository>();

  final RxBool _loadingSendMessage = false.obs;
  final Rxn<String> _sendMessageError = Rxn<String>();
  final RxBool _loadingGetConversation = false.obs;
  final RxList<AiConversationEntity> _conversation =
      <AiConversationEntity>[].obs;
  final Rxn<ApiErrorType> _conversationError = Rxn<ApiErrorType>();
  final RxBool _loadingConversationMessage = false.obs;
  final RxList<AiMessageEntity> _messages = <AiMessageEntity>[].obs;
  final Rxn<ApiErrorType> _messagesError = Rxn<ApiErrorType>();
  final Rxn<String> _id = Rxn<String>();

  List<AiConversationEntity> get conversation => _conversation;

  bool get loadingGetConversation => _loadingGetConversation.value;

  ApiErrorType? get conversationError => _conversationError.value;

  String? get sendMessageError => _sendMessageError.value;

  bool get loadingSendMessage => _loadingSendMessage.value;

  bool get loadingConversationMessage => _loadingConversationMessage.value;

  List<AiMessageEntity> get messages => _messages;

  ApiErrorType? get messagesError => _messagesError.value;

  String? get id => _id.value;

  set loadingSendMessage(bool value) => _loadingSendMessage.value = value;

  set sendMessageError(String? value) => _sendMessageError.value = value;

  set conversation(List<AiConversationEntity> value) =>
      _conversation.value = value;

  set conversationError(ApiErrorType? value) =>
      _conversationError.value = value;

  set loadingGetConversation(bool value) =>
      _loadingGetConversation.value = value;

  set loadingConversationMessage(bool value) =>
      _loadingConversationMessage.value = value;

  set messages(List<AiMessageEntity> value) => _messages.value = value;

  set messagesError(ApiErrorType? value) => _messagesError.value = value;

  set id(String? value) => _id.value = value;

  Future<void> sendMessage() async {
    if (loadingSendMessage) return;
    if (chatController.text.isEmpty) return;
    await executeApi(
      action: () async {
        messages.add(
          AiMessageEntity(
            id: '',
            role: AiRole.user,
            text: chatController.text,
            createdAt: DateTime.now().toIso8601String(),
          ),
        );
        loadingSendMessage = true;
        final params = AiChatParams(
          message: chatController.text,
          conversationId: id,
        );
        final data = await _aiRepo.sendMessageToAi(params: params);
        if (id == null) {
          getAllConversation();
        }
        id = data.conversationId;
        messages.add(
          AiMessageEntity(
            id: '',
            role: AiRole.assistant,
            text: data.botMessage,
            createdAt: DateTime.now().toIso8601String(),
          ),
        );
        chatController.clear();
      },
      errorHandler: (error) => sendMessageError = error.message,
      after: () => loadingSendMessage = false,
    );
  }

  Future<void> getAllConversation() async {
    await executeApi(
      action: () async {
        loadingGetConversation = true;
        conversation = await _aiRepo.getAllConversation();
      },
      errorHandler: (error) => conversationError = error.type,
      after: () => loadingGetConversation = false,
    );
  }

  Future<void> getConversationMessage() async {
    await executeApi(
      action: () async {
        loadingConversationMessage = true;
        messages.clear();
        messages = await _aiRepo.getConversationMessage(id: id!);
      },
      errorHandler: (error) => messagesError = error.type,
      after: () => loadingConversationMessage = false,
    );
  }

  Future<void> deleteConversation(String conversationId) async {
    if (conversationId == id) {
      messages.clear();
      id = null;
    }
    await executeApi(
      action: () async {
        await _aiRepo.deleteConversation(id: conversationId);
        getAllConversation();
      },
      errorHandler: (error) => showErrorSnackBar(error.message ?? ''),
    );
  }

  void onTapConversaion(String conversationID) {
    Get.back();
    id = conversationID;
    getConversationMessage();
  }

  void startNewConversation() {
    Get.back();
    messages.clear();
    id = null;
  }

  @override
  void onInit() {
    chatController = TextEditingController();
    getAllConversation();
    super.onInit();
  }

  @override
  void onClose() {
    chatController.dispose();
    _loadingSendMessage.close();
    _sendMessageError.close();
    _loadingGetConversation.close();
    _conversation.close();
    _conversationError.close();
    _loadingConversationMessage.close();
    _messages.close();
    _messagesError.close();
    _id.close();
    super.onClose();
  }
}
