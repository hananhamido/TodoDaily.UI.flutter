import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled1/home_screen.dart';
import 'package:untitled1/main.dart';


void main() {
  runApp(const MyApp());
}
class onBoarding extends StatefulWidget {
  const onBoarding({super.key});

  @override
  State<onBoarding> createState() => _onBoardingState();
}

   
  
  

  List<Pages> pages = [

    Pages(
      image: "assets/images/image1.png",
      text:  "DO IT "
    ),
    Pages(
      image: "assets/images/image2.png",
       text:  "Plan your tasks to do, that way you'll stay organized and you won't skip any"
        
     ),
   Pages(
      image: "assets/images/image3.png",
      text: "Make a full schedule for the whole week and stay organized and productive all days"
     
     ),
      Pages(
      image: "assets/images/image4.png",
      text: "Create a team task, invite people and manage your work together"
       
     ),
      Pages(
      image: "assets/images/image5.png",
        text:"Your informations are secure with us"
        
     ),
  ];
int x=0;

PageController controller = PageController();

 void enterdToOnBoarding() async {
    enter = true;
    SharedPreferences s = await SharedPreferences.getInstance();
    s.setBool('entered', enter);
  }

class _onBoardingState extends State<onBoarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
         if (x == 3) {
           enterdToOnBoarding();

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );

         }
         
         else{
                    controller.nextPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.ease,
                    );
                  }
      },
      shape: CircleBorder(),
      child: Icon(x == pages.length - 2 ? Icons.check :
        Icons.arrow_forward,color:Color.fromARGB(255, 1, 5, 58),
        ),
      ),

  // كحلي غامق
     body: Container(
      decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xff1253AA),Color(0xff05243E)],
      begin: AlignmentDirectional.topEnd,
      end: AlignmentDirectional.bottomStart)),


       child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller,
                onPageChanged: (i) => setState(() => x = i),
                itemCount: pages.length,
                itemBuilder: (context, index) => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [ Expanded(child: Image.asset(pages[index].image)),
                  SizedBox(height: 80,),
                      Expanded(
                        child: SizedBox(
                          width: 274,
                          child: Text(
                            pages[index].text,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white),
                          ),
                        
                        ),
                      ),
                      // Text('${x+1}',style: TextStyle(color: Colors.orange),)
                    ],
                  
                ),
              ),
            ),
            SizedBox(height: 30,),


           
            Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(pages.length, (int index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Container(
                      height: 7,
                      width: x == index ? 33 : 18,
                      decoration: BoxDecoration(
                        color : x == index ?  Colors.orange : Colors.white
                        ,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
     ),

    );
  }
}
class Pages {
  String image;
  String text;

  Pages({required this.image, required this.text});
}
