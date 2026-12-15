class GameRules {
  GameRules._();
  
  static const List<int> levels = [1, 2, 3, 4, 5];

  static int pointsForLevel(int level)
  {
    switch(level)
    {
      case 5:
        return 2;
      case 4:
        return 3;
      case 3:
        return 5;
      case 2:
        return 10;
      case 1:
        return 43;
      default:
        return 0;
    }
  }

    static int secondsForLevel(int level)
  {
    switch(level)
    {
      case 5:
        return 30;
      case 4:
        return 30;
      case 3:
        return 30;
      case 2:
        return 45;
      case 1:
        return 45;
      default:
        return 0;
    }
  }
}

