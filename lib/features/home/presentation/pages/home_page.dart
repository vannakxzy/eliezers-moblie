import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moon_design/moon_design.dart';

import '../../../../core/constants/size_constant.dart';
import '../../../../gen/i18n/translations.g.dart';
import '../bloc/bloc.dart';
import '../../../../app/base/page/base_page_bloc_state.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends BasePageBlocState<HomePage, HomeBloc> {
  
  
  @override
  void initState() {
    super.initState();
    bloc.add(InitPage());
  }
  @override
  Widget buildPage(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Container(
              padding: EdgeInsets.all(kPadding),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(t.common.today.toUpperCase(),
                          style: context.moonTypography!.heading.text20),
                      MoonAvatar(
                        content: MoonButton.icon(
                          onTap: () {},
                          icon: Icon(MoonIcons.notifications_bell_24_regular),
                        ),
                      ),
                    ],
                  ),
                  Text("${state.isLoading}"),
                  state.isLoading
                      ? MoonLinearLoader()
                      : Row(
                          children: [
                            SizedBox(
                              width: 45,
                              height: MediaQuery.sizeOf(context).height / 3,
                              child: Column(
                                children: [
                                  Icon(MoonIcons.media_music_24_light),
                                  Expanded(
                                    child: Container(
                                      width: 2,
                                      color: context.moonColors!.beerus,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (state.bibleImagelist.isNotEmpty)
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.all(kPadding),
                                  height: MediaQuery.sizeOf(context).height / 3,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.circular(kRadius),
                                    image: DecorationImage(
                                      image: CachedNetworkImageProvider(
                                        state.bibleImagelist[0].image_url,
                                      ),
                                      fit: BoxFit.cover,
                                    ),
                                    border: Border.all(
                                        color: context.moonColors!.beerus),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(state.versOfDay),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
