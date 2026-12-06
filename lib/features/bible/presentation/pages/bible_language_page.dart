import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/base/page/base_page_bloc_state.dart';
import '../../../../gen/i18n/translations.g.dart';
import '../../../../shared/widgets/app_refresh_indicator.dart';
import '../bloc/bible_bloc.dart';
import '../bloc/bloc/bloc/bible_language_bloc.dart';

@RoutePage()
class BibleLanguagePage extends StatefulWidget {
  const BibleLanguagePage({super.key});
  @override
  State<BibleLanguagePage> createState() => _BibleLanguagePageState();
}

class _BibleLanguagePageState
    extends BasePageBlocState<BibleLanguagePage, BibleLanguageBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(Initpage());
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<BibleLanguageBloc, BibleLanguageState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text(t.setting.language)),
          body: SafeArea(
            child: AppSmartRefreshScrollView(
              enableLoadMore: state.isMorePage,
              onLoadMore: () async => bloc.add(Refreshpage(state.page )),
              onRefresh: () async {
                bloc.add(Refreshpage(1));
              },
              child: Container(
                child: Column(),
              ),
            ),
          ),
        );
      },
    );
  }
}
