class Coffee {
  String type;
  String strength = 'Medium';
  int sugar = 2;

  String milkType = 'Regular';
  int milkAmount = 150;

  String temperature = 'Hot';
  String appearance = 'Balanced';

  bool vanilla = false;
  bool caramel = false;
  bool chocolate = false;
  bool hazelnut = false;

  Coffee(this.type);

  // Change coffee type
  void changeType(String newType) {
    type = newType;

    temperature = 'Hot';
    milkType = 'Regular';
    appearance = 'Balanced';

    if (type == 'Espresso' ||
        type == 'Americano' ||
        type == 'Turkish Coffee' ||
        type == 'Cold Brew') {
      milkType = 'None';
      milkAmount = 0;
    } else if (type == 'Cappuccino') {
      milkAmount = 100;
    } else if (type == 'Macchiato') {
      milkAmount = 25;
    } else if (type == 'Mocha') {
      milkAmount = 125;
    } else {
      milkAmount = 150;
    }

    if (type == 'Cold Brew' || type == 'Iced Coffee') {
      temperature = 'Iced';
    }
  }

  // Calculate coffee quantity
  int getCoffeeAmount() {
    int amount = 30;

    if (type == 'Turkish Coffee') {
      amount = 60;
    } else if (type == 'Cold Brew') {
      amount = 120;
    } else if (type == 'Iced Coffee') {
      amount = 60;
    }

    if (strength == 'Light') {
      return amount ~/ 2;
    } else if (strength == 'Medium') {
      return amount;
    } else if (strength == 'Strong') {
      return amount * 2;
    } else {
      return amount * 3;
    }
  }

  // Calculate water quantity
  int getWaterAmount() {
    if (type == 'Americano') {
      return 120;
    } else if (type == 'Cold Brew') {
      return 60;
    }

    return 0;
  }

  // Calculate milk quantity
  int getMilkAmount() {
    if (milkType == 'None') {
      return 0;
    }

    return milkAmount;
  }

  // Change coffee appearance
  void changeAppearance(String value) {
    appearance = value;

    if (milkType == 'None') {
      milkAmount = 0;
    } else if (appearance == 'Dark') {
      milkAmount = 50;
    } else if (appearance == 'Balanced') {
      milkAmount = 150;
    } else {
      milkAmount = 200;
    }
  }

  // Calculate ice quantity
  int getIceAmount() {
    if (temperature == 'Iced') {
      return 4;
    }

    return 0;
  }

  // Generate coffee name
  String getName() {
    String name = '';

    if (temperature == 'Iced' &&
        type != 'Iced Coffee' &&
        type != 'Cold Brew') {
      name += 'Iced ';
    }

    if (vanilla) {
      name += 'Vanilla ';
    }

    if (caramel) {
      name += 'Caramel ';
    }

    if (chocolate) {
      name += 'Chocolate ';
    }

    if (hazelnut) {
      name += 'Hazelnut ';
    }

    return name + type;
  }

  // Generate ingredients list
  List<String> getIngredients() {
    List<String> ingredients = [];

    ingredients.add(
        'Prepared coffee: ${getCoffeeAmount()} ml'
    );

    if (getWaterAmount() > 0) {
      ingredients.add(
          'Water: ${getWaterAmount()} ml'
      );
    }

    if (getMilkAmount() > 0) {
      ingredients.add(
          '$milkType milk: ${getMilkAmount()} ml'
      );
    }

    if (sugar > 0) {
      ingredients.add('Sugar: $sugar teaspoons');
    }

    if (type == 'Spanish Latte') {
      ingredients.add('Condensed milk: 30 ml');
    }

    if (type == 'Mocha') {
      ingredients.add('Chocolate sauce: 15 ml');
    }

    if (vanilla) {
      ingredients.add('Vanilla syrup: 10 ml');
    }

    if (caramel) {
      ingredients.add('Caramel syrup: 10 ml');
    }

    if (chocolate) {
      ingredients.add('Chocolate syrup: 10 ml');
    }

    if (hazelnut) {
      ingredients.add('Hazelnut syrup: 10 ml');
    }

    if (getIceAmount() > 0) {
      ingredients.add('Ice: ${getIceAmount()} cubes');
    }

    return ingredients;
  }

  // Generate preparation steps
  List<String> getInstructions() {
    List<String> steps = [];

    if (type == 'Turkish Coffee') {
      steps.add('Prepare the Turkish coffee.');
    } else if (type == 'Cold Brew') {
      steps.add('Measure the prepared cold brew.');
    } else if (type == 'Iced Coffee') {
      steps.add('Prepare and cool the coffee.');
    } else {
      steps.add('Prepare the espresso.');
    }

    steps.add(
        'Measure ${getCoffeeAmount()} ml of coffee.'
    );

    if (sugar > 0) {
      steps.add('Add $sugar teaspoons of sugar.');
    }

    if (getWaterAmount() > 0) {
      steps.add('Add ${getWaterAmount()} ml of water.');
    }

    if (getMilkAmount() > 0) {
      if (temperature == 'Hot') {
        steps.add('Heat ${getMilkAmount()} ml of milk.');
      } else {
        steps.add(
            'Prepare ${getMilkAmount()} ml of cold milk.'
        );
      }

      if (type == 'Cappuccino' ||
          type == 'Latte' ||
          type == 'Macchiato') {
        if (temperature == 'Hot') {
          steps.add('Froth the milk.');
        }
      }

      steps.add('Add the milk to the coffee.');
    }

    if (type == 'Spanish Latte') {
      steps.add('Add 30 ml of condensed milk.');
    }

    if (type == 'Mocha') {
      steps.add('Add 15 ml of chocolate sauce.');
    }

    if (vanilla) {
      steps.add('Add 10 ml of vanilla syrup.');
    }

    if (caramel) {
      steps.add('Add 10 ml of caramel syrup.');
    }

    if (chocolate) {
      steps.add('Add 10 ml of chocolate syrup.');
    }

    if (hazelnut) {
      steps.add('Add 10 ml of hazelnut syrup.');
    }

    if (temperature == 'Iced') {
      steps.add('Pour the coffee over 4 ice cubes.');
    }

    steps.add('Mix well and enjoy your coffee!');

    return steps;
  }
}

List<String> coffeeTypes = [
  'Espresso',
  'Latte',
  'Cappuccino',
  'Americano',
  'Mocha',
  'Macchiato',
  'Spanish Latte',
  'Turkish Coffee',
  'Cold Brew',
  'Iced Coffee'
];

List<String> strengthTypes = [
  'Light',
  'Medium',
  'Strong',
  'Extra Strong'
];

List<String> milkTypes = [
  'None',
  'Regular',
  'Skimmed',
  'Almond',
  'Oat',
  'Soy'
];

List<int> sugarAmounts = [
  0, 1, 2, 3, 4
];

List<int> milkAmounts = [
  0, 25, 50, 75, 100, 125,
  150, 175, 200, 225, 250
];