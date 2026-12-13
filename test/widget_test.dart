import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_firestore/models/task.dart';

void main() {
  test('Task.fromDoc memetakan field Firestore dengan benar', () {
    final now = DateTime(2026, 12, 13, 18, 30);
    final task = Task.fromDoc('doc-1', {
      'title': 'Belajar Firestore',
      'isDone': true,
      'timestamp': Timestamp.fromDate(now),
    });

    expect(task.id, 'doc-1');
    expect(task.title, 'Belajar Firestore');
    expect(task.isDone, true);
    expect(task.timestamp, now);
  });

  test('Task.fromDoc memakai nilai default saat field kosong', () {
    final task = Task.fromDoc('doc-2', {});

    expect(task.id, 'doc-2');
    expect(task.title, '');
    expect(task.isDone, false);
    expect(task.timestamp, isNull);
  });
}
