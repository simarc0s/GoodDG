// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserProfileAdapter extends TypeAdapter<UserProfile> {
  @override
  final int typeId = 2;

  @override
  UserProfile read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserProfile(
      githubId: fields[0] as String,
      username: fields[1] as String,
      name: fields[2] as String?,
      avatarUrl: fields[3] as String?,
      highestLevel: fields[4] as int,
      quizScores: (fields[5] as Map?)?.cast<String, int>(),
      lastDailyQuizDate: fields[6] as DateTime?,
      totalPoints: fields[7] as int,
      achievements: (fields[8] as Map?)?.cast<String, bool>(),
    );
  }

  @override
  void write(BinaryWriter writer, UserProfile obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.githubId)
      ..writeByte(1)
      ..write(obj.username)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.avatarUrl)
      ..writeByte(4)
      ..write(obj.highestLevel)
      ..writeByte(5)
      ..write(obj.quizScores)
      ..writeByte(6)
      ..write(obj.lastDailyQuizDate)
      ..writeByte(7)
      ..write(obj.totalPoints)
      ..writeByte(8)
      ..write(obj.achievements);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserProfileAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
