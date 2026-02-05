import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/bloc/delete_bloc/delete_bloc.dart';
import 'package:tye/bloc/exp_add_bloc/exp_add_bloc.dart';
import 'package:tye/bloc/single_expense_bloc/single_expense_bloc.dart';
import 'package:tye/bloc/update_bloc/update_bloc.dart';
import 'package:tye/model/single_expense_model/singel%20_expense_success.dart';

import '../../utils.dart';

class AddExpense extends StatefulWidget {
  final String type;
  final String userid;
  final String mobNUm;
  const AddExpense({super.key, required this.type, required this.userid, required this.mobNUm});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
bool? isLoading;
  String? selectedDate;
  TextEditingController typeController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate =
        '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      });
    }
  }

@override
  void initState() {
    super.initState();
    if(widget.type == "UPDATE"){
      context.read<SingleExpenseBloc>().add(SingleExpenseFetchEvent(widget.mobNUm,widget.userid));
    }else{
      setState(() {
        selectedDate = "";
        typeController.text = "";
        descController.text = "";
        amountController.text = "";
      });

    }
  }

@override
  void dispose() {
    super.dispose();
    amountController.dispose();
    typeController.dispose();
    descController.dispose();
  }
  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(

        automaticallyImplyLeading: false,
        title: Center(child:
        Text(
        widget.type == "UPDATE"?"EDIT EXPENSE":
          "ADD EXPENSE",
          style: TextStyle(color: Colors.black,
              fontWeight: FontWeight.w700, fontSize: 20),)),
        backgroundColor: Colors.green.shade100,
      ),
      body:

      MultiBlocListener(
        listeners: [

          BlocListener<SingleExpenseBloc , SingleExpenseState>(listener: (BuildContext context, SingleExpenseState state) {
            if(state is SingleExpenseLoaderState){
              isLoading = true;
              showProgressDialog(context);
            }else{
              if(isLoading == true){
                Navigator.pop(context);
                isLoading = false;
              }

            }
          },),

          BlocListener<ExpenseAddBloc, ExpAddState>(
            listener: (BuildContext context, ExpAddState state) {
              if(state is ExpAddLoader){
                isLoading = true;
                showProgressDialog(context);
              }else{
                if(isLoading == true){
                  Navigator.pop(context);
                  isLoading = false;
                }

              }

              if(state is ExpAddSuccessState){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("Add Data Success", style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white),)));
                typeController.text = "";
                descController.text = "";
                amountController.text = "";
                selectedDate = "";
              }else if(state is EventAddFailState){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.expenseFail.error)));
              }else if (state is ExpAddOtherError){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.other)));
              }
            },


          ),

          BlocListener<UpdateBloc, UpdateState>(listener: (BuildContext context, UpdateState state) {
            if(state is UpdateLoaderState){
              isLoading = true;
              showProgressDialog(context);
            }else{
              if(isLoading == true){
                Navigator.pop(context);
                isLoading = false;
              }
            }

            if(state is UpdateSuccessState){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("Data Updated Successfully")));
              typeController.text = "";
              selectedDate = "";
              descController.text = "";
              amountController.text = "";
            }else if(state is UpdateFailState){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.updateFail.updateFailModel.detail)));
            }
          },),

          BlocListener<DeleteBloc, DeleteState>(listener: (BuildContext context, DeleteState state) {
            if(state is DeleteLoaderState){
              isLoading = true;
              showProgressDialog(context);
            }else{
              if(isLoading == true){
                Navigator.pop(context);
                isLoading = false;
              }
            }


            if(state is DeleteSuccessState){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.deleteSuccess.deleteModelSuccess.status)));
              typeController.text = "";
              selectedDate = "";
              descController.text = "";
              amountController.text = "";
            }else if (state is DeleteFailState){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.deleteFail.deleteModelError.detail.toString())));
            }
          },)
        ], child:  Container(
       decoration: BoxDecoration(
         gradient: LinearGradient(
             begin: Alignment.topCenter,
             end: Alignment.bottomCenter,
             colors: [
           Colors.green.shade100, Colors.white
         ])
       ),
          child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child:
                BlocBuilder<SingleExpenseBloc, SingleExpenseState>(
          builder: (BuildContext context, SingleExpenseState state) {
            SingleExpense? data;
            if(state is SingleExpenseSuccessState && widget.type =="UPDATE"){
              data  =  state.singleExpenseModelSuccess.singleExpense;

              selectedDate = data.date.toString();
              typeController.text = data.category.toString();
              descController.text = data.description.toString();
              amountController.text = data.amount.toString();
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20,),
                const Text("DATE"),
                Padding(
                  padding: const EdgeInsets.symmetric( vertical: 10),
                  child: InkWell(
                    onTap: (){
                      _selectDate(context);
                    },
                    child: TextField(
                      enabled: false,
                      decoration: InputDecoration(
                        hint: Text(
                            selectedDate.toString().isEmpty?
                            "Date":selectedDate.toString()),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20,),
                const Text("TYPE"),
                Padding(
                  padding: const EdgeInsets.symmetric( vertical: 10),
                  child: TextField(
                    controller: typeController,
                    decoration: InputDecoration(
                      hint: const Text("Expense type"),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20,),
                const Text("DESCRIPTION"),
                Padding(
                  padding: const EdgeInsets.symmetric( vertical: 10),
                  child: TextField(
                    controller: descController,
                    decoration: InputDecoration(
                      hint: const Text("Enter description"),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                const  Text("AMOUNT"),Padding(
                  padding: const EdgeInsets.symmetric( vertical: 10),
                  child: TextField(
                    keyboardType: TextInputType.number,
                    controller: amountController,
                    decoration: InputDecoration(
                      hint: const Text("Enter amount"),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
                Spacer(flex: 1,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 50),
                        child: SizedBox(
                          height: 50,
                          width: double.infinity,
                          child: ElevatedButton(onPressed: (){
                            widget.type == "UPDATE"?
                            context.read<UpdateBloc>().add(UpdateEventOnId(widget.mobNUm,data!.id.toString(), selectedDate.toString(), typeController.text, descController.text, double.parse(amountController.text.toString()))):
                            context.read<ExpenseAddBloc>().add(ExpenseAddEventAction(widget.mobNUm,selectedDate.toString() , typeController.text, descController.text, double.parse(amountController.text)));
                          },
                              style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  backgroundColor: Colors.green, foregroundColor: Colors.white),
                              child: Text(

                                  widget.type== "UPDATE"?"UPDATE":
                                  "SUBMIT")),
                        ),
                      ),
                    ),
                    SizedBox(width: 10,),
                    widget.type== "UPDATE"?
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 50),
                        child: SizedBox(
                          height: 50,
                          width: double.infinity,
                          child: ElevatedButton(onPressed: (){
                            context.read<DeleteBloc>().add(DeleteByIdEvent(widget.mobNUm,widget.userid));
                          },
                              style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  backgroundColor: Colors.red, foregroundColor: Colors.white),
                              child:const Text(
                                  "DELETE")),
                        ),
                      ),
                    ):const SizedBox()
                  ],
                )


              ],
            );
          },

                ),
              ),
        ),


      ),
    );
  }
}
