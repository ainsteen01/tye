import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController msgController = TextEditingController();
  int requestCount = 0;
  String condition = "RM";
  List<String> msg=[];
  List<String> typeList=[];
  List<String> randResponse=["decisions", "purpose","relationships", "career", "self-discipline", "feeling lost"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(children: [
          Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: Colors.orange.shade400,
                child: Text("N", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),),
              ),
              Positioned(
                left: 22, right: 0, top: 22, bottom: 0,
                child: Container(
                  width: 20,height: 20,
                  decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(150)
                ),),
              )
        ]

          ),
          SizedBox(width: 10,),
          Text("Nikhil", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),)
        ],),
      ),
      body: Column(children: [
        Divider(),
        SizedBox(height: 20,),
          Flexible(
            child: ListView.builder(
              itemCount: requestCount,
              itemBuilder: (BuildContext context, int index) {
              return  Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: ReceivedMsg(msg: msg[index], type: typeList[index], randResponse: randResponse,)

              );
            },
           ),
          ),
      ],),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 25),
        child: TextField(
          controller: msgController,
          decoration: InputDecoration(
            suffixIcon: InkWell(
                onTap: (){
                  setState(() {
                    requestCount++;
                    msg.add(msgController.text);
                    if(condition == "SM"){
                      typeList.add("RM");
                      condition = "RM";
                    }else{
                      condition= "SM";
                      typeList.add("SM");
                    }


                    msgController.clear();

                  });
                },
                child: Icon(Icons.send)),
                border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10)
            )
          ),
        ),
      ),
    );
  }
}


class ReceivedMsg extends StatelessWidget {
  final String msg;
  final String type;
  final List<String> randResponse;
  const ReceivedMsg({
    super.key, required this.msg, required this.type,required this.randResponse
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          type == "SM"?
          Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: Colors.blue,
                child: Text(type, style: TextStyle(color: Colors.white, fontSize: 12),),
              ),
              SizedBox(width: 10,),
              Container(
                  decoration: BoxDecoration(
                      color: Colors.green.shade100 ,
                      borderRadius: BorderRadius.circular(7)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(msg),
                  )),
            ],
          ):
          Row(
            children: [
              Spacer(flex: 1,),
              Row(
                children: [
                  Container(
                      decoration: BoxDecoration(
                        color: Colors.green.shade100 ,
                        borderRadius: BorderRadius.circular(7)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(msg),
                      )),
                  SizedBox(width: 10,),
                  CircleAvatar(
                    radius: 15,
                    backgroundColor: Colors.blue,
                    child: Text(type, style: TextStyle(color: Colors.white, fontSize: 12),),
                  ),

                ],
              ),
            ],
          )
        ],
      )

    );
  }
}
