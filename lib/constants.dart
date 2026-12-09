import 'package:flutter/material.dart';
import 'package:flutter_custom_tabs/flutter_custom_tabs.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart' as UrlLauncher;

import 'generated/assets.dart';

// Colors
const Color kPrimaryColor = Color(0xffC0392B);

// Social Media
const kSocialIcons = [
  FontAwesomeIcons.github,
  FontAwesomeIcons.linkedin,
];

const kSocialLinks = [
  "https://github.com/code-bross",
  "https://www.linkedin.com/in/%EC%98%81%EA%B8%B8-%EA%B0%95-833621187"
];

// URL Launcher
void launchURL(BuildContext context, String _url) async =>
    await UrlLauncher.canLaunch(_url)
        ? await _launchURL(context, _url)
        : throw 'Could not launch $_url';

Future<void> _launchURL(BuildContext context, url) async {
  final theme = Theme.of(context);
  final mediaQuery = MediaQuery.of(context);    
  try {
    await launchUrl(
      Uri.parse(url),
      customTabsOptions: CustomTabsOptions.partial(
        configuration: PartialCustomTabsConfiguration.adaptiveSheet(
          initialHeight: mediaQuery.size.height * 0.7,
          initialWidth: mediaQuery.size.width * 0.4,
          activitySideSheetMaximizationEnabled: true,
          activitySideSheetDecorationType:
              CustomTabsActivitySideSheetDecorationType.shadow,
          activitySideSheetRoundedCornersPosition:
              CustomTabsActivitySideSheetRoundedCornersPosition.top,
          cornerRadius: 16,
        ),
        colorSchemes: CustomTabsColorSchemes.defaults(
          toolbarColor: theme.colorScheme.surface,
        ),
      ),
      safariVCOptions: SafariViewControllerOptions.pageSheet(
        configuration: const SheetPresentationControllerConfiguration(
          detents: {
            SheetPresentationControllerDetent.large,
            SheetPresentationControllerDetent.medium,
          },
          prefersScrollingExpandsWhenScrolledToEdge: true,
          prefersGrabberVisible: true,
          prefersEdgeAttachedInCompactHeight: true,
        ),
        preferredBarTintColor: theme.colorScheme.surface,
        preferredControlTintColor: theme.colorScheme.onSurface,
        dismissButtonStyle: SafariViewControllerDismissButtonStyle.close,
      ),
    );
  } catch (e) {
    // An exception is thrown if browser app is not installed on Android device.
    debugPrint(e.toString());
  }
}

// Community
final kCommunityLogo = [];

final kCommunityLinks = [
  "https://www.comsats.edu.pk/",
  "https://web.facebook.com/FlutterIslamabadPakistan/",
  "https://dsc.community.dev/comsats-university-islamabad/"
];

// Tools & Tech
final kTools = [
  "Kotlin",
  "Java",
  "Flutter",
  "Dart",
  "JavaScript",
  "Swift",
];

// services
final kServicesIcons = [
  "assets/services/app.png",
  "assets/services/ui.png",
  "assets/services/rapid.png",
  "assets/services/blog.png",
  "assets/services/open.png",
];

final kServicesTitles = [
  "Android App Development",
  "Cross Platform Development",
  "Rapid Prototyping",
  "UI/UX Designing",
  "Open Source - GitHub",
];

// final kServicesDescriptions = [
//   "For now, I can only develop Android Apps using Flutter, that's because I don't own a MacBook right now so can't test or debug apps for iOS. Hopefully this missing piece will be filled soon :)",
//   "Although I'm mainly a flutter developer but I do care about the UI/UX for my client. Hence, I also do UI designing for applications. So, feel free to ask me for getting you UI/UX for your apps",
//   "Having a startup idea? Or maybe just want a prototype for your clients? With Flutter I can get you basic version of your app in no time and you are good to go for your project in future.",
//   "I have been writing technical blogs on Medium for over a year now. So, I can get you technical blogs with awesome header images with interesting topics.\nMy Medium profile @mhamzadev",
//   "Working as open source contributor on GitHub with 200+ stars and numerous forks on various projects liked and shared by other developers.\nMy GitHub Profile @mhmzdev",
// ];

final kServicesDescriptions = [
  "Android app development \n- Kotlin\n- MVVM\n- REST APIs\n- Retrofits\n- RxJava\n- Coroutines\n- DI",
  "Cross platform development via Flutter\n- Android\n- iOS\n- Desktop\n- Web",
  "Rapid Prototype via Flutter\n- Working MVP\n- Quick & Working prototype",
  "Technical Blog writing\n- Medium blogs\n- Soothing header images\n- SEO friendly\n- Researched topics and more..!",
  "Open source GitHub Projects\n- Awesome README.md\n- Well documented\n- Header images and more...!",
];

final kServicesLinks = [
  "https://www.fiverr.com/hamza6shakeel/be-your-mobile-app-developer-via-flutter",
  "https://www.fiverr.com/hamza6shakeel/get-you-modern-ui-design-using-adobe-xd",
  "https://www.fiverr.com/hamza6shakeel/be-your-mobile-app-developer-via-flutter",
  "https://mhamzadev.medium.com",
  "https://github.com/mhmzdev"
];

// projects
final kProjectsBanner = [
  "assets/projects/medkitB.png",
  "assets/projects/quranB.png",
  "assets/projects/hereiamB.png",
  "assets/projects/covidB.png",
];

final kProjectsIcons = [
  "assets/projects/medkit.png",
  "assets/projects/quran.png",
  "assets/projects/hereiam.png",
  "assets/projects/covid.png",
  "assets/projects/messenger.png",
  "assets/projects/flutter.png",
  "assets/projects/earbender.png",
  "assets/projects/java.png",
  "assets/projects/android.png",
  "assets/services/open.png",
];

final kProjectsTitles = [
  "MedKit",
  "The Holy Qur'an",
  "Here I Am",
  "COVID-19",
  "Messenger Chat Head UI",
  "flutter.dev - Flutter Web",
  "Earbender",
  "File Transfer Protocol",
  "My Order",
  "Hidev",
];

final kProjectsDescriptions = [
  "A Phramacy app developed using Flutter powered with Firebase as database with Doctor and Patient panels.",
  "Application of Holy book of Muslims, Al-Qur'an. Developed using Flutter. Powered with live RestAPI given in README.md",
  "Here I am is an Alert app that Sends alert SMS holding your location (Address and Google Maps) to your loved ones.",
  "A live trakcer for COVID19 stats across the Globe and my Home country Pakistan. It uses APIs so the data is live.",
  "Tried to clone the famous Chat Heads by Facebook Messenger using Flutter. Its basically in-app not exactly like the original chat head.",
  "Flutter Official Site clone using Flutter Web. Try the live site here. For the time being its not responsive fully so there might be responsiveness issues.",
  "A concept of Music App developed using Flutter. Having functionality of playing Audio.",
  "A simple GUI based Java application that sends file from Client to Server but not the other way around.",
  "A concept app for self-services at various restaurants now a days. More like a Restaurant Ordering System.",
  "Its my end semester project. The whole design I developed here is an inspiration from my favortie Flutter Developer Marcin Szałek and his blog Fidev."
];

final kProjectsLinks = [
  "https://github.com/mhmzdev/MedKit-Pharmacy-App-Using-Flutter",
  "https://github.com/mhmzdev/The_Holy_Quran_App",
  "https://github.com/mhmzdev/Here-I-Am-Alert-App",
  "https://github.com/mhmzdev/Covid19-Tracker-App",
  "https://github.com/mhmzdev/Messenger-Chat-Head-Flutter-UI",
  "https://github.com/mhmzdev/flutter.dev-Flutter-Web-Clone",
  "https://github.com/mhmzdev/Earbender_Music_App",
  "https://github.com/mhmzdev/FTP_GUI_Java",
  "https://github.com/mhmzdev/My-Order-Resturant-Ordering-System",
  "https://github.com/mhmzdev/Hidev_Web",
];

// Contact
final kContactIcons = [
  Icons.home,
  Icons.phone,
  Icons.mail,
];

final kContactTitles = [
  "Location",
  "Phone",
  "Email",
];

final kContactDetails = [
  "Seoul, Korea",
  "-",
  "rkd2468@icloud.com"
];

final host = PortfolioHost(
    '강영길',
    'z3r0ad',
    '-',
    'rkd2468@icloud.com',
    ['Android Engineer (Main)', 'Mobile Client Engineer', 'Backend Engineer'],
    'https://github.com/code-bross',
    'https://www.linkedin.com/in/%EC%98%81%EA%B8%B8-%EA%B0%95-833621187',
    'assets/assets/resume/resume.pdf',
    'https://code-bross.github.io/portfolio/assets/assets/resume/resume.pdf',
    'Mobile client developer \nBackend developer \n(android, flutter, python)',
    '• 누적 다운로드 1,000만 이상의 대규모 MTS(한국투자증권) 개발 및 유지보수 경험\n• Kasa, 베트남/인도네시아 MTS 등 0에서 1을 만드는 신규 서비스 런칭 4회 이상\n• MVI, Clean Architecture, Multi-module 설계를 통한 확장성 있는 아키텍처 구축 선호\n• CI/CD 자동화 및 UI Test 도입을 통해 개발 프로세스 효율화를 지향하는 엔지니어\n\n새로운 아이디어를 도출해내고 실현하는 것을 좋아하며,\n주어진 일을 빠르고 효율적으로 처리하는 것을 목표로 합니다.\n현재는 개발자로서 더 성장할 수 있는 방법을 고민 중이며,\n일을 효율적으로 하는 방법, 더 나은 방향으로 커뮤니케이션하는 방법 등에 관심이 많습니다.');

class PortfolioHost {
  final String name;
  final String nickName;
  final String phone;
  final String email;
  final List<String> positions;
  final String githubUrl;
  final String linkedInUrl;
  final String resumePath;
  final String resumeUrl;
  final String aboutMeTitle;
  final String aboutMeDescription;

  const PortfolioHost(
      this.name,
      this.nickName,
      this.phone,
      this.email,
      this.positions,
      this.githubUrl,
      this.linkedInUrl,
      this.resumePath,
      this.resumeUrl,
      this.aboutMeTitle,
      this.aboutMeDescription);
}

var serviceSections = [
  ServiceSectionModel(
      'Android App Development',
      'Android app development \n- Kotlin\n- MVVM\n- REST APIs\n- Retrofits\n- RxJava\n- Coroutines\n- DI',
      'assets/services/app.png',
      ''),
  ServiceSectionModel(
      'Cross Platform Development',
      'Cross platform development via Flutter\n- Android\n- iOS\n- Desktop\n- Web',
      'assets/services/ui.png',
      ''),
  ServiceSectionModel(
      'Backend Development',
      'Backend platform development via Python\n- FastApi\n- Web\n- Swagger',
      'assets/services/api.png',
      ''),
  ServiceSectionModel(
      'CI/CD',
      'CI/CD\n- GithubActions\n- Teamcity\n- Jenkins\n- Gitlab\n- Fastlane\n- FirebaseDistribution\n- GooglePlay\n- Testflight\n -ArgoCD\n -GitOps',
      'assets/services/github_action.png',
      ''),
  ServiceSectionModel(
      'Tools',
      'Tools\n- Jira\n- Github\n- Gitlab\n- GoogleWorkspace\n- Firebase\n- Slack',
      'assets/services/rapid.png',
      ''),
  ServiceSectionModel(
      'WorkStyle',
      'WorkStyle\n- Agile\n- Sprint\n- Kanban\n- CodeReview\n- New Technology\n- Peer2Peer',
      'assets/services/work.png',
      '')
];

class ServiceSectionModel {
  final String title;
  final String description;
  final String icon;
  final String link;

  const ServiceSectionModel(this.title, this.description, this.icon, this.link);
}

var projects = [
  ProjectModel(
      '한국투자증권 MTS',
      '한투 - 한국투자증권,주식,MTS,증권,주식어플,해외주식',
      Assets.projectsLogoKIS,
      'https://play.google.com/store/apps/details?id=com.truefriend.neosmartarenewal',
      'assets/projects/previews/kis.webp',
      "주요업무 : 국내 MTS 신규 기능 개발 및 유지보수\n> GitLab CI/CD 자동화 배포 프로세스 구축으로 빌드·배포 소요시간 30% 단축 (Firebase Distribution, GitLab Release, Play Store Upload)\n> JUnit Test, Android Instrument UI Test 개발\n> Version Catalog, Multi-Module, Multi-Flavor 적용 및 Jetpack Compose 도입\n> 홈 보유, 국내 현재가 개편, 국내/해외탭 개편, 배당 내역 개편, 그때판 주식, 내 종목 커뮤니티, 공공 마이데이터 연동 구현\n> 실시간 시세 LiveData → StateFlow 마이그레이션으로 메인 스레드 부하 해소 및 저사양 기기 렌더링 성능 개선\n> Retrofit Interceptor 인증 체계 구축 및 화면 이동 Argument Encoder/Decoder 템플릿화\n> Web ↔ Native, Legacy Socket ↔ Web, Formde ↔ Native 하이브리드 인터페이스 규격 정의 및 구현",
      [
        Assets.KIS1,
        Assets.KIS2,
        Assets.KIS3,
        Assets.KIS4,
        Assets.KIS5,
        Assets.KIS6,
        Assets.KIS7,
      ]),
  ProjectModel(
      'iKISI',
      '한국투자증권 인도네시아 MTS - iKISI',
      Assets.projectsLogoiKISI,
      'https://play.google.com/store/apps/details?id=com.koreainvestment.indonesia',
      'assets/projects/previews/ikisi.webp',
      "주요업무 : 인도네시아 현지 MTS 신규 플랫폼 개발 및 유지보수\n> 인도네시아 현지 MTS 신규 플랫폼 개발 및 런칭\n> JUnit Test, Android Instrument UI Test 개발\n> GitHub Actions 기반 CI/CD 구축 (SonarQube, Firebase Distribution, GitHub Release, Play Store Upload)\n> MVI Pattern 기반 Clean Architecture 및 Multi-Module, Room Local Database 설계\n> Compose Navigation Component 기반 화면 이동 설계 및 허가된 스토어 설치 검증 구현\n> 워치리스트, 종목 상세, 검색, 종목 데이터 Sync, 실시간 시세 개발\n> Legacy MTS 분석용 로깅 제공 및 원천 데이터 분석\n> Room 일관 파이프라인으로 실시간 거래 트랜잭션 상하 페이징·실시간 데이터 싱크 유지\n> ByPass API String DTO 대응을 위한 value class 기반 Serializer 분기 파싱 구현",
      [
        Assets.iKISI1,
        Assets.iKISI2,
        Assets.iKISI3,
        Assets.iKISI4,
        Assets.iKISI5,
        Assets.iKISI6,
        Assets.iKISI7,
        Assets.iKISI8,
      ]),
  ProjectModel(
      'iKIS',
      '한국투자증권 베트남 MTS - iKIS',
      Assets.projectsLogoiKIS,
      'https://play.google.com/store/apps/details?id=com.koreainvestment.vietnam',
      'assets/projects/previews/ikis.webp',
      "주요업무 : 베트남 현지 MTS 신규 플랫폼 개발 및 유지보수\n> 베트남 현지 MTS 신규 플랫폼 개발 및 런칭\n> JUnit Test, Android Instrument UI Test 개발\n> GitHub Actions 기반 CI/CD 구축 (SonarQube, Firebase Distribution, GitHub Release, Play Store Upload)\n> MVI Pattern 기반 Clean Architecture 및 Multi-Module, Room Local Database 설계\n> Compose Navigation Component 기반 화면 이동 설계 및 허가된 스토어 설치 검증 구현\n> 워치리스트, 종목 상세, 검색, 종목 데이터 Sync, 실시간 시세 개발\n> Redash 구축을 통한 Funnel 분석 및 지표 대시보드 구성\n> Room 일관 파이프라인으로 실시간 거래 트랜잭션 상하 페이징·실시간 데이터 싱크 유지",
      [
        Assets.iKIS1,
        Assets.iKIS2,
        Assets.iKIS3,
        Assets.iKIS4,
        Assets.iKIS5,
        Assets.iKIS6,
        Assets.iKIS7
      ]),
  ProjectModel(
      'Kasa',
      '처음 만나는 건물재테크, 카사 - Kasa',
      Assets.projectsLogoKasa,
      'https://play.google.com/store/apps/details?id=network.kasa.exchange',
      'assets/projects/previews/kasa.webp',
      "주요업무 : Kasa 앱 신규 개발 및 유지보수\n> 국내 최초 부동산 토큰화 투자 플랫폼(프롭테크 샌드박스) 개발 및 런칭\n> JUnit Test, Android Instrument UI Test 개발\n> A/B Test를 위한 Firebase Analytics & RemoteConfig 설계, User Segment 분류 및 커스텀 In-App Message 개발\n> TeamCity 기반 iOS/Android CI/CD 구축 (SonarQube, Firebase Distribution, GitHub Release)\n> Navigation Component 기반 화면 이동 설계 및 Custom Navigator로 include 상호참조 StackOverflow 해결\n> 하나은행 계좌 생성·연결, 거래·공시지가 추이 차트, 카카오·네이버 인증서 기반 수익자총회 투표 기능 개발\n> ContentObserver 기반 무권한 스크린샷 탐지 및 Multi Lifecycle Owner 커스텀 ViewModel 구현\n> Client Chapter Leader로서 iOS 엔지니어 인력 관리",
      [
        Assets.kasaBgKasa1,
        Assets.kasaBgKasa2,
        Assets.kasaBgKasa3,
        Assets.kasaBgKasa4,
        Assets.kasaBgKasa5,
        Assets.kasaBgKasa6,
      ]),
  ProjectModel(
      'AlyacM',
      '모바일 그린라이프 - 알약M',
      Assets.projectsLogoAlyacm,
      'https://play.google.com/store/apps/details?id=com.estsoft.alyac',
      'assets/projects/previews/alyacm.webp',
      "주요업무 : 알약M v1/v2 앱 신규 개발 및 유지보수\n> 알약M 1.x → 2.x 마이그레이션 및 Kotlin 도입(약 30%), 리팩토링을 통한 앱 크래시율 9.5%p 개선(안정성 99.5% 달성)\n> 앱 내 멀티 광고 SDK 연동 엔진 및 광고 모듈 개발\n> Appium 기반 자동화 테스트 및 타 엔진 샘플 검사 모듈 개발\n> CI/CD 구축, 글로벌 서비스화 및 카카오톡 파일 정리 등 신규 기능 개발\n> 구글 전화·SMS 권한 강화 정책 대응: 알림 접근 권한 기반 URL 분석으로 스미싱 탐지 기능 유지\n> 프로세스 탐지 주기적 폴링으로 인한 배터리 과다 소비 이슈를 FileObserver 기반 변경 감지 방식으로 개선",
      [
        Assets.alyacmAlyacm1,
        Assets.alyacmAlyacm2,
        Assets.alyacmAlyacm3,
        Assets.alyacmAlyacm4,
        Assets.alyacmAlyacm5,
        Assets.alyacmAlyacm6,
        Assets.alyacmAlyacm7,
        Assets.alyacmAlyacm8,
      ]),
];

class ProjectModel {
  final String title;
  final String subTitle;
  final String icon;
  final String link;
  final String backgroundImage;
  final String description;
  final List<String> storeImages;

  const ProjectModel(this.title, this.subTitle, this.icon, this.link,
      this.backgroundImage, this.description, this.storeImages);
}

class SkillModel {
  final String skill;
  final int percentage;

  SkillModel({
    required this.skill,
    required this.percentage,
  });
}

List<SkillModel> skills = [
  SkillModel(skill: 'ReactiveX', percentage: 90),
  SkillModel(skill: 'Coroutine', percentage: 85),
  SkillModel(skill: 'Junit-Test', percentage: 80),
  SkillModel(skill: 'Espresso', percentage: 80),
  SkillModel(skill: 'Robolectric', percentage: 80),
  SkillModel(skill: 'Mockito', percentage: 80),
  SkillModel(skill: 'Appium', percentage: 75),
];
