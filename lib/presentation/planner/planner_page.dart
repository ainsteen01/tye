import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

import '../../hive/planner_type_adapter.dart';

class PlannerPage extends StatefulWidget {
  const PlannerPage({super.key});

  @override
  State<PlannerPage> createState() => _PlannerPageState();
}

class _PlannerPageState extends State<PlannerPage> {
  TextEditingController _purposeController = TextEditingController();
  TextEditingController _dateController = TextEditingController();
  TextEditingController _dueController = TextEditingController();
  TextEditingController _savingController = TextEditingController();
  TextEditingController _pendingController = TextEditingController();
  bool _showBottomSheet = false;
  bool _updateBtnShow = false;
  int? indexToBeUpdated;
  final box = Hive.box<PlannerTypeAdapter>("expensePlannerBox");

  @override
  void dispose() {
    super.dispose();
    _purposeController.dispose();
    _dueController.dispose();
    _dateController.dispose();
    _savingController.dispose();
    _pendingController.dispose();
  }

  void saveData(bool isUpdate, int indexValue) {
    if (_purposeController.text.isNotEmpty &&
        _dateController.text.isNotEmpty &&
        _dueController.text.isNotEmpty &&
        _savingController.text.isNotEmpty &&
        _pendingController.text.isNotEmpty) {
      if(isUpdate == true){
        box.deleteAt(indexValue);
      }
      final plannerTypeAdapter = PlannerTypeAdapter(
        dueDate: _dateController.text,
        purpose: _purposeController.text,
        dueAmount: double.parse(_dueController.text),
        dailySaving: double.parse(_savingController.text),
        pendingAmount: double.parse(_pendingController.text),
      );
      box.add(plannerTypeAdapter);
      _purposeController.clear();
      _dateController.clear();
      _dueController.clear();
      _savingController.clear();
      _pendingController.clear();
      setState(() {
        _showBottomSheet = false;
      });
    } else {
      print(_purposeController.text);
      print(_dateController.text);
      print(_dueController.text);
      print(_savingController.text);
      print(_pendingController.text);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: const Text("Empty fields not allowed")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: const Text(
          "Planner",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 25,
          ),
        ),
        actions: [
          IconButton.filled(
            onPressed: () {
              setState(() {
                _showBottomSheet == false
                    ? _showBottomSheet = true
                    : _showBottomSheet = false;

                _updateBtnShow = false;
              });
            },
            style: IconButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            icon: _showBottomSheet == true
                ? Icon(Icons.check)
                : Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: box.listenable(), builder: (BuildContext context, value, Widget? child) {
              return ListView.builder(
                itemCount: box.values.length,
                itemBuilder: (BuildContext context, int index) {
                  if (box.values.isEmpty)
                    return const Text("No Expense plan Found \n Click on the + button");
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: GestureDetector(
                      onTap: (){
                        _purposeController.text = box.getAt(index)!.purpose.toString();
                        _dateController.text = box.getAt(index)!.dueDate.toString();
                        _dueController.text = box.getAt(index)!.dueAmount.toString();
                        _savingController.text = box.getAt(index)!.dailySaving.toString();
                        _pendingController.text = box.getAt(index)!.pendingAmount.toString();

                        setState(() {
                          _showBottomSheet = true;
                          _updateBtnShow = true;
                          indexToBeUpdated = index;
                        });

                      },
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              spreadRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(box.getAt(index)!.purpose.toString(), style: TextStyle(fontWeight: FontWeight.w700),),
                                Text("due date : \n${box.getAt(index)!.dueDate.toString()}", style: TextStyle(fontSize: 12, color: Colors.grey),),
                              ],
                            ),
                            Text("Due Amount\n${box.getAt(index)!.dueAmount.toString()}", style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700),),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Saved : ${box.getAt(index)!.dailySaving.toString()}',
                                  style: TextStyle(color: Colors.green, fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  'Pending : ${box.getAt(index)!.pendingAmount.toString()}',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );

            },

            ),
          ),
        ],
      ),
      bottomSheet: _showBottomSheet == true
          ? Container(
              width: double.infinity,
              height: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.grey, blurRadius: 8, spreadRadius: 2),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    const Text(
                      textAlign: TextAlign.center,
                      "Add Expense",
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: _purposeController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.select_all, color: Colors.blue),
                        hint:const Text(
                          "Purpose",
                          style: TextStyle(color: Colors.grey),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _dateController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.date_range,
                                color: Colors.blue,
                              ),
                              hint: const Text(
                                "dd-mm-yyyy",
                                style: TextStyle(color: Colors.grey),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _dueController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.payments_outlined,
                                color: Colors.blue,
                              ),
                              hint: const Text(
                                "Due Amount",
                                style: TextStyle(color: Colors.grey),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            onChanged: (value){
                              if(_dueController.text.isNotEmpty && _savingController.text.isNotEmpty){
                                _pendingController.text = (double.parse(_dueController.text) - double.parse(_savingController.text)).toString();
                              }
                            },
                            controller: _savingController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.payments_outlined,
                                color: Colors.blue,
                              ),
                              hint: const Text(
                                "Daily saving",
                                style: TextStyle(color: Colors.grey),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            enabled: false,
                            controller: _pendingController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.payments_outlined,
                                color: Colors.blue,
                              ),
                              hint: Text(
                                "Pending amount",
                                style: TextStyle(color: Colors.grey),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),
                    _updateBtnShow== true?
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                          ElevatedButton(
                            onPressed: () {
                              box.deleteAt(indexToBeUpdated!);
                              _purposeController.clear();
                              _dateController.clear();
                              _dueController.clear();
                              _savingController.clear();
                              _pendingController.clear();
                              setState(() {
                                _showBottomSheet = false;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                            ),
                            child:
                            _updateBtnShow== true?
                            const Text("Delete"):
                            const Text("Update"),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              saveData(_updateBtnShow, indexToBeUpdated!);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                            ),
                            child:
                            _updateBtnShow== true?
                            const Text("Update"):
                            const Text("Create"),
                          ),
                        ],):
                    ElevatedButton(
                      onPressed: () {
                        saveData(_updateBtnShow, 0);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child:
                      _updateBtnShow== true?
                      const Text("Update"):
                      const Text("Create"),
                    ),
                  ],
                ),
              ),
            )
          : SizedBox.shrink(),
    );
  }
}
