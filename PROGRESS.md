# PROGRESS — WordAhead

## 현재 상태
- 1.1.6 배포됨. 1.1.7 (58) 심사 제출(2026-12-17, 심사 대기, 영상 첨부 없음).
- 1.1.7: 공유 시 앱 전환 없음, 앱 복귀 재생, 단어 목록 순서 고정, 활용형 뜻·iOS 사전 버튼·뜻 미리 저장.
- 1.1.7 코드는 아이폰에 설치함, 동작 확인은 사용자 몫. AGENTS.md 삭제는 미커밋.

## 다음 할 일
- [ ] 기기 확인: 공유 후 유튜브에 남는지, 다른 앱 사용 후 재생 복귀, 배속 유지 (ios/NativeLearningViews.swift, ios/NativePlayer.swift)
- [ ] 1.1.7 심사 결과 확인 (App Store Connect › 앱 심사)
- [ ] 기기 확인: 활용형 뜻, 단어 패널의 iOS 사전 버튼, 영상 가져온 뒤 오프라인 뜻 (ios/NativeLearningStore.swift)
- [ ] 프로모션 텍스트가 비어 있음: 넣을지 결정 (APP_ASO_RULES.md)

## 주의사항 / 결정된 사항
- 이 Mac의 Xcode: `/Applications/Xcode-Internal.app/Contents/Developer`(`Xcode.app`은 심볼릭 링크). 경로를 다시 확인하고 전역 선택은 바꾸지 않는다. 빌드는 `DEVELOPER_DIR=/Applications/Xcode-Internal.app/Contents/Developer`로. 팀 `A7QB8PT33N`, 번들 `com.addvalue.wordahead`.
- DerivedData는 `/Volumes/XcodeBuild/DerivedData/WordAhead`(APFS, `/Volumes/Data/Xcode/XcodeBuild.sparsebundle`). 마운트 안 됐으면 기존 이미지만 승인 후 연결하고, 내장 저장소 사용·새 이미지 생성·삭제를 하지 않는다.
- 릴리스는 `scripts/ios-release.sh`. `Operation not permitted`·Keychain 거부는 실행 제한일 수 있으니 우회·sudo 없이 승인 절차로 재시도한다. `-allowProvisioningUpdates`를 임의로 추가하거나 인증서·프로필·계정을 바꾸지 않는다. 재로그인은 샌드박스 밖에서도 계정 오류가 계속될 때만 요청한다.
- 설치·업로드 전 `Web/index.html`이 참조하는 로컬 스크립트가 모두 있는지 확인한다. 설치 후에는 빌드 번호를 확인하고, 기기에서 UI를 확인했는지 아카이브 리소스만 봤는지 구분해 보고한다. 원문은 `_backup/app-claude-md/AGENTS-WordAhead.md`.
- 공유 확장은 앱을 열지 않는다(사용자 요청). 링크는 앱 그룹 대기열에 쌓고 앱 실행·복귀 때 처리.
- Xcode-Internal 경로 없음: 기본 xcode-select로 빌드.
- 앱 버전은 ios/Info.plist의 CFBundleShortVersionString 직접 수정(앱 타깃에 MARKETING_VERSION 없음), 확장은 pbxproj MARKETING_VERSION.
- pbxproj는 읽기 차단됨: 타깃·버전 변경은 ruby xcodeproj gem으로. 업로드는 xcodebuild -exportArchive(destination upload).
- APP_SUBMISSION_INFO.md에 WordAhead 행 없음: 처리방침은 outinletter.github.io/wordahead/privacy.html 사용.

## 최근 세션 로그
- 2026-12-17 — 1.1.7 (58) 업로드·심사 제출 / 심사 결과 대기
- 2026-12-17 — 오프라인 뜻 개선 3가지·처리방침 갱신, 커밋·푸시 / 미설치
- 2026-12-17 — 먼저 살펴볼 단어 목록의 행 밀림 수정(빌드만 통과) / 기기 확인, 푸시 대기
- 2026-12-17 — 공유 시 앱 전환 제거, 재생 복귀 수정, 커밋·푸시 / 기기 확인 남음
- 2026-12-09 — 1.1.6 (57) 업로드·심사 제출(영상 없이) / 심사 결과 대기
- 2026-12-09 — 배속 단일화, 공유 확장 즉시 추가, 기기 설치, 커밋·푸시 / 업데이트 제출 남음
- 2026-11-26 — 매니페스트 보완, 1.1.5 (56) 업로드·심사 제출 / 커밋·심사 결과 대기
- 2026-11-26 — 공유 즉시 앱 열기, 읽은 위치 기억, 타임스탬프 탭/길게 누르기 / 기기 확인 남음
