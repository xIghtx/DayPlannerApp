# Day Planner

학생이 학교와 학원 사이에 숙제와 할 일을 배치하고, 집중한 시간과 끝낸 분량을 기록하는 오프라인 하루 계획표입니다.

## 실행

- Android 8.0 이상에서는 제출용 `DayPlanner.apk`를 설치합니다. APK는 로컬 테스트 키로 서명했습니다.
- PC에서는 [demo/index.html](demo/index.html)을 Chrome에서 열어 같은 화면을 사용할 수 있습니다.

## 시연 순서

1. 처음 열면 학습 속도와 집중 시간 설문을 저장합니다. 답변은 초기 예상 소요 시간과 휴식 간격에 반영됩니다.
2. **예시 불러오기**로 하루 계획을 열거나 계획 가능 시간, 고정 일정, 할 일을 직접 입력합니다. 할 일마다 과목, 단원, 작업 종류, 분량과 단위, 마감일을 입력하고 몰아서 할지 나눠 할지 선택할 수 있습니다.
3. 타임라인에서 배치된 일과 미배치 사유를 확인합니다. 날짜를 바꾸면 해당 날짜의 계획과 기록을 확인할 수 있습니다.
4. **타이머 시작**으로 작업 시간을 잽니다. **일시정지**는 집중 중단으로 기록됩니다. 시간이 끝나면 끝낸 분량을 입력하고 이어서 할지 정합니다. 분량을 추가하거나 고정 일정을 넣으면 남은 계획이 다시 계산됩니다.
5. 고정 일정에 도착하면 **시작 기록**으로 실제 시작 시각을 남깁니다. 앱을 다시 열면 입력과 기록이 복원됩니다.

## 빌드

Android SDK Platform 35, Build Tools 35.0.0, JDK 17이 필요합니다. [Android SDK 도구](https://developer.android.com/tools) · [OpenJDK 17](https://learn.microsoft.com/en-us/java/openjdk/download)

```powershell
./android/build.ps1 -SdkRoot 'C:/Android/sdk' -JdkRoot 'C:/Java/jdk-17' -BuildDir './build-apk'
```

`build-apk/DayPlanner.apk`가 생성됩니다. 앱 화면은 `demo/index.html`에서 관리하며, 빌드에서 같은 파일을 APK에 포함합니다.

검증은 규칙 기반 배치 테스트, Chrome 360×640 기능 테스트, `apksigner verify` 및 `aapt2 dump badging`으로 수행했습니다. Android 실기기 설치 검증에는 연결된 기기가 필요합니다.
