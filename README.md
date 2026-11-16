# 하루 계획표 앱

학원 같은 고정 일정 사이에 하고 싶은 일을 배치하는 Android 앱 기획이다. 현재는 문서 준비 단계이며 실행 가능한 앱과 APK는 아직 없다.

- [제품 요구사항과 미결정 사항](PRD.md)
- [개발 지침](AGENTS.md)
- [기술 설계 제안](DESIGN.md)

## GitHub와 Codex Cloud 준비

이 폴더는 기존 CoMPaSS 프로젝트와 구분된 **별도 Git 저장소의 루트**다. GitHub 원격 저장소는 [DayPlannerApp](https://github.com/xIghtx/DayPlannerApp)이며, Codex Cloud 연결은 아직 하지 않았다.

다음 단계:

1. `PRD.md`의 미결정 사항과 `DESIGN.md`의 기술 구성을 검토한다.
2. Android Studio, Android SDK 및 호환 JDK를 준비하고 Android 프로젝트와 Gradle Wrapper를 생성한다.
3. Codex Cloud에서 해당 저장소를 연결하고 Android SDK와 JDK를 사용할 수 있도록 환경을 설정한다.
4. 빌드와 테스트를 검증하고 디버그 APK를 기기에서 설치해 확인한다.

실제 빌드 명령과 SDK 버전은 프로젝트 생성 및 환경 검증 후 기록한다.

이후 변경 사항을 올릴 때는 파일과 커밋 내용을 확인한 뒤 다음 명령을 사용한다. 아래 `README.md`는 추가할 파일의 예시다.

```powershell
git status --short
git add -- README.md
git diff --cached --check
git diff --cached --name-only
git commit -m "Describe the change"
git push -u origin main
```
