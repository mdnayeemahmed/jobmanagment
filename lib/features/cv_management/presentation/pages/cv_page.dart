import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobmanagment/core/utils/extension.dart';
import 'package:jobmanagment/core/widgets/common.dart';
import 'package:jobmanagment/core/widgets/paged_list.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/cv_management/presentation/bloc/cv_bloc.dart';
import 'package:jobmanagment/features/cv_management/presentation/widgets/cv_feedback.dart';
import 'package:material_ui/material_ui.dart';

class CvPage extends StatefulWidget {
  const CvPage({super.key});

  @override
  State<CvPage> createState() => _CvPageState();
}

class _CvPageState extends State<CvPage> {
  late final CvBloc _bloc = context.read<CvBloc>();

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    final uid = context.read<AuthBloc>().state.user?.uid;
    if (uid != null) _bloc.add(CvEvent.loadRequested(uid));
  }

  Future<void> _delete(Cv cv) async {
    final l = context.l10n;
    final yes = await confirm(context, title: l.deleteCvTitle, message: l.deleteCvMessage, action: l.delete);
    if (yes) _bloc.add(CvEvent.deleteRequested(cv));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return CvFeedback(
      child: BlocBuilder<CvBloc, CvState>(
        builder: (context, state) => Scaffold(
          appBar: AppBar(
            title: Text(l.myCvs),
            bottom: state.busy
                ? const PreferredSize(preferredSize: Size.fromHeight(4), child: LinearProgressIndicator())
                : null,
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: state.busy ? null : () => _bloc.add(const CvEvent.uploadRequested()),
            icon: const Icon(Icons.upload_file),
            label: Text(l.uploadCv),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: InfoRow(icon: Icons.info_outline, text: l.cvRules),
              ),
              Expanded(
                child: PagedList<Cv>(
                  status: state.status,
                  items: state.cvs,
                  failure: state.failure,
                  emptyMessage: l.noCvs,
                  emptyIcon: Icons.description_outlined,
                  onRefresh: _load,
                  itemBuilder: (_, cv) => Card(
                    child: ListTile(
                      leading: const Icon(Icons.description_outlined),
                      title: Text(cv.fileName, maxLines: 2, overflow: TextOverflow.ellipsis),
                      subtitle: Text(l.cvMeta(cv.version, context.number((cv.sizeBytes / 1024).ceil()))),
                      trailing: PopupMenuButton<VoidCallback>(
                        enabled: !state.busy,
                        onSelected: (run) => run(),
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: () => _bloc.add(
                              CvEvent.downloadRequested(storagePath: cv.storagePath, fileName: cv.fileName),
                            ),
                            child: Text(l.download),
                          ),
                          PopupMenuItem(
                            value: () => _bloc.add(CvEvent.uploadRequested(replacing: cv)),
                            child: Text(l.replace),
                          ),
                          PopupMenuItem(value: () => _delete(cv), child: Text(l.delete)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
