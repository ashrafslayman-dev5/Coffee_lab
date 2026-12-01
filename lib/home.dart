import 'package:flutter/material.dart';
import 'coffee.dart';
import 'recipe.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Coffee coffee = Coffee('Latte');

  Color brown = const Color(0xFF4B2818);
  Color offWhite = const Color(0xFFFFF9E7);

  // Section title
  Widget sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: offWhite,
      ),
    );
  }

  // Dropdown design
  InputDecorationTheme dropdownDesign() {
    return InputDecorationTheme(
      filled: true,
      fillColor: offWhite,
      border: const OutlineInputBorder(),
    );
  }

  // Dropdown menu color
  MenuStyle dropdownMenuStyle() {
    return MenuStyle(
      backgroundColor: WidgetStatePropertyAll(offWhite),
    );
  }

  // Coffee preview color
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

  // Coffee appearance widget
  Widget appearanceOption(String name, Color color) {
    return Column(
      children: [
        Container(
          width: 55,
          height: 55,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: offWhite),
          ),
        ),

        Radio<String>(
          value: name,
          groupValue: coffee.appearance,
          activeColor: offWhite,
          onChanged: (value) {
            if (value != null) {
              setState(() {
                coffee.changeAppearance(value);
              });
            }
          },
        ),

        Text(
          name,
          style: TextStyle(color: offWhite),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: brown,

      appBar: AppBar(
        title: const Text('CoffeeLab'),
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
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // Header
                Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.coffee,
                        size: 90,
                        color: offWhite,
                      ),

                      const SizedBox(height: 15),

                      Text(
                        'Create Your Coffee',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: offWhite,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Your coffee, your taste.',
                        style: TextStyle(
                          fontSize: 16,
                          color: offWhite,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),
                const Divider(),
                const SizedBox(height: 15),

                // Coffee Type
                sectionTitle('Coffee Type'),

                const SizedBox(height: 10),

                DropdownMenu<String>(
                  width: 280,
                  initialSelection: coffee.type,

                  textStyle: TextStyle(color: brown),

                  inputDecorationTheme: dropdownDesign(),

                  menuStyle: dropdownMenuStyle(),

                  onSelected: (value) {
                    if (value != null) {
                      setState(() {
                        coffee.changeType(value);
                      });
                    }
                  },

                  dropdownMenuEntries:
                  coffeeTypes.map((String type) {
                    return DropdownMenuEntry(
                      value: type,
                      label: type,
                      style: ButtonStyle(
                        foregroundColor:
                        WidgetStatePropertyAll(brown),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 25),

                // Coffee Strength
                sectionTitle('Coffee Strength'),

                const SizedBox(height: 5),

                Column(
                  children:
                  strengthTypes.map((String strength) {
                    return Row(
                      children: [
                        Radio<String>(
                          value: strength,
                          groupValue: coffee.strength,
                          activeColor: offWhite,

                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                coffee.strength = value;
                              });
                            }
                          },
                        ),

                        Text(
                          strength,
                          style: TextStyle(color: offWhite),
                        ),
                      ],
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),

                // Sugar Amount
                sectionTitle('Sugar Amount'),

                const SizedBox(height: 10),

                DropdownMenu<int>(
                  width: 280,
                  initialSelection: coffee.sugar,

                  textStyle: TextStyle(color: brown),

                  inputDecorationTheme: dropdownDesign(),

                  menuStyle: dropdownMenuStyle(),

                  onSelected: (value) {
                    if (value != null) {
                      setState(() {
                        coffee.sugar = value;
                      });
                    }
                  },

                  dropdownMenuEntries:
                  sugarAmounts.map((int amount) {
                    return DropdownMenuEntry(
                      value: amount,
                      label: '$amount teaspoons',
                      style: ButtonStyle(
                        foregroundColor:
                        WidgetStatePropertyAll(brown),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 25),

                // Milk Type
                sectionTitle('Milk Type'),

                const SizedBox(height: 10),

                DropdownMenu<String>(
                  key: ValueKey(coffee.milkType),

                  width: 280,
                  initialSelection: coffee.milkType,

                  textStyle: TextStyle(color: brown),

                  inputDecorationTheme: dropdownDesign(),

                  menuStyle: dropdownMenuStyle(),

                  onSelected: (value) {
                    if (value != null) {
                      setState(() {
                        coffee.milkType = value;

                        if (value == 'None') {
                          coffee.milkAmount = 0;
                        } else {
                          coffee.changeAppearance(
                            coffee.appearance,
                          );
                        }
                      });
                    }
                  },

                  dropdownMenuEntries:
                  milkTypes.map((String milk) {
                    return DropdownMenuEntry(
                      value: milk,
                      label: milk,
                      style: ButtonStyle(
                        foregroundColor:
                        WidgetStatePropertyAll(brown),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 25),

                // Milk Quantity
                sectionTitle('Milk Quantity'),

                const SizedBox(height: 10),

                DropdownMenu<int>(
                  key: ValueKey(
                    'milk-${coffee.milkAmount}',
                  ),

                  width: 280,
                  initialSelection: coffee.milkAmount,
                  enabled: coffee.milkType != 'None',

                  textStyle: TextStyle(color: brown),

                  inputDecorationTheme: dropdownDesign(),

                  menuStyle: dropdownMenuStyle(),

                  onSelected: (value) {
                    if (value != null) {
                      setState(() {
                        coffee.milkAmount = value;
                      });
                    }
                  },

                  dropdownMenuEntries:
                  milkAmounts.map((int amount) {
                    return DropdownMenuEntry(
                      value: amount,
                      label: '$amount ml',
                      style: ButtonStyle(
                        foregroundColor:
                        WidgetStatePropertyAll(brown),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 25),
                const Divider(),
                const SizedBox(height: 15),

                // Temperature
                sectionTitle('Temperature'),

                Row(
                  children: [

                    Radio<String>(
                      value: 'Hot',
                      groupValue: coffee.temperature,
                      activeColor: offWhite,

                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            coffee.temperature = value;
                          });
                        }
                      },
                    ),

                    Text(
                      'Hot',
                      style: TextStyle(color: offWhite),
                    ),

                    const SizedBox(width: 25),

                    Radio<String>(
                      value: 'Iced',
                      groupValue: coffee.temperature,
                      activeColor: offWhite,

                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            coffee.temperature = value;
                          });
                        }
                      },
                    ),

                    Text(
                      'Iced',
                      style: TextStyle(color: offWhite),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Flavors
                sectionTitle('Add Flavors'),

                Row(
                  children: [
                    Checkbox(
                      value: coffee.vanilla,
                      activeColor: offWhite,
                      checkColor: brown,

                      onChanged: (value) {
                        setState(() {
                          coffee.vanilla = value ?? false;
                        });
                      },
                    ),

                    Text(
                      'Vanilla',
                      style: TextStyle(color: offWhite),
                    ),
                  ],
                ),

                Row(
                  children: [
                    Checkbox(
                      value: coffee.caramel,
                      activeColor: offWhite,
                      checkColor: brown,

                      onChanged: (value) {
                        setState(() {
                          coffee.caramel = value ?? false;
                        });
                      },
                    ),

                    Text(
                      'Caramel',
                      style: TextStyle(color: offWhite),
                    ),
                  ],
                ),

                Row(
                  children: [
                    Checkbox(
                      value: coffee.chocolate,
                      activeColor: offWhite,
                      checkColor: brown,

                      onChanged: (value) {
                        setState(() {
                          coffee.chocolate = value ?? false;
                        });
                      },
                    ),

                    Text(
                      'Chocolate',
                      style: TextStyle(color: offWhite),
                    ),
                  ],
                ),

                Row(
                  children: [
                    Checkbox(
                      value: coffee.hazelnut,
                      activeColor: offWhite,
                      checkColor: brown,

                      onChanged: (value) {
                        setState(() {
                          coffee.hazelnut = value ?? false;
                        });
                      },
                    ),

                    Text(
                      'Hazelnut',
                      style: TextStyle(color: offWhite),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 15),

                // Coffee Appearance
                sectionTitle('Coffee Appearance'),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,

                  children: [
                    appearanceOption(
                      'Dark',
                      const Color(0xFF301A10),
                    ),

                    appearanceOption(
                      'Balanced',
                      const Color(0xFFA87850),
                    ),

                    appearanceOption(
                      'Milky',
                      const Color(0xFFD9B99B),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                Text(
                  'Choose your preferred coffee color.',
                  style: TextStyle(
                    color: offWhite,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Milk quantity: ${coffee.getMilkAmount()} ml',
                  style: TextStyle(
                    color: offWhite,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 25),

                // Coffee Preview
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: offWhite,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Column(
                    children: [

                      Icon(
                        Icons.coffee,
                        size: 100,
                        color: getCoffeeColor(),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        coffee.getName(),
                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: brown,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        '${coffee.strength} | ${coffee.temperature}',
                        style: TextStyle(
                          color: brown,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Generate Button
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
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              Recipe(coffee: coffee),
                        ),
                      );
                    },

                    child: const Text(
                      'Generate My Coffee',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Center(
                  child: Text(
                    'CoffeeLab',
                    style: TextStyle(
                      fontSize: 14,
                      color: offWhite,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}