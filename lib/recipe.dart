import 'package:flutter/material.dart';
import 'coffee.dart';

class Recipe extends StatelessWidget {
  final Coffee coffee;

  const Recipe({
    required this.coffee,
    super.key,
  });

  Color getCoffeeColor() {
    if (coffee.getMilkAmount() == 0 ||
        coffee.appearance == 'Dark') {
      return const Color(0xFF301A10);
    } else if (coffee.appearance == 'Balanced') {
      return const Color(0xFFA87850);
    } else {
      return const Color(0xFFD9B99B);
    }
  }

  @override
  Widget build(BuildContext context) {
    Color brown = const Color(0xFF4B2818);
    Color offWhite = const Color(0xFFFFF9E7);

    List<String> ingredients = coffee.getIngredients();

    List<String> instructions = coffee.getInstructions();

    return Scaffold(
      backgroundColor: brown,

      appBar: AppBar(
        title: const Text('Your Recipe'),
        centerTitle: true,
        backgroundColor: brown,
        foregroundColor: offWhite,
      ),

      body: SingleChildScrollView(
        child: Center(
          child: Container(
            width: 450,
            padding: const EdgeInsets.all(25),

            child: Column(
              children: [

                // Coffee Preview
                Container(
                  width: 140,
                  height: 140,

                  decoration: BoxDecoration(
                    color: offWhite,
                    shape: BoxShape.circle,
                  ),

                  child: Icon(
                    Icons.coffee,
                    size: 90,
                    color: getCoffeeColor(),
                  ),
                ),

                const SizedBox(height: 20),

                // Coffee Name
                Text(
                  coffee.getName(),
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: offWhite,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  '${coffee.strength} | ${coffee.temperature}',
                  style: TextStyle(
                    fontSize: 17,
                    color: offWhite,
                  ),
                ),

                const SizedBox(height: 25),

                // Ingredients
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: offWhite,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Row(
                        children: [
                          Icon(
                            Icons.restaurant,
                            color: brown,
                          ),

                          const SizedBox(width: 10),

                          Text(
                            'Ingredients',
                            style: TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              color: brown,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Divider(color: brown),

                      const SizedBox(height: 10),

                      for (int i = 0;
                      i < ingredients.length;
                      i++)
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: 10,
                          ),

                          child: Text(
                            '• ${ingredients[i]}',
                            style: TextStyle(
                              fontSize: 17,
                              color: brown,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Preparation
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: offWhite,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Row(
                        children: [
                          Icon(
                            Icons.menu_book,
                            color: brown,
                          ),

                          const SizedBox(width: 10),

                          Text(
                            'Preparation',
                            style: TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              color: brown,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Divider(color: brown),

                      const SizedBox(height: 10),

                      for (int i = 0;
                      i < instructions.length;
                      i++)
                        Padding(
                          padding: const EdgeInsets.only(
                            bottom: 12,
                          ),

                          child: Text(
                            '${i + 1}. ${instructions[i]}',
                            style: TextStyle(
                              fontSize: 17,
                              color: brown,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Back Button
                SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: offWhite,
                      foregroundColor: brown,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),

                    onPressed: () {
                      Navigator.of(context).pop();
                    },

                    child: const Text(
                      'Make Another Coffee',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}