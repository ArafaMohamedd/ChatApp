import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;


const apiKey = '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';
const baseUrl = 'https://openrouter.ai/api/v1/chat/completions';
//const model = 'mistralai/mistral-7b-instruct';
const model = 'nousresearch/nous-hermes-2-mixtral-8x7b-dpo';

Future<String> askChatbot(List<Map<String, String>> messages) async {
  try {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
        'HTTP-Referer': 'https://arafa.com', // Optional
        'X-Title': 'Test ChatBot' // Optional
      },
      body: jsonEncode({
        'model': model,
        'messages': messages
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    } else {
      return '❌ Error: ${response.statusCode} - ${response.body}';
    }
  } catch (e) {
    return '❌ Error: $e';
  }
}

void main() async {
  print('🤖 ChatBot (OpenRouter): type "exit" to quit');
  while (true) {
    stdout.write('👤 You: ');
    final userInput = stdin.readLineSync();
    if (userInput == null || userInput.toLowerCase() == 'exit') break;
    final reply = await askChatbot([{'role': 'user', 'content': userInput}]);
    print('🤖 Bot: $reply');
  }
}