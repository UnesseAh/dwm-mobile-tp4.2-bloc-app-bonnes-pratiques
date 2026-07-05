import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ChatBotPage extends StatelessWidget {
  ChatBotPage({super.key});



  TextEditingController queryController = TextEditingController();
  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: Text(
          "Chat Bot",
          style: TextStyle(color: Theme.of(context).indicatorColor),
        ),
      ),
      body: Column(
        children: [
          BlocBuilder<ChatBotBloc, ChatBotState>(
              builder: (context, state) {
                if(state is ChatBotPendingState){
                  return CirculareProgressIndicator();
                }else if (state is ChatBotErrorState){
                  return Column(
                    [
                      Text("${state.errorMessage}", style: TextStyle(color: Colors.red)),
                      ElevatedButton(onPressed: (){
                        ChatBotEvent evt = context.read<ChatBotBloc>().lastEvent;
                        context.read<ChatBotBloc().add(evt);
                      }, child: Text("Retry"),)
                    ],
                  )
                }
                if(state is ChatBotSuccessState || state is ChatBotInitialState){
                  return           Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: state.messages.length,
                        itemBuilder: (context, index) {
                          bool isUser = state.messages[index].type == 'user';
                          return Column(
                            children: [
                              ListTile(
                                trailing: isUser ? Icon(Icons.person) : null,
                                leading: !isUser ? Icon(Icons.support_agent) : null,
                                title: Row(
                                  children: [
                                    SizedBox(
                                      width: isUser ? 100 : 0,
                                    ),
                                    Expanded(
                                      child: Container(
                                        child: Text(
                                          state.messages[index].message,
                                          style:
                                          Theme.of(context).textTheme.headlineSmall,
                                        ),
                                        color: isUser
                                            ? Color.fromARGB(100, 0, 200, 0)
                                            : Colors.white,
                                        padding: EdgeInsets.all(10),
                                      ),
                                    ),
                                    SizedBox(
                                      width: isUser ? 0 : 100,
                                    )
                                  ],
                                ),
                              ),
                              Divider(
                                height: 1,
                                color: Theme.of(context).primaryColor,
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),

              }
              }
          )
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: queryController,
                    decoration: InputDecoration(
                      //icon: Icon(Icons.lock),
                      suffixIcon: Icon(Icons.visibility),
                      border: OutlineInputBorder(
                          borderSide: BorderSide(
                              width: 1, color: Theme.of(context).primaryColor),
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    String query = queryController.text;
                    context.read<ChatBotBloc>().add(AskLLMEvent(query: query));
                  },
                  icon: Icon(
                    Icons.send,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
