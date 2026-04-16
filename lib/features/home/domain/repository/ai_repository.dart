import 'package:dajajati/app/core/function/function.dart';
import 'package:dajajati/features/home/data/apis/ai_apis.dart';
import 'package:dajajati/features/home/data/mapper/home_mapper.dart';
import 'package:dajajati/features/home/data/params/ai_chat_params.dart';
import 'package:dajajati/features/home/data/params/ai_rate_params.dart';
import 'package:dajajati/features/home/domain/entities/ai_conversation_entity.dart';
import 'package:dajajati/features/home/domain/entities/ai_message_entity.dart';
import 'package:dajajati/features/home/domain/entities/ai_response_entity.dart';
import 'package:get/get.dart';

abstract class AiRepository {
  Future<AiResponseEntity> sendMessageToAi({required AiChatParams params});

  Future<List<AiConversationEntity>> getAllConversation();

  Future<void> deleteConversation({required String id});

  Future<List<AiMessageEntity>> getConversationMessage({required String id});

  Future<void> rateAi({required AiRateParams params});
}

class AiRepositoryImpl extends AiRepository {
  final _aiApis = Get.find<AiApis>();

  @override
  Future<void> deleteConversation({required String id}) async {
    return await handleRepoData(() async {
      await _aiApis.deleteConversation(id: id);
    });
  }

  @override
  Future<List<AiConversationEntity>> getAllConversation() async {
    return await handleRepoData(() async {
      final response = await _aiApis.getAllConversation();
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<List<AiMessageEntity>> getConversationMessage({
    required String id,
  }) async {
    return await handleRepoData(() async {
      final response = await _aiApis.getConversationMessage(id: id);
      return response?.map((e) => e.toDomain()).toList() ?? [];
    });
  }

  @override
  Future<AiResponseEntity> sendMessageToAi({
    required AiChatParams params,
  }) async {
    return await handleRepoData(() async {
      final response = await _aiApis.sendMessageToAi(params: params);
      return response.toDomain();
    });
  }

  @override
  Future<void> rateAi({required AiRateParams params}) async {
    return await handleRepoData(() async {
      await _aiApis.rateAi(params: params);
    });
  }
}
