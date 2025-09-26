import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planet_chat/src/app/widgets/menu_button.dart';

import '../../chat/cubit/chat_cubit.dart';
import '../widgets/user_tile.dart';

class Chatlist extends StatefulWidget {
  final BoxConstraints constraints;
  const Chatlist({super.key, required this.constraints});

  @override
  State<Chatlist> createState() => _ChatlistState();
}

class _ChatlistState extends State<Chatlist> {
  late final SearchController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = SearchController();
    _searchController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final constraints = widget.constraints;

    return WillPopScope(
      onWillPop: () async {
        _searchController.clear();
        FocusScope.of(context).unfocus();
        setState(() {});
        return false;
      },
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Messenger",
                        style: TextStyle(
                          fontSize: constraints.maxHeight * 0.04,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const MenuButton(),
                    ],
                  ),
        
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: SearchBar(
                      controller: _searchController,
                      leading: const Icon(Icons.search),
                      hintText: "Search users...",
                    ),
                  ),
        
                  Expanded(
                    child: BlocBuilder<ChatCubit, ChatState>(
                      buildWhen:
                          (prev, curr) =>
                              curr is ChatRoomReady || curr is NoSelectedChatRoom,
                      builder: (context, state) {
                        final users = context.select((ChatCubit c) => c.users);
                        final query = _searchController.text.toLowerCase();
                        final filteredUsers =
                            users.where((u) {
                              return u.name?.toLowerCase().startsWith(query) ??
                                  false;
                            }).toList();
        
                        return ListView.builder(
                          itemCount: filteredUsers.length,
                          itemBuilder: (context, index) {
                            final user = filteredUsers[index];
                            final isSelected =
                                state is ChatRoomReady &&
                                user.id == state.chatRoom.otherUser.id;
        
                            return UserTile(
                              user: user,
                              isSelected: isSelected,
                              avatarRadius: constraints.maxHeight * 0.04,
                              onTap:
                                  () => context.read<ChatCubit>().openChat(user),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
