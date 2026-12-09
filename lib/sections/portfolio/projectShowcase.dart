import 'package:flutter/material.dart';
import 'package:folio/constants.dart';
import 'package:folio/provider/themeProvider.dart';
import 'package:folio/provider/themeStyles.dart';
import 'package:folio/widget/projectCard.dart';
import 'package:provider/provider.dart';

class ProjectShowcase extends StatelessWidget {
  const ProjectShowcase({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lightTheme = context.watch<ThemeProvider>().lightTheme;
    final palette = AppPalette.of(lightTheme);

    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth < 600 ? 20.0 : 40.0;
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 72,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: LayoutBuilder(
                builder: (context, contentConstraints) {
                  final width = contentConstraints.maxWidth;
                  final columns = width >= 1080 ? 3 : (width >= 640 ? 2 : 1);
                  const gap = 24.0;
                  final cardWidth = (width - gap * (columns - 1)) / columns;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "SELECTED WORK",
                        style: montserratStyle(
                          color: palette.accent,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "주요 프로젝트",
                        style: montserratStyle(
                          color: palette.foreground,
                          fontSize: width < 600 ? 30 : 40,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.8,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        "개발과 운영에 참여한 모바일 서비스를 소개합니다.",
                        style: montserratStyle(
                          color: palette.secondary,
                          fontSize: 16,
                          height: 1.65,
                        ),
                      ),
                      const SizedBox(height: 36),
                      Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: [
                          for (final project in projects)
                            ProjectCard.showcase(
                              projectModel: project,
                              cardWidth: cardWidth,
                            ),
                        ],
                      ),
                      const SizedBox(height: 36),
                      OutlinedButton.icon(
                        onPressed: () => launchURL(context, host.githubUrl),
                        icon: const Icon(Icons.open_in_new, size: 18),
                        label: const Text("GitHub에서 더 보기"),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: palette.foreground,
                          backgroundColor: palette.surface,
                          side: BorderSide(color: palette.border),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 18,
                          ),
                          textStyle: montserratStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
