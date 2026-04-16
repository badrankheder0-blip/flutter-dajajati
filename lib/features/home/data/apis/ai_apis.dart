import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/home/data/models/ai_conversation_model.dart';
import 'package:dajajati/features/home/data/models/ai_message_model.dart';
import 'package:dajajati/features/home/data/models/ai_response_model.dart';
import 'package:dajajati/features/home/data/params/ai_chat_params.dart';
import 'package:dajajati/features/home/data/params/ai_rate_params.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'ai_apis.g.dart';

@RestApi()
abstract class AiApis {
  factory AiApis(Dio dio, {String baseUrl}) = _AiApis;

  @POST(EndPoints.aiChat)
  Future<AiResponseModel?> sendMessageToAi({
    @Body() required AiChatParams params,
  });

  @GET(EndPoints.conversations)
  Future<List<AiConversationModel>?> getAllConversation();

  @DELETE(EndPoints.deleteConversations)
  Future<void> deleteConversation({@Path('id') required String id});

  @GET(EndPoints.conversationMessage)
  Future<List<AiMessageModel>?> getConversationMessage({
    @Path('conversationId') required String id,
  });

  @POST(EndPoints.rateAi)
  Future<void> rateAi({@Body() required AiRateParams params});
}
