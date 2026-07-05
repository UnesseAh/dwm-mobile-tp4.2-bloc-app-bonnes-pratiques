abstract class ChatBotEvent {


}

class AskLLMEvent extends ChatBotEvent{
  final String query;

  AskLLMEvent({required this.query});

}

abstract class ChatBotState{
  final List<message> messages;

  ChatBotState({required this.messages});
}


class ChatBotPendingState extends ChatBotState{
  ChatBotPendingState({required super.messages});
}

class ChatBotSuccessState extends ChatBotState{
  ChatBotSuccessState({required super.messages});
}

class ChatBotErrorState extends ChatBotState{
  final String errorMessage;
  ChatBotErrorState({required super.messages, required this.errorMessage});
}


class ChatBotInitialState extends ChatBotState {
  ChatBotInitialState() : super(messages: [
    Message(message: "Hello", type: "user"),
    Message(message: "How can I help you", "assistant")
  ]);
}

class ChatBotBloc extends Bloc<ChatBotEvent, ChatBotState>{
  final ChatBotRepository chatBotRepository = ChatBotRepository();
  late ChatBotEvent lastEvent;
  ChatBotBloc(): super(ChatBotInitialState){
    on((AskLLMEvent event, emit)) async {
      print("AskLLMEvent occured");
      lastEvent = event;
      List<Message> currentMessages = state.messages;
      emit(ChatBotPendingState(messages: state.message));
      currentMessages.add(Message(message: event.query, type: "user"));
      try {
        Message responseMessage = await chatBotRepository.askLargeLanguageModelGPT(event.query);
        currentMessages.add(ResponseMessage);
        emit(ChatBotSuccessState(messages: currentMessages));
      } catch (e) {
        emit(ChatBotErrorState(messages: state.messages, errorMessage: e.toString()));
      }
    };
  }
}