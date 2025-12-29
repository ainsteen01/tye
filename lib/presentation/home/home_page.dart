import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/bloc/expense_bloc/expense_bloc.dart';
import 'package:tye/model/expense_response/expense_model_success.dart';
import 'package:tye/presentation/expense_creation/add_expense.dart';

class HomePage extends StatefulWidget {
  final String mobNum;
  const HomePage({super.key, required this.mobNum});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    context.read<ExpenseBloc>().add(ExpenseFetchEvent(widget.mobNum));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading:SizedBox(),
        title: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(textAlign: TextAlign.center,
              "EXPENSES",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
          ),
        ),
        backgroundColor: Colors.black12,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          BlocBuilder<ExpenseBloc, ExpenseState>(
            builder: (BuildContext context, ExpenseState state) {
              List<ExpenseSuccessModel>? data;
              if (state is ExpenseLoaderState) {
                return const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );

              }
              if (state is ExpenseSuccessState) {
                data = state.expenseSuccess.expenseSuccessModel;
              }

              if(data?.isEmpty==true){
                return const Expanded(
                  child: Center(child: Text("No expenses found")),
                );
              }
              return Expanded(
                child: ListView.builder(

                  itemCount: data?.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 3,
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AddExpense(
                                type: "UPDATE",
                                userid: data![index].id.toString(), mobNUm: widget.mobNum,
                              ),
                            ),
                          ).then((_) {
                            context.read<ExpenseBloc>().add(
                              ExpenseFetchEvent(widget.mobNum),
                            );
                          });
                        },
                        child: Container(
                          width: double.infinity,
                        //  height: 50,
                          decoration: BoxDecoration(

                            borderRadius: BorderRadius.circular(5),
                            color: Colors.white,
                            border: BoxBorder.all(color: Colors.grey.shade200, )
                            // boxShadow: [
                            //   BoxShadow(
                            //     color: Colors.black12,
                            //     spreadRadius: 1,
                            //     blurRadius: 2,
                            //   ),
                            // ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.bookmark_add_sharp,
                                  color: Colors.grey,
                                ),
                                SizedBox(width: 10),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      data?[index].description.toString() ?? "",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(data?[index].date.toString() ?? "", style: TextStyle(fontSize: 11),),
                                  ],
                                ),
                                Spacer(flex: 1),
                                Text(
                                  "₹ ${data?[index].amount.toString() ?? ""}",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
         // showProgressDialog(context);
          Navigator.push(context, MaterialPageRoute(builder: (context)=> AddExpense(type: '', userid: '', mobNUm: widget.mobNum,))).then((_){
            context.read<ExpenseBloc>().add(ExpenseFetchEvent(widget.mobNum));
          });
        },
        backgroundColor: Colors.green.shade50,
        child: Icon(Icons.add),
      ),
    );
  }
}
