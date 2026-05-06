import 'package:catatuang_flutter/models/workspace_transaction_summary/workspace_transaction_summary.dart';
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
    final result = await Future.wait([
      pb.collection('workspaces').getFullList(),
      pb.collection('workspace_transaction_summary').getFullList(),
    ]);

    final records = result[0];
    final summary = result[1];

    final workspaces = records
        .map((r) => Workspace.fromJson(r.toJson()))
        .toList();

    for (var i = 0; i < workspaces.length; i++) {
      workspaces[i] = workspaces[i].copyWith(
        transactionSummary: WorkspaceTransactionSummary.fromJson(
          summary.where((s) => s.id == workspaces[i].id).first.toJson(),
        ),
      );
    }

    return workspaces;
  }
}
