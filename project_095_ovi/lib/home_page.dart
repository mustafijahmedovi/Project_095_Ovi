import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void showMessage(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
        title: const Text(
          "Homepage",
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        leadingWidth: 140,
        leading: Row(
          children: [
            IconButton(
              onPressed: () => showMessage(context, "Home clicked"),
              icon: const Icon(Icons.home, color: Colors.green),
            ),
            IconButton(
              onPressed: () => showMessage(context, "Search clicked"),
              icon: const Icon(Icons.search, color: Colors.white),
            ),
            IconButton(
              onPressed: () => showMessage(context, "Notifications clicked"),
              icon: const Icon(Icons.notifications, color: Colors.white),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => showMessage(context, "Settings clicked"),
            icon: const Icon(Icons.settings),
          ),
          IconButton(
            onPressed: () => showMessage(context, "Profile clicked"),
            icon: const Icon(Icons.person_2),
          ),
          IconButton(
            onPressed: () => showMessage(context, "Home clicked"),
            icon: const Icon(Icons.home),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                "Hello 63C ",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Text(
              "Welcome to the homepage",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 20),

            // First Container
            Center(
              child: Container(
                height: 250,
                width: 300,
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(2, 4),
                    )
                  ],
                ),
                child: const Center(
                  child: Text(
                    "Container 1 with padding",
                    style: TextStyle(
                      color: Color.fromARGB(255, 30, 234, 15),
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
            ),

            // Second Container
            Center(
              child: Container(
                height: 350,
                width: 500,
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(2, 4),
                    )
                  ],
                ),
                child: const Center(
                  child: Text(
                    "Container 2 without padding",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                    ),
                  ),
                ),
              ),
            ),

          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.amber,
        onPressed: () => showMessage(context, "FAB Clicked"),
        child: const Icon(Icons.add),
      ),

      endDrawer: NavigationDrawer(
        children: [
          const DrawerHeader(
            child: UserAccountsDrawerHeader(
              accountName: Text("Name"),
              accountEmail: Text("Email"),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Homepage"),
            onTap: () => showMessage(context, "Homepage clicked"),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("ProfilePage"),
            onTap: () => showMessage(context, "Profile clicked"),
          ),
        ],
      ),
    );
  }
}