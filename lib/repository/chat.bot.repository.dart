import 'package:chat_bot_app/model/chat.bot.model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ChatBotRepository {
  Future<Message> askLargeLanguageModeGPT(String query) async {
    var url = "https://api.openai.com/v1/chat/completions";
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer"
    };
    var prompt = {
      "model": "gpt-3.5-turbo",
      "messages": [
        {"role": "user", "content": query }
      ],
      "temperature": 0
    };

    try {
      http.Response response = await http
          .post(Uri.parse(url),
          headers: headers, body: json.encode(prompt));
      if(response.statusCode == 200){
        Map<String dynamic> result = jsonDecode(response.body);
        Message message = Message(message: result['choices'][0]['message']['content'], type: "assistant");
        return message;
      } else {
        return throw("Error ${response.statusCode}");
      }
    } catch(err) {
      return throw("Error ${error.toString}");
    }

  }
}