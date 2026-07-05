package model;


public class Message {
  final String message;
  final String type;

  public Message({
    required this.message,
    required this.type}) {
    this.message = message;
    this.type = type;
  }
}

