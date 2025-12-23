import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/bloc/delete_bloc/delete_bloc.dart';
import 'package:tye/bloc/exp_add_bloc/exp_add_bloc.dart';
import 'package:tye/bloc/expense_bloc/expense_bloc.dart';
import 'package:tye/bloc/single_expense_bloc/single_expense_bloc.dart';
import 'package:tye/bloc/update_bloc/update_bloc.dart';
import 'package:tye/presentation/home/home_page.dart';
import 'package:tye/presentation/login/login_page.dart';
import 'package:tye/presentation/signup/signup_page.dart';
import 'package:tye/repository/delete_repository/delete_repository.dart';
import 'package:tye/repository/expense_add_repo/expense_add_repo.dart';
import 'package:tye/repository/expense_repo/expense_repo.dart';
import 'package:tye/repository/single_expense_repo/single_expense_repository.dart';
import 'package:tye/repository/update_repository/update_repository.dart';

void main() {
  runApp(
    MultiRepositoryProvider(
      providers: [RepositoryProvider(create: (_) => ExpenseRepository()),
      RepositoryProvider(create: (_)=> AddExpenseRepository()),
        RepositoryProvider(create: (_)=> SingleExpenseRepository()),
        RepositoryProvider(create: (_)=> DeleteRepository()),
        RepositoryProvider(create: (_)=>UpdateRepository())
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ExpenseBloc(context.read<ExpenseRepository>()),
          ),
          BlocProvider(create: (context)=> ExpenseAddBloc(context.read<AddExpenseRepository>())),
          BlocProvider(create: (context)=> SingleExpenseBloc(context.read<SingleExpenseRepository>())),
          BlocProvider(create: (context)=> DeleteBloc(context.read<DeleteRepository>())),
          BlocProvider(create: (context)=> UpdateBloc(context.read<UpdateRepository>()))

        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  //Track Your Expense
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tye',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
      //home: const HomePage(),
    );
  }
}
