import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:tye/bloc/analysis_bloc/analysis_bloc.dart';
import 'package:tye/bloc/customer_list_bloc/customer_list_bloc.dart';
import 'package:tye/bloc/date_wise_bloc/date_wise_bloc.dart';
import 'package:tye/bloc/delete_bloc/delete_bloc.dart';
import 'package:tye/bloc/exp_add_bloc/exp_add_bloc.dart';
import 'package:tye/bloc/expense_bloc/expense_bloc.dart';
import 'package:tye/bloc/flitered_transaction_bloc/flitered_transaction_bloc.dart';
import 'package:tye/bloc/login_bloc/login_bloc.dart';
import 'package:tye/bloc/rdcl_duelist_bloc/rdcl_duelist_bloc.dart';
import 'package:tye/bloc/signup_bloc/signup_bloc.dart';
import 'package:tye/bloc/single_expense_bloc/single_expense_bloc.dart';
import 'package:tye/bloc/update_bloc/update_bloc.dart';
import 'package:tye/hive/planner_type_adapter.dart';
import 'package:tye/presentation/home/home_page.dart';
import 'package:tye/presentation/login/login_page.dart';
import 'package:tye/presentation/planner/planner_page.dart';
import 'package:tye/presentation/splash/splash_screen.dart';
import 'package:tye/repository/analysis_repository/analysis_repository.dart';
import 'package:tye/repository/customer_list_repo/customer_list_repo.dart';
import 'package:tye/repository/date_wise_transaction/date_wise_transaction_repository.dart';
import 'package:tye/repository/delete_repository/delete_repository.dart';
import 'package:tye/repository/expense_add_repo/expense_add_repo.dart';
import 'package:tye/repository/expense_repo/expense_repo.dart';
import 'package:tye/repository/fliter_transaction_repository/filter_transaction_repository.dart';
import 'package:tye/repository/login_validator_repository/login_validator_repository.dart';
import 'package:tye/repository/rdcl_due_list_repo/rdcl_due_list_repo.dart';
import 'package:tye/repository/signup_repository/signup_repository.dart';
import 'package:tye/repository/single_expense_repo/single_expense_repository.dart';
import 'package:tye/repository/update_repository/update_repository.dart';
import 'package:tye/utils.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(PlannerTypeAdapterAdapter());
  await Hive.openBox<PlannerTypeAdapter>("expensePlannerBox");
  runApp(
    MultiRepositoryProvider(
      providers: [RepositoryProvider(create: (_) => ExpenseRepository()),
       RepositoryProvider(create: (_)=> AddExpenseRepository()),
        RepositoryProvider(create: (_)=> SingleExpenseRepository()),
        RepositoryProvider(create: (_)=> DeleteRepository()),
        RepositoryProvider(create: (_)=>UpdateRepository()),
        RepositoryProvider(create: (_)=> LoginValidatorRepository()),
        RepositoryProvider(create: (_)=>SignUpRepository()),
        RepositoryProvider(create: (_)=> DateWiseTransactionRepository()),
        RepositoryProvider(create: (_)=>CustomerListRepo()),
        RepositoryProvider(create: (_)=> RdclDueListRepo()),
        RepositoryProvider(create: (_)=> FilterTransactionRepository()),
        RepositoryProvider(create: (_)=>AnalysisRepository())
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ExpenseBloc(context.read<ExpenseRepository>()),
          ),
          BlocProvider(create: (context)=> ExpenseAddBloc(context.read<AddExpenseRepository>())),
          BlocProvider(create: (context)=> SingleExpenseBloc(context.read<SingleExpenseRepository>())),
          BlocProvider(create: (context)=> DeleteBloc(context.read<DeleteRepository>())),
          BlocProvider(create: (context)=> UpdateBloc(context.read<UpdateRepository>())),
          BlocProvider(create: (context)=> LoginBloc(context.read<LoginValidatorRepository>())),
          BlocProvider(create: (context)=> SignUpBloc(context.read<SignUpRepository>())),
          BlocProvider(create: (context)=> DateWiseBloc(context.read<DateWiseTransactionRepository>())),
          BlocProvider(create: (context)=>CustomerListBloc(context.read<CustomerListRepo>())),
          BlocProvider(create: (context)=> RdclDuelistBloc(context.read<RdclDueListRepo>())),
          BlocProvider(create: (context)=> FilterTransactionBloc(context.read<FilterTransactionRepository>())),
          BlocProvider(create: (context)=> AnalysisBloc(context.read<AnalysisRepository>()))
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

      home:const SplashScreen()
     // home:const PlannerPage()

    );
  }
}
