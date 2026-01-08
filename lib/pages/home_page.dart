import 'package:flutter/material.dart';
import 'package:task_manager_app/templates/fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    Future.delayed(const Duration(milliseconds: 200), () {
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.black,
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              _buildFirstContainer(),
              const SizedBox(height: 5),
              _buildSecondContainer(),
              const SizedBox(height: 5),
              _buildThirdContainer(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomTabNav(),
    );
  }

  Widget _buildFirstContainer() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          height: 450,
          decoration: BoxDecoration(
            color: Color.fromARGB(255, 242, 242, 242),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 35),
              _buildHeaderLogo(),
              const SizedBox(height: 40),
              Text('Statistics', style: AppFonts.regularFont),
              const SizedBox(height: 10),
              Text(
                'Hello John!\nYour task is all completed',
                style: AppFonts.regularFont.copyWith(fontSize: 40),
              ),
              const SizedBox(height: 30),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRowCard('To Do'),
                  SizedBox(width: 10),
                  _buildRowCard('In Progress'),
                  SizedBox(width: 10),
                  _buildRowCard('Done'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSecondContainer() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          width: double.infinity,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.amberAccent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Statistics shared to 2 friend!',
                style: AppFonts.regularFont.copyWith(fontSize: 16),
              ),
              CircleAvatar(
                backgroundColor: Colors.white.withAlpha(70),
                child: IconButton(onPressed: () {}, icon: Icon(Icons.people)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThirdContainer() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          height: 210,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(255, 144, 220, 255),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildRowMenu(),
              SizedBox(height: 30),
              Text(
                'Your Progress',
                style: AppFonts.regularFont.copyWith(fontSize: 15),
              ),
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'You are doing\nwell folks!',
                    style: AppFonts.boldFont.copyWith(fontSize: 26),
                  ),
                  Text(
                    '65%',
                    style: AppFonts.thinFont.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 50,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderLogo() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(Icons.task),
        IconButton(onPressed: () {}, icon: Icon(Icons.share)),
      ],
    );
  }

  Widget _buildRowCard(String text) {
    return Container(
      width: 90,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(text, style: AppFonts.boldFont.copyWith(fontSize: 12)),
      ),
    );
  }

  Widget _buildRowMenu() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          backgroundColor: Colors.white.withAlpha(90),
          child: IconButton(
            onPressed: () {},
            icon: Icon(Icons.arrow_upward, size: 20),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 5),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(90),
            borderRadius: BorderRadius.circular(20),
            border: BoxBorder.all(color: Colors.black),
          ),
          width: 120,
          height: 35,
          child: Center(
            child: Text(
              'Weekly',
              style: AppFonts.boldFont.copyWith(fontSize: 15),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomTabNav() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.shifting,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        backgroundColor: Colors.black,
        currentIndex: 0,
        selectedIconTheme: IconThemeData(color: Colors.white, size: 30,),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            backgroundColor: Colors.black,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
            backgroundColor: Colors.black,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
            backgroundColor: Colors.black,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
            backgroundColor: Colors.black,
          ),
        ],
      ),
    );
  }
}

