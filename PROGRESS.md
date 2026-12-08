# PROGRESS — WordAhead

## 현재 상태
- 1.1.6 (57) 심사 제출 완료(2026-12-09, 심사 대기). 1.1.5는 배포됨.
- 1.1.6: 배속 단일 저장소(WordAheadPlaybackRate)·프레임 스크립트로 일원화, 공유 확장은 확인 버튼 없이 즉시 저장 후 앱 열기.
- 기기에서 배속 유지·공유 즉시 추가 동작은 사용자 확인 필요(제출 전 미확인).

## 다음 할 일
- [ ] 심사 결과 확인 (App Store Connect › 앱 심사)
- [ ] 기기에서 배속 유지·공유 즉시 추가 확인 (ios/NativePlayer.swift, ios/ShareExtension/ShareViewController.swift)

## 주의사항 / 결정된 사항
- 공유 확장은 responder chain의 UIApplication.open으로 앱을 연다. iOS가 막으면 앱 진입 시 pendingYouTubeURL로 처리됨.
- Xcode-Internal 경로 없음: 기본 xcode-select로 빌드.
- 앱 버전은 ios/Info.plist의 CFBundleShortVersionString 직접 수정(앱 타깃에 MARKETING_VERSION 없음), 확장은 pbxproj MARKETING_VERSION.
- pbxproj는 읽기 차단됨: 타깃·버전 변경은 ruby xcodeproj gem으로. 업로드는 xcodebuild -exportArchive(destination upload).
- APP_SUBMISSION_INFO.md에 WordAhead 행 없음: 처리방침은 outinletter.github.io/wordahead/privacy.html 사용.

## 최근 세션 로그
- 2026-12-09 — 1.1.6 (57) 업로드·심사 제출(영상 없이) / 심사 결과 대기
- 2026-12-09 — 배속 단일화, 공유 확장 즉시 추가, 기기 설치, 커밋·푸시 / 업데이트 제출 남음
- 2026-11-26 — 매니페스트 보완, 1.1.5 (56) 업로드·심사 제출 / 커밋·심사 결과 대기
- 2026-11-26 — 공유 즉시 앱 열기, 읽은 위치 기억, 타임스탬프 탭/길게 누르기 / 기기 확인 남음
