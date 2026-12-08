# PROGRESS — WordAhead

## 현재 상태
- 1.1.5 (56) 심사 제출 완료(2026-11-26, 심사 대기 중). 자동 출시 설정.
- 1.1.5 기능: 공유 시 앱 바로 열기, 오프라인 자막 읽은 위치 기억, 타임스탬프 탭=이동/길게=저장·복사.
- 배속: 단일 저장소(WordAheadPlaybackRate)·프레임 스크립트로 일원화. 공유 확장은 확인 화면·버튼 없이 즉시 저장 후 앱 열기. 기기 설치함(동작 확인 필요).
- 이 변경은 1.1.5 (56) 이후 코드라 새 빌드(업데이트 신청) 필요.

## 다음 할 일
- [ ] 기기에서 배속 유지·공유 즉시 추가 확인 (ios/NativePlayer.swift, ios/ShareExtension/ShareViewController.swift)
- [ ] 새 빌드 업로드·업데이트 심사 제출 (1.1.5 심사 중이라 방식 결정 필요)
- [ ] 심사 결과 확인 (App Store Connect › 앱 심사)

## 주의사항 / 결정된 사항
- 공유 확장은 responder chain의 UIApplication.open으로 앱을 연다. iOS가 막으면 앱 진입 시 pendingYouTubeURL로 처리됨.
- Xcode-Internal 경로 없음: 기본 xcode-select로 빌드.
- pbxproj는 읽기 차단됨: 타깃·버전 변경은 ruby xcodeproj gem으로. 업로드는 xcodebuild -exportArchive(destination upload).
- APP_SUBMISSION_INFO.md에 WordAhead 행 없음: 처리방침은 outinletter.github.io/wordahead/privacy.html 사용.

## 최근 세션 로그
- 2026-12-09 — 배속 단일화, 공유 확장 즉시 추가, 기기 설치, 커밋·푸시 / 업데이트 제출 남음
- 2026-11-26 — 매니페스트 보완, 1.1.5 (56) 업로드·심사 제출 / 커밋·심사 결과 대기
- 2026-11-26 — 공유 즉시 앱 열기, 읽은 위치 기억, 타임스탬프 탭/길게 누르기 / 기기 확인 남음
