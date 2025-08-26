// 1. Abstract class Animal
abstract class Animal {
  String _name; // private field (encapsulation with underscore)

  Animal(this._name);

  String getName() => _name;

  String makeSound();
}

// 2. Subclasses

class Lion extends Animal {
  double _maneSize;

  Lion(String name, double maneSize) : _maneSize = 0, super(name) {
    setManeSize(maneSize);
  }

  void setManeSize(double size) {
    if (size <= 0) {
      throw ArgumentError("Mane size must be positive.");
    }
    _maneSize = size;
  }

  double getManeSize() => _maneSize;

  @override
  String makeSound() => "Roar!";
}

class Elephant extends Animal {
  double _trunkLength;

  Elephant(String name, double trunkLength) : _trunkLength = 0, super(name) {
    setTrunkLength(trunkLength);
  }

  void setTrunkLength(double length) {
    if (length <= 0) {
      throw ArgumentError("Trunk length must be positive.");
    }
    _trunkLength = length;
  }

  double getTrunkLength() => _trunkLength;

  @override
  String makeSound() => "Trumpet!";
}

class Parrot extends Animal {
  int _vocabularySize;

  Parrot(String name, int vocabularySize) : _vocabularySize = 0, super(name) {
    setVocabularySize(vocabularySize);
  }

  void setVocabularySize(int size) {
    if (size < 0) {
      throw ArgumentError("Vocabulary size cannot be negative.");
    }
    _vocabularySize = size;
  }

  int getVocabularySize() => _vocabularySize;

  @override
  String makeSound() => "Squawk!";
}

// 3. Main function
void main() {
  List<Animal> zoo = [
    Lion("Simba", 25.0),
    Elephant("Dumbo", 150.0),
    Parrot("Polly", 50)
  ];

  for (var animal in zoo) {
    print("Name: ${animal.getName()}");
    if (animal is Lion) {
      print("Mane Size: ${animal.getManeSize()} cm");
    } else if (animal is Elephant) {
      print("Trunk Length: ${animal.getTrunkLength()} cm");
    } else if (animal is Parrot) {
      print("Vocabulary Size: ${animal.getVocabularySize()} words");
    }
    print("Sound: ${animal.makeSound()}");
    print("-" * 30);
  }
}