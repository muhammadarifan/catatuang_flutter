import 'package:pocketbase/pocketbase.dart';
import 'package:catatuang_flutter/models/workspace/workspace.dart';

class WorkspaceRepository {
  final PocketBase pb;

  WorkspaceRepository(this.pb);

  Future<Workspace> create(Workspace workspace) async {
    final data = workspace.toJson();
    final record = await pb.collection('workspaces').create(body: data);
    return Workspace.fromJson(record.toJson());
  }

  Future<Workspace> update(String id, Workspace workspace) async {
    final data = workspace.toJson();
    final record = await pb.collection('workspaces').update(id, body: data);
    return Workspace.fromJson(record.toJson());
  }

  Future<void> delete(String id) async {
    await pb.collection('workspaces').delete(id);
  }

  Future<List<Workspace>> getAll() async {
    final records = await pb.collection('workspaces').getFullList();
    return records.map((r) => Workspace.fromJson(r.toJson())).toList();
  }
}