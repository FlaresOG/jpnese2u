import 'package:cupertino_ui/cupertino_ui.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: .symmetric(vertical: 20),
        child: CupertinoActivityIndicator(),
      ),
    );
  }
}
