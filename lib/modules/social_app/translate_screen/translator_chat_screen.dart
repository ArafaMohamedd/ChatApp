import 'package:chatnew/core/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';

class TranslatorChatScreen extends StatefulWidget {
  @override
  _TranslatorChatScreenState createState() => _TranslatorChatScreenState();
}

class _TranslatorChatScreenState extends State<TranslatorChatScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> messages = [];

  // قائمة اللغات المدعومة
  final List<Map<String, String>> languages = [
    {'name': 'Arabic', 'code': 'ar'},
    {'name': 'English', 'code': 'en'},
    {'name': 'French', 'code': 'fr'},
    {'name': 'Spanish', 'code': 'es'},
    {'name': 'German', 'code': 'de'},
    {'name': 'Italian', 'code': 'it'},
    {'name': 'Turkish', 'code': 'tr'},
    {'name': 'Russian', 'code': 'ru'},
    {'name': 'Chinese', 'code': 'zh-CN'},
    {'name': 'Japanese', 'code': 'ja'},
    // أضف المزيد حسب الحاجة
  ];

  String fromLang = 'ar';
  String toLang = 'en';

  Future<String> translateText(String text, String from, String to) async {
    final response = await http.post(
      Uri.parse('https://translate.googleapis.com/translate_a/single?client=gtx&sl=$from&tl=$to&dt=t&q=${Uri.encodeComponent(text)}'),
    );
    if (response.statusCode == 200) {
      final result = json.decode(response.body);
      return result[0][0][0];
    } else {
      throw Exception('Failed to translate');
    }
  }

  void sendMessage() async {
    String text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      messages.add({
        'from': 'user',
        'text': text,
        'time': DateFormat('h:mm a').format(DateTime.now()),
      });
    });
    _controller.clear();

    String translated = await translateText(text, fromLang, toLang);

    setState(() {
      messages.add({
        'from': 'bot',
        'text': translated,
        'time': DateFormat('h:mm a').format(DateTime.now()),
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // تأكد أن fromLang و toLang دائماً قيمتهم من قائمة اللغات
    if (!languages.any((lang) => lang['code'] == fromLang)) {
      fromLang = languages.first['code']!;
    }
    if (!languages.any((lang) => lang['code'] == toLang)) {
      toLang = languages.length > 1 ? languages[1]['code']! : languages.first['code']!;
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: Theme.of(context).iconTheme.color),
        title: Text(
          'Translator',
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyLarge?.color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: fromLang,
                    decoration: InputDecoration(
                      labelText: 'From',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                    ),
                    items: languages.map((lang) => DropdownMenuItem(
                      value: lang['code'],
                      child: Text(lang['name']!),
                    )).toList(),
                    onChanged: (val) {
                      setState(() {
                        fromLang = val!;
                      });
                    },
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: toLang,
                    decoration: InputDecoration(
                      labelText: 'To',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                    ),
                    items: languages.map((lang) => DropdownMenuItem(
                      value: lang['code'],
                      child: Text(lang['name']!),
                    )).toList(),
                    onChanged: (val) {
                      setState(() {
                        toLang = val!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                final isUser = msg['from'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 4),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isUser ? KMainColor : Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                      children: [
                        Text(
                          (msg['text'] ?? '').toString(),
                          style: TextStyle(
                            color: isUser ? Colors.white : Theme.of(context).textTheme.bodyLarge?.color,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          (msg['time'] ?? '').toString(),
                          style: TextStyle(
                            color: isUser ? Theme.of(context).scaffoldBackgroundColor.withOpacity(0.7) : Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.45),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: 'message',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                      ),
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: KMainColor,
                  child: IconButton(
                    icon: Icon(Icons.send, color: Colors.white),
                    onPressed: sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 