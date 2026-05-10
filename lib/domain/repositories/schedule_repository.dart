import '../entities/schedule_entity.dart';

abstract class ScheduleRepository {
  Future<List<ScheduleEntity>> getSchedules(); // Read (List)
  Future<void> createSchedule(ScheduleEntity schedule); // Create
  Future<void> updateSchedule(int id, ScheduleEntity schedule); // Update
  Future<void> deleteSchedule(int id); // Delete
}