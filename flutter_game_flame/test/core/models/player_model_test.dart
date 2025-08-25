import 'package:flutter_test/flutter_test.dart';
import 'package:{{project_name}}/core/models/player_model.dart';

void main() {
  group('PlayerModel', () {
    late PlayerModel testPlayer;

    setUp(() {
      testPlayer = PlayerModel(
        id: 'test-id',
        name: 'Test Player',
        level: 1,
        experience: 0,
        coins: 100,
        gems: 10,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );
    });

    group('constructor', () {
      test('should create PlayerModel with required parameters', () {
        final player = PlayerModel(
          id: 'test-id',
          name: 'Test Player',
          createdAt: DateTime(2024, 1, 1),
          updatedAt: DateTime(2024, 1, 1),
        );

        expect(player.id, 'test-id');
        expect(player.name, 'Test Player');
        expect(player.level, 1);
        expect(player.experience, 0);
        expect(player.coins, 0);
        expect(player.gems, 0);
      });
    });

    group('copyWith', () {
      test('should return new instance with updated values', () {
        final updatedPlayer = testPlayer.copyWith(
          name: 'Updated Player',
          level: 2,
          experience: 150,
        );

        expect(updatedPlayer.name, 'Updated Player');
        expect(updatedPlayer.level, 2);
        expect(updatedPlayer.experience, 150);
        expect(updatedPlayer.coins, testPlayer.coins);
        expect(updatedPlayer.gems, testPlayer.gems);
      });

      test('should return same instance when no parameters provided', () {
        final copiedPlayer = testPlayer.copyWith();

        expect(copiedPlayer.id, testPlayer.id);
        expect(copiedPlayer.name, testPlayer.name);
        expect(copiedPlayer.level, testPlayer.level);
        expect(copiedPlayer.experience, testPlayer.experience);
        expect(copiedPlayer.coins, testPlayer.coins);
        expect(copiedPlayer.gems, testPlayer.gems);
      });
    });

    group('toMap and fromMap', () {
      test('should convert to map correctly', () {
        final map = testPlayer.toMap();

        expect(map['id'], testPlayer.id);
        expect(map['name'], testPlayer.name);
        expect(map['level'], testPlayer.level);
        expect(map['experience'], testPlayer.experience);
        expect(map['coins'], testPlayer.coins);
        expect(map['gems'], testPlayer.gems);
        expect(map['created_at'], testPlayer.createdAt.toIso8601String());
        expect(map['updated_at'], testPlayer.updatedAt.toIso8601String());
      });

      test('should convert from map correctly', () {
        final map = testPlayer.toMap();
        final playerFromMap = PlayerModel.fromMap(map);

        expect(playerFromMap.id, testPlayer.id);
        expect(playerFromMap.name, testPlayer.name);
        expect(playerFromMap.level, testPlayer.level);
        expect(playerFromMap.experience, testPlayer.experience);
        expect(playerFromMap.coins, testPlayer.coins);
        expect(playerFromMap.gems, testPlayer.gems);
        expect(playerFromMap.createdAt, testPlayer.createdAt);
        expect(playerFromMap.updatedAt, testPlayer.updatedAt);
      });
    });

    group('experience and leveling', () {
      test('should calculate experience to next level correctly', () {
        final player = testPlayer.copyWith(level: 5);
        expect(player.experienceToNextLevel, 500); // level * 100
      });

      test('should determine if player can level up', () {
        final playerCanLevelUp = testPlayer.copyWith(experience: 100);
        final playerCannotLevelUp = testPlayer.copyWith(experience: 50);

        expect(playerCanLevelUp.canLevelUp, true);
        expect(playerCannotLevelUp.canLevelUp, false);
      });

      test('should calculate experience progress correctly', () {
        final player = testPlayer.copyWith(experience: 50);
        expect(player.experienceProgress, 0.5); // 50/100
      });

      test('should level up correctly', () {
        final player = testPlayer.copyWith(experience: 150);
        final leveledUpPlayer = player.levelUp();

        expect(leveledUpPlayer.level, 2);
        expect(leveledUpPlayer.experience, 50); // 150 - 100
      });

      test('should not level up if insufficient experience', () {
        final player = testPlayer.copyWith(experience: 50);
        final samePlayer = player.levelUp();

        expect(samePlayer.level, testPlayer.level);
        expect(samePlayer.experience, 50);
      });
    });

    group('currency management', () {
      test('should add coins correctly', () {
        final player = testPlayer.addCoins(50);

        expect(player.coins, 150);
        expect(player.updatedAt.isAfter(testPlayer.updatedAt), true);
      });

      test('should spend coins correctly', () {
        final player = testPlayer.spendCoins(50);

        expect(player.coins, 50);
        expect(player.updatedAt.isAfter(testPlayer.updatedAt), true);
      });

      test('should throw exception when insufficient coins', () {
        expect(
          () => testPlayer.spendCoins(150),
          throwsA(isA<Exception>()),
        );
      });

      test('should add gems correctly', () {
        final player = testPlayer.addGems(5);

        expect(player.gems, 15);
        expect(player.updatedAt.isAfter(testPlayer.updatedAt), true);
      });

      test('should spend gems correctly', () {
        final player = testPlayer.spendGems(5);

        expect(player.gems, 5);
        expect(player.updatedAt.isAfter(testPlayer.updatedAt), true);
      });

      test('should throw exception when insufficient gems', () {
        expect(
          () => testPlayer.spendGems(15),
          throwsA(isA<Exception>()),
        );
      });
    });

    group('experience addition', () {
      test('should add experience correctly', () {
        final player = testPlayer.addExperience(50);

        expect(player.experience, 50);
        expect(player.updatedAt.isAfter(testPlayer.updatedAt), true);
      });
    });

    group('equality', () {
      test('should be equal when all properties match', () {
        final player1 = PlayerModel(
          id: 'test-id',
          name: 'Test Player',
          level: 1,
          experience: 0,
          coins: 100,
          gems: 10,
          createdAt: DateTime(2024, 1, 1),
          updatedAt: DateTime(2024, 1, 1),
        );

        final player2 = PlayerModel(
          id: 'test-id',
          name: 'Test Player',
          level: 1,
          experience: 0,
          coins: 100,
          gems: 10,
          createdAt: DateTime(2024, 1, 1),
          updatedAt: DateTime(2024, 1, 1),
        );

        expect(player1, equals(player2));
        expect(player1.hashCode, equals(player2.hashCode));
      });

      test('should not be equal when properties differ', () {
        final player1 = testPlayer;
        final player2 = testPlayer.copyWith(name: 'Different Player');

        expect(player1, isNot(equals(player2)));
      });
    });
  });
}