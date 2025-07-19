import 'package:chatnew/core/utils/components.dart';
import 'package:chatnew/core/utils/constants.dart';
import 'package:chatnew/layout/cubit/cubit.dart';
import 'package:chatnew/layout/cubit/states.dart';
import 'package:chatnew/modules/social_app/dashchat/myfriend.dart';
import 'package:chatnew/modules/social_app/social_login/toast.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chatnew/modules/social_app/translate_screen/translator_chat_screen.dart';
import 'package:chatnew/modules/social_app/chat_details/chat_details_screen.dart';
import 'package:showcaseview/showcaseview.dart';

import '../core/utils/constants.dart';

class SocialLayout extends StatefulWidget {
  const SocialLayout({Key? key}) : super(key: key);

  @override
  State<SocialLayout> createState() => _SocialLayoutState();
}

class _SocialLayoutState extends State<SocialLayout> {
  int selectedFilter = 0;
  bool showSearchBar = false;
  TextEditingController searchController = TextEditingController();
  List<dynamic> searchResults = [];

  // مفاتيح العناصر التي سيتم الإشارة إليها
  final GlobalKey _myFriendKey = GlobalKey();
  final GlobalKey _translateKey = GlobalKey();
  bool _showcaseStarted = false;

  @override
  void initState() {
    super.initState();
    searchController.addListener(_onSearchChanged);
    // تأجيل تشغيل التوتوريال حتى يتم بناء الصفحة بالكامل مع تأخير واضح
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 1), () {
        if (!_showcaseStarted) {
          setState(() {
            _showcaseStarted = true;
          });
          ShowCaseWidget.of(context)?.startShowCase([
            _myFriendKey,
            _translateKey,
          ]);
        }
      });
    });
  }

  @override
  void dispose() {
    searchController.removeListener(_onSearchChanged);
    searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final cubit = SocialCubit.get(context);
    String query = searchController.text.trim().toLowerCase();
    if (query.isNotEmpty) {
      setState(() {
        searchResults = cubit.users.where((user) =>
          (user.name ?? '').toLowerCase().contains(query)
        ).toList();
      });
    } else {
      setState(() {
        searchResults = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ShowCaseWidget(
      builder: Builder(
        builder: (context) {
          return BlocConsumer<SocialCubit, SocialStates>(
            listener: (context, state) {},
            builder: (context, state) {
              var cubit = SocialCubit.get(context);
              Color getIconColor(int index) {
                return cubit.currentIndex == index ? Colors.white : KMainColor;
              }
              return Scaffold(
                appBar: AppBar(
                  leading: IconButton(
                    icon: Image.asset(
                      'assets/images/icon indicator.png',
                      height: 25,
                    ),
                    onPressed: () {},
                  ),
                  titleSpacing: 70,
                  title: Text(
                    cubit.titles[cubit.currentIndex],
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: true,
                  actions: [
                    IconButton(
                      icon: Icon(Icons.help_outline),
                      onPressed: () {
                        ShowCaseWidget.of(context)?.startShowCase([
                          _myFriendKey,
                          _translateKey,
                        ]);
                      },
                    ),
                    if (cubit.currentIndex == 0)
                      IconButton(
                        icon: Icon(Icons.notifications_active_outlined),
                        color: KMainColor,
                        onPressed: () {},
                      ),
                    if (cubit.currentIndex == 0)
                      IconButton(
                        icon: Icon(Icons.search),
                        color: KMainColor,
                        onPressed: () {
                          setState(() {
                            showSearchBar = !showSearchBar;
                            if (!showSearchBar) searchController.clear();
                          });
                        },
                      ),
                  ],
                ),
                body: Column(
                  children: [
                    if (cubit.currentIndex == 0 && showSearchBar)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: TextField(
                                controller: searchController,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  prefixIcon: Icon(Icons.search, color: Colors.black54),
                                  hintText: 'Search',
                                ),
                              ),
                            ),
                            if (searchController.text.isNotEmpty && searchResults.isNotEmpty)
                              Container(
                                constraints: BoxConstraints(maxHeight: 200),
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: searchResults.length,
                                  itemBuilder: (context, index) {
                                    final user = searchResults[index];
                                    return ListTile(
                                      leading: (user.image != null && user.image.isNotEmpty)
                                          ? CircleAvatar(backgroundImage: NetworkImage(user.image))
                                          : CircleAvatar(child: Icon(Icons.person)),
                                      title: Text(user.name ?? ''),
                                      subtitle: user.email != null ? Text(user.email) : null,
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ChatDetailsScreen(userModel: user),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            if (searchController.text.isNotEmpty && searchResults.isEmpty)
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text('لا يوجد نتائج'),
                              ),
                          ],
                        ),
                      ),
                    if (cubit.currentIndex == 0)
                      Column(
                        children: [
                          Divider(height: 1),
                          // تغليف Myfriend بـ Showcase
                          Showcase(
                            key: _myFriendKey,
                            title: 'MyFriend (AI)',
                            description: 'ده AI ممكن تسأله أي سؤال أو تتكلم معاه',
                            disposeOnTap: true,
                            onTargetClick: () {},
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => MyFriend()),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/images/ai icon.png',
                                      width: 40,
                                      height: 40,
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      'Myfriend',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Divider(height: 1),
                        ],
                      ),
                    if (cubit.currentIndex == 0)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(3, (index) {
                            final filters = ['All', 'Unread', 'Group'];
                            final isSelected = selectedFilter == index;
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2.0),
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedFilter = index;
                                  });
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: isSelected ? Color(0xFF3B1E77) : Colors.grey[300],
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text(
                                    filters[index],
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    // باقي الصفحة الرئيسية
                    // تغليف زر الترجمة بـ Showcase
                    Expanded(
                      child: Stack(
                        children: [
                          cubit.screens[cubit.currentIndex],
                          if (cubit.currentIndex == 0)
                            Positioned(
                              bottom: 16,
                              right: 16,
                              child: Showcase(
                                key: _translateKey,
                                title: 'الترجمة',
                                description: 'ده زر الترجمة، يمكنك ترجمة أي محادثة أو رسالة',
                                disposeOnTap: true,
                                onTargetClick: () {},
                                child: FloatingActionButton(
                                  backgroundColor: Colors.transparent,
                                  elevation: 0,
                                  shape: CircleBorder(),
                                  child: ClipOval(
                                    child: Image.asset(
                                      'assets/images/languages.jpg',
                                      height: 60,
                                      width: 60,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => TranslatorChatScreen()),
                                    );
                                  },
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                floatingActionButton: cubit.currentIndex == 0 ? null : null,
                floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
                bottomNavigationBar: BottomNavigationBar(
                  currentIndex: cubit.currentIndex,
                  onTap: (index) {
                    cubit.changeBottomNav(index);
                  },
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: null,
                  unselectedItemColor: null,
                  backgroundColor: Colors.grey,
                  elevation: 20.0,
                  showSelectedLabels: false,
                  showUnselectedLabels: false,
                  items: [
                    BottomNavigationBarItem(
                      icon: Opacity(
                        opacity: cubit.currentIndex == 0 ? 0.5 : 1.0,
                        child: Image.asset(
                          'assets/images/icon chat.png',
                          width: 50,
                          height: 50,
                        ),
                      ),
                      label: '',
                    ),
                    BottomNavigationBarItem(
                      icon: Opacity(
                        opacity: cubit.currentIndex == 1 ? 0.5 : 1.0,
                        child: Image.asset(
                          'assets/images/icon status.png',
                          width: 50,
                          height: 50,
                        ),
                      ),
                      label: '',
                    ),
                    BottomNavigationBarItem(
                      icon: Opacity(
                        opacity: cubit.currentIndex == 2 ? 0.5 : 1.0,
                        child: Image.asset(
                          'assets/images/icon setting.png',
                          width: 50,
                          height: 50,
                        ),
                      ),
                      label: '',
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}



