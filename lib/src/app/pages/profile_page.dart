import 'package:flutter/material.dart';

import '../dependencies/widgets/dependencies_scope.dart';

class ProfilePage extends StatefulWidget {
  static route() => PageRouteBuilder(
    transitionDuration: Durations.short3,
    reverseTransitionDuration: Durations.short3,
    pageBuilder: (context, animation, secondaryAnimation) {
      return SlideTransition(
        position: animation.drive(Tween(begin: Offset(1, 0), end: Offset.zero)),
        child: ProfilePage(),
      );
    },
  );
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final dep = DependenciesScope.of(context);
    final authCubit = dep.authCubit;
    final user = authCubit.currentUser();
    final chatCubit = dep.chatCubit;

    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text("${user?.name}"),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  chatCubit.closeCurrentChat();
                  authCubit.logOut();
                },
                child: Text("Logout"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
