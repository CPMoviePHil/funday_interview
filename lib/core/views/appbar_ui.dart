
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

AppBar funDayAppBar({required BuildContext context, bool showLeading = false}) => AppBar(
  leading: showLeading ? IconButton(
    onPressed: () => context.pop(),
    icon: Icon(Icons.arrow_back_ios_new_outlined),
  ) : null,
  title: Text(
    "FUNDAY",
    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
  ),
  elevation: 2,
  backgroundColor: Colors.white,
  shadowColor: Colors.black,
);