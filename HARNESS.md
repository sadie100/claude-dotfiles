# Claude Code Harness 구성 현황

<!-- harness-sync-fingerprint: 381c591e728c2f053cf59620abf363d005bc906b6afe0c37f37b617c95b2be9c -->

이 레포지토리에 설치된 Claude Code 설정(스킬, 플러그인, 훅, MCP 등)을 정리한 문서입니다.

> 플러그인 / 스킬 / 훅 섹션은 `scripts/harness-sync/harness-sync.mjs`가 자동으로 갱신합니다.
> 마커(`<!-- AUTO:BEGIN ... -->` / `<!-- AUTO:END ... -->`) 사이는 직접 수정하지 마세요.
> 모델·권한 정보는 [`settings.json`](settings.json)에서 직접 확인하세요.

---

## 플러그인 (Enabled Plugins)

<!-- AUTO:BEGIN plugins -->

### Official Plugins (`claude-plugins-official`)

| 플러그인               | 상태      | 설명                                                   |
| ---------------------- | --------- | ------------------------------------------------------ |
| `context7`             | ✅ 활성   | 라이브러리/프레임워크 최신 문서 조회                   |
| `code-simplifier`      | ✅ 활성   | 코드 단순화 및 리팩토링                                |
| `code-review`          | ✅ 활성   | PR 코드 리뷰                                           |
| `feature-dev`          | ✅ 활성   | 코드베이스 분석 기반 기능 개발 가이드                  |
| `frontend-design`      | ✅ 활성   | 프로덕션급 프론트엔드 UI 생성                          |
| `figma`                | ✅ 활성   | Figma MCP 서버 및 공통 워크플로우 스킬 포함            |
| `typescript-lsp`       | ✅ 활성   | TypeScript 언어 서버 지원                              |
| `playwright`           | ✅ 활성   | 브라우저 자동화 및 테스트                              |
| `chrome-devtools-mcp`  | ✅ 활성   | Chrome 브라우저 제어/검사 MCP (공식 마켓플레이스 버전) |
| `superpowers`          | ❌ 비활성 | 확장 기능 모음                                         |
| `security-guidance`    | ✅ 활성   | 보안 가이드라인 제공                                   |
| `claude-md-management` | ✅ 활성   | CLAUDE.md 파일 관리/개선                               |
| `skill-creator`        | ✅ 활성   | 스킬 생성/수정/평가                                    |
| `atlassian`            | ✅ 활성   | Jira/Confluence 연동                                   |
| `notion`               | ✅ 활성   | Notion 연동                                            |
| `slack`                | ✅ 활성   | Slack 연동                                             |
| `postman`              | ✅ 활성   | Postman 연동 (API 목·컬렉션 검사·모니터링·문서 게시)   |
| `ralph-loop`           | ❌ 비활성 | 반복 실행 루프                                         |
| `mattpocock-skills`    | ✅ 활성   | Matt Pocock의 엔지니어링 스킬 모음 (grilling, 스펙/티켓 플로우, TDD, 코드 리뷰, 도메인 모델링 등) |

### Anthropic Agent Skills (`anthropic-agent-skills`)

| 플러그인          | 상태    | 설명                                                |
| ----------------- | ------- | --------------------------------------------------- |
| `document-skills` | ✅ 활성 | PDF, PPTX, XLSX, 웹 아티팩트 등 문서 관련 스킬 모음 |

### Chrome DevTools (`chrome-devtools-plugins`)

| 플러그인              | 상태    | 설명                                                 |
| --------------------- | ------- | ---------------------------------------------------- |
| `chrome-devtools-mcp` | ✅ 활성 | Chrome DevTools 프로토콜 기반 브라우저 디버깅/자동화 |

### Community Plugins (`claude-community`)

| 플러그인 | 상태    | 설명                                                     |
| -------- | ------- | -------------------------------------------------------- |
| `eli5`   | ✅ 활성 | 어떤 주제든 큰 그림·적은 텍스트의 HTML 설명서로 풀어주기 |

### Cursor Plugins (`cursor-plugins`)

| 플러그인 | 상태    | 설명                                                                             |
| -------- | ------- | -------------------------------------------------------------------------------- |
| `pstack` | ✅ 활성 | 적지만 품질 높은 코드를 위한 엄격한 에이전트 워크플로우·엔지니어링 원칙 스킬 모음 |

### Custom Marketplace (`ui-ux-pro-max-skill`)

| 플러그인        | 상태    | 설명                                                                               |
| --------------- | ------- | ---------------------------------------------------------------------------------- |
| `ui-ux-pro-max` | ✅ 활성 | AI 기반 디자인 인텔리전스 스킬. 제품 요구사항을 분석하여 디자인 시스템을 자동 생성 |

<!-- AUTO:END plugins -->

---

## 스킬 (Skills)

현재 세션에서 사용 가능한 모든 스킬 목록입니다. **소속** 컬럼은 스킬의 출처를 의미합니다:

- `custom`: 이 레포의 `skills/` 디렉토리에 정의된 로컬 스킬
- `built-in`: Claude Code 내장 스킬 (네임스페이스 없음)
- 그 외: 해당 플러그인/마켓플레이스 이름

<!-- AUTO:BEGIN skills -->

### 기획·설계

| 스킬                        | 트리거                              | 소속              | 설명                                                                      |
| --------------------------- | ----------------------------------- | ----------------- | ------------------------------------------------------------------------- |
| `dev-prd`                   | `/dev-prd {기능명}`                 | custom            | PRD(제품 요구사항 문서) 작성. 사용자와 협업하여 기능 기획                 |
| `dev-architecture`          | `/dev-architecture {기능명}`        | custom            | 아키텍처 설계. 기술 옵션 분석 및 트레이드오프 제시                        |
| `dev-spec`                  | `/dev-spec {기능명}`                | custom            | 상세 구현 스펙 작성. 인수 조건(AC)을 Given-When-Then 형식으로 정의        |
| `dev-testcase`              | `/dev-testcase {기능명}`            | custom            | 테스트 케이스 자동 도출. 스펙의 AC에서 TC를 생성                          |
| `spec`                      | `/spec`                             | gstack            | 모호한 의도 → 5단계로 정밀 실행 가능한 스펙 작성                          |
| `plan-ceo-review`           | `/plan-ceo-review`                  | gstack            | CEO/창업자 모드 계획 리뷰                                                 |
| `plan-design-review`        | `/plan-design-review`               | gstack            | 디자이너 시각 계획 리뷰 (인터랙티브)                                      |
| `plan-eng-review`           | `/plan-eng-review`                  | gstack            | 엔지니어링 매니저 모드 계획 리뷰                                          |
| `plan-devex-review`         | `/plan-devex-review`                | gstack            | 개발자 경험(DX) 계획 리뷰 (인터랙티브)                                    |
| `office-hours`              | `/office-hours`                     | gstack            | YC 오피스아워 — 창업자 관점 전략 어드바이스 (두 모드)                     |
| `pstack:architect` | `/architect` | pstack | 코드 작성 전 타입·시그니처·모듈 구조를 스케치하고 구현이 채워지는 동안 계속 점검 |
| `pstack:in-your-own-words` | `/in-your-own-words` | pstack | 사용자의 목표와 풀려는 문제를 에이전트가 이해한 대로 다시 서술 |
| `pstack:reframe` | `/reframe` | pstack | 만들려는 것에 맞는 전문 용어를 알려주고 그 용어로 설명을 다시 작성 |
| `pstack:sharpen` | `/sharpen` | pstack | 작업을 넓히지 않고 깊게 다듬어 프롬프트 재작성 |
| `pstack:principle-exhaust-the-design-space` | 선례 없는 UI 인터랙션/아키텍처 결정 시 | pstack | 경쟁 프로토타입 2~3개를 만들어 나란히 비교한 뒤 결정하는 원칙 |
| `pstack:principle-experience-first` | 제품/UX/기능 범위 트레이드오프 시 | pstack | 구현 편의보다 사용자 경험을 우선하고 적지만 완성도 높은 기능을 내는 원칙 |
| `pstack:principle-foundational-thinking` | 로직 작성 전 핵심 타입/자료구조 선택 시 | pstack | 자료구조를 먼저 바로잡아 이후 코드를 자명하게 만드는 원칙 |
| `pstack:principle-model-the-domain` | 상태 로직 작성/분기·형태 가정 반복 시 | pstack | 흩어진 분기와 가정 대신 도메인을 모델링하는 원칙 |
| `pstack:principle-redesign-from-first-principles` | 기존 설계에 새 요구사항 통합 시 | pstack | 새 요구사항을 덧붙이지 않고 제1원리에서 재설계하는 원칙 |
| `pstack:principle-make-operations-idempotent` | 중단·재시작·재시도되는 명령/루프 설계 시 | pstack | 이전 부분 실행과 무관하게 같은 최종 상태로 수렴시키는 원칙 |
| `pstack:principle-separate-before-serializing-shared-state` | 동시 작업자가 같은 상태에 쓸 수 있을 때 | pstack | 공유를 먼저 제거하고, 단일 작성자가 필수일 때만 직렬화하는 원칙 |

### 오케스트레이션·파이프라인

여러 단계/에이전트/스킬을 묶어 한 호출로 자동 실행하는 메타 워크플로우.

| 스킬                                      | 트리거                                       | 소속        | 설명                                                                                                               |
| ----------------------------------------- | -------------------------------------------- | ----------- | ------------------------------------------------------------------------------------------------------------------ |
| `front-execute`                           | `/front-execute` (프론트엔드 구현 + 검증 시) | custom      | 문서/지시 입력 → 구현 → 타입체크/유닛테스트 → UI 검증 루프(최대 5회 자동 수정) → 최종 코드 리뷰                    |
| `dev-process`                             | `/dev-process {기능명}`                      | custom      | PRD → 아키텍처 → 스펙 → TC 4단계 오케스트레이터                                                                    |
| `feature-dev:feature-dev`                 | 기능 개발 요청 시                            | feature-dev | 코드베이스 분석 → 설계 → 가이드형 구현을 묶는 멀티스텝 워크플로우                                                  |
| `spec-pipeline`                           | 요구사항→구현 풀 파이프라인 요청 시          | custom      | brainstorming → grilling → writing-plans → executing-plans 4단계 서브에이전트 체인으로 요구사항→구현까지 자동 실행 |
| `autoplan`                                | `/autoplan`                                  | gstack      | CEO·디자인·엔지니어·DX 계획 리뷰를 순차 자동 실행하는 오토 리뷰 파이프라인                                         |
| `ship`                                    | `/ship`                                      | gstack      | 베이스 브랜치 머지·테스트·diff 리뷰·VERSION·CHANGELOG·커밋·푸시·PR을 한 번에                                       |
| `land-and-deploy`                         | `/land-and-deploy`                           | gstack      | 랜드 + 배포 워크플로우                                                                                             |
| `orchestration`                           | `/orchestration` (Orca 워커 분할·병렬 실행 요청 시) | custom | 작업을 별도 Orca 워커 에이전트(Codex/Claude 등)로 분산 실행하고 결과를 회수 — 태스크 DAG·모니터링·ask/reply·결정 게이트 |
| `pstack:poteto-mode` | `/poteto-mode` | pstack | 간결한 응답·의도적 서브에이전트 활용·단순한 코드·검증된 작업을 묶은 poteto 작업 스타일 |
| `pstack:figure-it-out` | `/figure-it-out` | pstack | 대규모 마이그레이션·다중 파트 변경용 감사 가능한 플레이북 설계, 가설 루프 실행 및 결정 기록 |
| `pstack:arena` | `/arena` | pstack | 같은 작업에 후보 N개를 병렬 생성해 기준안을 고르고 나머지의 강점을 접목 |
| `pstack:swarm` | `/swarm` | pstack | 병렬 워커 N개로 분산 실행한 뒤 하나의 리포트로 취합 |

### 구현

| 스킬                                  | 트리거                           | 소속              | 설명                                                           |
| ------------------------------------- | -------------------------------- | ----------------- | -------------------------------------------------------------- |
| `resolving-merge-conflicts`           | 머지/리베이스 충돌 해결 시       | mattpocock/skills | 진행 중인 git 머지/리베이스 충돌 해소 가이드                   |
| `cafe24-smart-design`                 | Cafe24 스킨 템플릿 작성/편집 시  | custom            | Cafe24 Smart Design 모듈·변수(`{$...}`)·모디파이어 레퍼런스    |
| `cafe24-live-fix`                     | `/cafe24-live-fix`               | custom            | FTP 연동·로컬 미러가 없는 Cafe24 몰의 CSS/JS를 라이브 URL만으로 수정해 완성 코드 전달 |
| `codex`                               | `/codex`                         | gstack            | OpenAI Codex CLI 래퍼 — 3가지 모드                             |
| `ponytail` | 코딩 작업 시 / "ponytail", "simplest solution" 요청 시 | custom | 게으른 시니어 개발자 모드 — 작업을 완전히 해결하는 최소 변경 + 한 번에 읽히는 응답 (lite/full/ultra) |
| `pstack:tdd` | TDD/실패 테스트/회귀 테스트 명시 요청 시 | pstack | 저렴하고 명확한 로컬 테스트 대상이 있을 때 테스트 우선으로 구현 |
| `pstack:typescript-best-practices` | .ts/.tsx 파일 읽기/편집 시 | pstack | TypeScript 모범 사례 |
| `pstack:make-bot-ui` | Grok Bot을 깨우는 커스텀 UI 구축 시 | pstack | 웹훅으로 Grok Bot을 호출하는 페이지·대시보드 구축 및 Tailscale 노출 |
| `pstack:principle-boundary-discipline` | 검증/에러 처리/프레임워크 어댑터 연결 시 | pstack | 가드를 시스템 경계에 모으고 내부 타입은 신뢰하는 원칙 |
| `pstack:principle-build-the-lever` | 단순하지 않은 편집/마이그레이션/분석 시 | pstack | 수작업 대신 작업을 수행·증명하는 재실행 가능한 도구를 만드는 원칙 |
| `pstack:principle-migrate-callers-then-delete-legacy-apis` | 기존 호출부가 남은 채 새 내부 API 도입 시 | pstack | 호환 레이어 없이 호출부 이전과 구 API 삭제를 함께 끝내는 원칙 |
| `pstack:principle-outcome-oriented-execution` | 단계가 나뉜 재작성/마이그레이션 시 | pstack | 임시 호환 코드 없이 목표 아키텍처로 수렴하는 원칙 |
| `pstack:principle-sequence-verifiable-units` | 다단계 작업/커밋·PR 스택 구성 시 | pstack | 작업을 검증 가능한 작은 단위로 나눠 순서대로 확인하는 원칙 |
| `pstack:principle-subtract-before-you-add` | 추가/리팩토링/재작성 순서 결정 시 | pstack | 죽은 코드와 중복을 먼저 걷어낸 뒤 단순한 기반 위에 쌓는 원칙 |
| `pstack:principle-type-system-discipline` | 타입 설계/함수 시그니처 검토 시 | pstack | 잘못된 상태를 표현 불가능하게 만들고 외부 데이터는 경계에서 파싱하는 원칙 |

### 디버깅·진단

| 스킬                                        | 트리거                             | 소속                | 설명                                                    |
| ------------------------------------------- | ---------------------------------- | ------------------- | ------------------------------------------------------- |
| `mobile-view-debugger`                      | 모바일 뷰 문제 진단 요청 시        | custom              | 모바일 에뮬레이션 + 자동 진단(오버플로우, 터치 타겟 등) |
| `measure-rerender`                          | 리렌더링 성능 측정 요청 시         | custom              | React 컴포넌트 리렌더링 횟수 측정 및 비교 분석          |
| `cafe24-find-source`                        | Cafe24 스타일/스크립트 원본 파일 역추적 시 | custom          | 옵티마이저 번들(optimizer.php)에 합쳐진 렌더 스타일/스크립트가 어느 원본 스킨 소스 파일에서 왔는지 역추적 |
| `chrome-devtools-mcp:memory-leak-debugging` | 메모리 누수 진단 요청 시           | chrome-devtools-mcp | JS/Node.js 메모리 누수 진단 (heapsnapshot, memlab 활용) |
| `chrome-devtools-mcp:debug-optimize-lcp`    | LCP/Core Web Vitals 최적화 요청 시 | chrome-devtools-mcp | Largest Contentful Paint 디버깅 및 최적화 가이드        |
| `chrome-devtools-mcp:a11y-debugging`        | 접근성 진단 요청 시                | chrome-devtools-mcp | 시맨틱 HTML, ARIA, 키보드 네비게이션, 명도 대비 점검    |
| `chrome-devtools-mcp:cookie-debugging`      | 쿠키/세션/인증 문제 진단 시        | chrome-devtools-mcp | 401/403·세션 만료·Set-Cookie·SameSite·쿠키 동의 배너 점검 |
| `chrome-devtools-mcp:troubleshooting`       | MCP 연결/타깃 문제 발생 시         | chrome-devtools-mcp | Chrome DevTools MCP 연결 문제 해결                      |
| `investigate`                               | `/investigate`                     | gstack              | 루트 코즈 조사 기반 체계적 디버깅                       |
| `pstack:how` | 코드 동작 방식/배치·소유권 질문 시 | pstack | 서브시스템 아키텍처·런타임 흐름·레이어 소속 설명 |
| `pstack:why` | 설계 이유/회귀/포스트모템 질문 시 | pstack | 결정과 트레이드오프의 배경을 출처와 함께 추적 |
| `pstack:principle-fix-root-causes` | 디버깅 시 | pstack | 증상을 처음 잘못된 지점까지 추적해 그곳을 고치는 원칙 |
| `pstack:principle-attack-the-premise` | 같은 전제의 수정이 2회 이상 실패 시 | pstack | 다음 수정 전에 공유 전제를 적고 직접 검증하는 원칙 |
| `pstack:principle-explain-the-number` | 성능/평가 수치 측정·보고 전 | pstack | 수치를 제한하는 요인을 찾고 엉뚱한 것을 측정했을 가능성을 배제하는 원칙 |

### 검증·완료

| 스킬                                         | 트리거                           | 소속                | 설명                                                                                        |
| -------------------------------------------- | -------------------------------- | ------------------- | ------------------------------------------------------------------------------------------- |
| `validate-ui`                                | UI 변경 후 검증 요청 시          | custom              | Chrome DevTools MCP를 사용한 4계층 검증(A11y Snapshot, Screenshot, DOM Query, Runtime Logs) |
| `cafe24-preview`                             | `/cafe24-preview`                | custom              | 배포 전 로컬 워킹트리 CSS/JS 변경을 라이브 Cafe24 페이지에 주입해 미리보기                  |
| `cafe24-update`                              | `/cafe24-update`                 | custom              | Cafe24 프로젝트 UI를 Figma 시안과 비교·브라우저 검증 (테스트 서버 URL + Figma 노드)         |
| `cafe24-figma-validate`                      | `/cafe24-figma-validate`         | custom              | Cafe24 테스트/라이브 페이지 컴포넌트가 Figma 시안과 일치하는지 검증하고 불일치 자동 수정 (Figma 노드 + 테스트 URL) |
| `cafe24-validate`                            | `/cafe24-validate` (배포 후 회귀 점검)   | custom              | 배포 후 작업 path는 에러/렌더링 점검, 미작업 path는 라이브 대비 PC/모바일 스크린샷 회귀로 사이드이펙트 탐지 (고정 6개 페이지 타입, 테스트 스킨 URL 필수) |
| `gstack`                                     | QA 테스트/사이트 도그푸딩 시     | custom              | 빠른 헤드리스 브라우저로 QA 테스트 및 사이트 도그푸딩 수행                                  |
| `verify`                                     | PR/로컬 변경 동작 확인 시        | built-in            | 앱을 실행해 코드 변경이 실제 의도대로 동작하는지 검증                                       |
| `run`                                        | 앱을 실행해 결과 확인 시         | built-in            | 프로젝트 앱을 띄워 변경사항을 실 환경에서 확인                                              |
| `document-skills:webapp-testing`             | 로컬 웹앱 테스트 요청 시         | document-skills     | Playwright 기반 로컬 웹앱 동작 검증                                                         |
| `playwright-cli`                             | Playwright 자동화/테스트 작업 시 | custom              | Playwright로 브라우저 상호작용 자동화 및 테스트 작성                                        |
| `ego-browser`                                | 브라우저 조작/QA/도그푸딩 필요 시 | custom              | 사용자 로그인 컨텍스트를 활용하는 Chromium(ego-lite)으로 사이트 조작·폼 입력·스크린샷·QA 수행 |
| `chrome-devtools-mcp:chrome-devtools`        | 브라우저 디버깅/자동화 시        | chrome-devtools-mcp | Chrome DevTools MCP 기반 범용 브라우저 디버깅                                               |
| `chrome-devtools-mcp:chrome-devtools-cli`    | 브라우저 자동화 스크립트 작성 시 | chrome-devtools-mcp | CLI에서 Chrome DevTools 자동화                                                              |
| `document-skills:discernment-nudge`          | 실행 가능한 답변/초안 마무리 직전 | document-skills    | 방금 산출한 답변·초안의 사실·가정·누락 맥락을 점검하는 후속 질문 2~3개를 덧붙임              |
| `pstack:benchmark-checklist` | 벤치마크 실행/성능 변화 보고 시 | pstack | 병목·튜닝·오류·반복성 등 성능 측정의 신뢰성을 보고 전에 점검 |
| `pstack:blast-radius` | 변경의 파급 영향 확인 요청 시 | pstack | diff 밖에서 깨질 수 있는 부분을 찾고 안전 근거를 실제 코드 실행으로 증명 |
| `pstack:create-verification-skill` | `/create-verification-skill` | pstack | 사용자처럼 앱을 구동해 검증하는 프로젝트 로컬 스킬 생성 |
| `pstack:maintain-verification-skill` | `/maintain-verification-skill` | pstack | 프로젝트 검증 스킬과 기능 맵을 주기적으로 점검·교정 |
| `pstack:create-formal-verification-skill` | `/create-formal-verification-skill` | pstack | 동시성·상태 머신·파서 등 고위험 코드를 형식 검증하는 프로젝트 로컬 스킬 생성 |
| `pstack:maintain-formal-verification-skill` | `/maintain-formal-verification-skill` | pstack | 코드 변경에 맞춰 형식 검증 모델을 갱신하고 실패가 드리프트인지 버그인지 판별 |
| `pstack:statechart` | `/statechart` | pstack | TLA+ 모델·Lean 4 증명을 검사하고 Mermaid로 시각화 |
| `pstack:principle-prove-it-works` | 작업 완료 선언 전 | pstack | 대리 지표가 아닌 실제 산출물로 동작을 확인하는 원칙 |
| `pstack:principle-test-behavior-not-implementation` | 테스트 작성/변경/유지 판단 시 | pstack | 내부 구현이 아닌 사용자가 관찰하는 동작을 검증하는 원칙 |

### 코드 리뷰·리팩토링

| 스킬                            | 트리거                              | 소속                     | 설명                                                                                        |
| ------------------------------- | ----------------------------------- | ------------------------ | ------------------------------------------------------------------------------------------- |
| `review`                        | `/review`                           | built-in                 | PR 리뷰                                                                                     |
| `code-review:code-review`       | `/code-review`                      | code-review              | PR 코드 리뷰 수행                                                                           |
| `code-review`                   | `/code-review` (현재 diff 대상)     | built-in                 | 현재 변경 diff를 effort 수준별로 검토                                                       |
| `security-review`               | `/security-review`                  | built-in                 | 현재 브랜치의 변경사항 보안 리뷰                                                            |
| `simplify`                      | `/simplify`                         | built-in                 | 변경된 코드의 재사용/품질/효율 검토 후 수정                                                 |
| `safari-fix`                    | `/safari-fix`                       | custom                   | Safari/WebKit 호환성 정적 스캔 및 자동 수정 (100vh, svg width, date parsing 등)            |
| `design-pr-review`              | `/design-pr-review`                 | custom                   | 디자이너가 작업한 브랜치/PR을 머지 전 리뷰 — 사이드이펙트·타 페이지 영향·프론트 임시 처리 점검, UI 버그는 기준 브랜치와 비교 영상으로 제시 (수정 없음) |
| `web-design-guidelines`         | UI 코드 가이드라인 준수 리뷰 시     | vercel-labs/agent-skills | 웹 인터페이스 가이드라인(접근성/UX/디자인) 기준으로 UI 코드 감사                            |
| `vercel-composition-patterns`   | React 컴포넌트 합성 패턴 적용 시    | vercel-labs/agent-skills | 컴파운드 컴포넌트·render props·context provider 등 확장형 컴포넌트 API 설계 (React 19 포함) |
| `vercel-react-best-practices`   | React/Next.js 성능 작업 시          | vercel-labs/agent-skills | Vercel Engineering의 React/Next.js 성능 최적화 가이드라인                                   |
| `vercel-react-view-transitions` | React View Transition API 사용 시   | vercel-labs/agent-skills | `<ViewTransition>`·`addTransitionType` 기반 페이지/요소 전환 애니메이션 구현                |
| `devex-review`                  | `/devex-review`                     | gstack                   | 라이브 개발자 경험(DX) 감사                                                                 |
| `health`                        | `/health`                           | gstack                   | 코드 품질 대시보드                                                                          |
| `gstack-retro`                  | `/gstack-retro`                     | gstack                   | 주간 엔지니어링 회고                                                                        |
| `ponytail-review` | `/ponytail-review` | custom | 변경분 품질 리뷰 — 로직·보안·부하·테스트·성능·불필요 코드를 연결 코드까지 읽고 평이하게 설명 |
| `ponytail-audit` | `/ponytail-audit` | custom | 레포 전체 품질 감사 — 버그·보안·부하·테스트 공백·삭제/병합/분리 대상 순위 리포트 (수정 없음) |
| `ponytail-debt` | `/ponytail-debt` | custom | `shortcut:`/`ponytail:` 주석을 부채 원장으로 나열 (수정 없음) |
| `pstack:interrogate` | 적대적/다중 모델 리뷰 요청 시 | pstack | 여러 적대적 리뷰어가 변경·설계를 깨뜨려 보고 실행으로 증명된 발견만 보고 |
| `pstack:no-comments` | 불필요한 주석 제거 요청 시 | pstack | Comment Sicko 에이전트로 주석을 검토해 수정하고 제약은 코드로 표현하도록 제안 |
| `pstack:principle-laziness-protocol` | 리팩토링/diff 크기 평가/추상화 추가 고민 시 | pstack | 삭제와 최소 변경을 우선하는 원칙 |
| `pstack:principle-minimize-reader-load` | 추적하기 어려운 코드 리뷰/정리 시 | pstack | 레이어와 숨은 상태를 줄여 읽는 부담을 낮추는 원칙 |

### 문서화·도식화

| 스킬                              | 트리거                                  | 소속              | 설명                                                                                                      |
| --------------------------------- | --------------------------------------- | ----------------- | --------------------------------------------------------------------------------------------------------- |
| `write-app-spec`                  | `/write-app-spec`                       | custom            | 프론트엔드/풀스택 앱의 코드베이스를 분석하여 화면, 라우팅, 핵심 로직, 데이터 모델을 문서화한 SPEC.md 생성 |
| `write-nestjs-spec`               | `/write-nestjs-spec {모듈명}`           | custom            | NestJS 백엔드 모듈 API 스펙 문서 생성                                                                     |
| `qa-handoff`                      | `/qa-handoff`                           | custom            | 남은 실측·검증을 QA 에이전트에게 넘기는 한국어 핸드오프 문서를 OS 임시 폴더에 작성                        |
| `mine-session-decisions`          | `/mine-session-decisions`               | custom            | 과거 세션 .jsonl에서 설계 결정·요구사항 해석·가정을 마이닝하여 문서 후보 추출                             |
| `explain-diff-html`               | 코드 변경/diff/PR 설명 요청 시          | custom            | 코드 변경·브랜치·PR을 풍부하게 설명하는 HTML 산출물 생성                                                  |
| `explain-diff-notion`             | 코드 변경/diff/PR 설명 요청 시          | custom            | 코드 변경·브랜치·PR을 풍부하게 설명하는 Notion 페이지 생성                                                |
| `cafe24-doc-update`               | `/cafe24-doc-update`                    | custom            | 세션에서 실측한 비자명한 Cafe24/SmartDesign 동작을 cafe24 공용/몰별 CLAUDE.md에 기존 톤·구조에 맞춰 반영 |
| `cafe24-data-source-survey`       | 자사몰 데이터 출처 조사·문서화 요청 시  | custom            | 자사몰별 라이브 페이지의 특정 데이터가 어느 Cafe24 소스(모듈/변수·에디터 필드·스킨 JS·앱)에서 오는지 추적해 자사몰-구현-현황 문서에 카테고리로 기록 |
| `excalidraw-diagram`              | 워크플로우/아키텍처/개념 시각화 요청 시 | custom            | 워크플로우·아키텍처·개념을 시각적으로 설명하는 Excalidraw 다이어그램 JSON 생성                            |
| `figma:figma-generate-diagram`    | Figma에 다이어그램 생성 요청 시         | figma             | `generate_diagram` 호출 전 필수 로드 — FigJam에 Mermaid 기반 플로우차트/아키텍처/시퀀스/ERD 생성          |
| `figma:figma-spec`                | Figma 스펙(PRD/브리프/RFC) 작업 시      | figma             | 독립형 또는 Design/FigJam 파일에 임베드된 Figma 스펙 문서 생성·읽기·편집·리뷰·코멘트                      |
| `ko-doc`                          | `/ko-doc` (한국어 전달 문서 작성/교정 시) | custom          | 노션·레포 한국어 문서, 타 팀 전달용 보고서·요청서를 독자에 맞춰 문장형으로 작성 (메모체 AI 말투 방지)     |
| `humanizer`                       | AI 작성 흔적 제거 요청 시               | custom            | AI 생성 텍스트의 패턴(과장 상징, 홍보성 문구, em dash 남발 등)을 검출하고 자연스럽게 교정                 |
| `document-skills:doc-coauthoring` | 문서 공동 작성 요청 시                  | document-skills   | 구조화된 문서/제안서/스펙 공동 작성 워크플로우                                                            |
| `document-skills:internal-comms`  | 사내 커뮤니케이션 작성 요청 시          | document-skills   | 상태 보고, 리더십 업데이트 등 내부 커뮤니케이션 작성                                                      |
| `eli5:eli5`                       | `/eli5 <주제>`                          | eli5              | 어떤 주제든 큰 시각 요소 위주의 초간단 HTML 그림 설명서로 변환                                            |
| `eli5`                            | `/eli5 <주제>`                          | custom            | 로컬 설치본 — 주제를 큰 그림·적은 텍스트의 HTML 설명서로 변환                                             |
| `diagram`                         | `/diagram`                              | gstack            | 영어 설명/머메이드 소스 → 다이어그램 트리플릿(소스 + 편집 가능 파일)                                      |
| `document-generate`               | `/document-generate`                    | gstack            | 기능/모듈/프로젝트 문서를 처음부터 생성                                                                   |
| `document-release`                | `/document-release`                     | gstack            | 배포 후 문서 갱신                                                                                         |
| `make-pdf`                        | `/make-pdf`                             | gstack            | 마크다운 파일 → 출판 품질 PDF                                                                             |
| `stop-slop` | 글 작성/편집/리뷰 시 | custom | 산문에서 예측 가능한 AI 작성 패턴 제거 |
| `pstack:technical-writing` | `/technical-writing` (문서/RFC/PR 설명 작성·리뷰 시) | pstack | Diátaxis·Google 스타일·STE 기반 계층형 기술 문서 작성 표준 |
| `pstack:unslop` | 글의 AI 티 제거 요청 시 | pstack | 모든 글에서 AI 작성 흔적 제거 |
| `pstack:teach` | 변경/서브시스템 이해 요청 시 | pstack | `how`·`why` 스킬 결과를 엮어 작업 내용을 쉽게 설명 |
| `pstack:bro` | 직전 메시지를 쉬운 말로 요청 시 | pstack | 직전 메시지를 전문 용어 없이 다시 설명 |
| `pstack:ketchup` | `/ketchup` | pstack | 마지막 메시지 이후 변경 사항과 사용자 결정 대기 항목을 쉬운 말과 작은 시각 자료로 정리 |
| `pstack:ketchup-video` | `/ketchup-video` | pstack | `/ketchup` 내용을 자막 달린 짧은 슬라이드 영상으로 제공 |
| `pstack:recall` | 이전 작업 맥락 복원 요청 시 | pstack | 대화 기록·현재 상태·공유 기록에서 최근 작업 맥락을 재구성해 브리핑 |
| `pstack:show-me-your-work` | `/show-me-your-work` (장시간/무인 작업 시) | pstack | 결정·이유·근거·결과를 한 줄씩 남기는 TSV 결정 로그 작성 |

### 디자인·UI 생성

| 스킬                                    | 트리거                                               | 소속            | 설명                                                                                                 |
| --------------------------------------- | ---------------------------------------------------- | --------------- | ---------------------------------------------------------------------------------------------------- |
| `frontend-design:frontend-design`       | 프론트엔드 UI 생성 요청 시                           | frontend-design | 프로덕션급 디자인 품질의 프론트엔드 인터페이스 생성                                                  |
| `document-skills:frontend-design`       | 웹 컴포넌트/페이지 빌드 요청 시                      | document-skills | 동일 계열의 frontend-design 스킬 (document-skills 마켓플레이스 버전)                                 |
| `document-skills:web-artifacts-builder` | 복잡한 HTML 아티팩트 빌드 시                         | document-skills | React/Tailwind/shadcn 기반 다중 컴포넌트 아티팩트                                                    |
| `ui-ux-pro-max:ui-ux-pro-max`           | UI/UX 설계/구현 요청 시                              | ui-ux-pro-max   | 50+ 스타일, 161 컬러 팔레트, 57 폰트 페어링 등 디자인 인텔리전스                                     |
| `document-skills:theme-factory`         | 아티팩트 테마 적용 요청 시                           | document-skills | 슬라이드/문서/HTML 아티팩트에 사전 정의된 테마 적용                                                  |
| `document-skills:brand-guidelines`      | 브랜드 가이드 적용 요청 시                           | document-skills | Anthropic 공식 브랜드 색상/타이포 적용                                                               |
| `document-skills:canvas-design`         | 포스터/시각 아트 생성 요청 시                        | document-skills | .png/.pdf 기반 비주얼 아트 생성                                                                      |
| `document-skills:algorithmic-art`       | 알고리즈믹 아트 요청 시                              | document-skills | p5.js 기반 제너러티브 아트 생성                                                                      |
| `document-skills:slack-gif-creator`     | Slack용 GIF 생성 요청 시                             | document-skills | Slack 최적화 애니메이션 GIF 생성                                                                     |
| `ui-ux-pro-max:design`              | 로고/CIP/슬라이드/배너/아이콘 등 종합 디자인 요청 시 | ui-ux-pro-max   | 브랜드 아이덴티티·디자인 토큰·UI 스타일링·로고·CIP·HTML 슬라이드·배너·아이콘·소셜 이미지 통합 디자인 |
| `ui-ux-pro-max:design-system`       | 디자인 토큰/시스템 구축 요청 시                      | ui-ux-pro-max   | 3계층 토큰(primitive→semantic→component), 컴포넌트 스펙, 전략적 슬라이드 생성                        |
| `ui-ux-pro-max:ui-styling`          | shadcn/ui + Tailwind UI 구현 시                      | ui-ux-pro-max   | shadcn/ui·Tailwind 기반 접근성 UI 및 캔버스 비주얼 디자인                                            |
| `ui-ux-pro-max:brand`               | 브랜드 보이스/가이드 작성 시                         | ui-ux-pro-max   | 브랜드 보이스·비주얼 아이덴티티·메시징 프레임워크·자산 일관성                                        |
| `ui-ux-pro-max:banner-design`       | 소셜/광고/웹 배너 디자인 시                          | ui-ux-pro-max   | 소셜미디어·광고·웹 히어로·인쇄용 배너를 다양한 아트 디렉션으로 생성                                  |
| `ui-ux-pro-max:slides`              | 전략적 HTML 프레젠테이션 생성 시                     | ui-ux-pro-max   | Chart.js·디자인 토큰·카피라이팅 공식 기반 반응형 HTML 슬라이드                                       |
| `figma:figma-design-to-code`            | Figma 시안을 코드로 구현 요청 시                     | figma           | Figma 노드를 읽어 기존 컴포넌트·토큰·컨벤션에 맞춰 코드로 구현 (design-to-code)                      |
| `figma:figma-generate-design`           | 앱 페이지/뷰를 Figma로 변환 요청 시                  | figma           | 앱 페이지·뷰·레이아웃을 디자인 시스템 컴포넌트 기반으로 Figma에 구축 (design-to-Figma)               |
| `figma:figma-generate-library`          | Figma 디자인 시스템 구축 요청 시                     | figma           | 코드베이스에서 Figma 변수/토큰·컴포넌트 라이브러리 구축                                              |
| `figma:figma-code-connect`              | Figma Code Connect 매핑 작업 시                      | figma           | Figma 컴포넌트↔코드 스니펫 매핑(.figma.ts/.figma.js) 생성·관리                                       |
| `figma:figma-code-workflows`            | 로컬 HTML/프로젝트를 Figma로 가져올 때               | figma           | 로컬 파일을 편집 가능한 Design 프레임·Code Layer·Code(Make) 파일로 임포트하고 프리뷰 복구            |
| `figma:figma-implement-motion`          | Figma 모션 구현 요청 시                              | figma           | Figma 모션/애니메이션을 프로덕션 코드로 변환                                                         |
| `figma:figma-swiftui`                   | SwiftUI↔Figma 변환 시                                | figma           | SwiftUI ↔ Figma 양방향 디자인/코드 변환                                                              |
| `figma:figma-create-new-file`           | 새 Figma 파일 생성 전                                | figma           | `create_new_file` 호출 전 필수 로드 — 새 디자인/FigJam/슬라이드 파일 생성                            |
| `figma:figma-use`                       | use_figma 쓰기/실행 작업 전                          | figma           | `use_figma` 호출 전 필수 로드 — 노드 생성/편집·변수·컴포넌트 작업                                    |
| `figma:figma-use-figjam`                | FigJam 컨텍스트 use_figma 사용 시                    | figma           | FigJam 컨텍스트에서 use_figma 툴 사용 보조                                                           |
| `figma:figma-use-motion`                | 노드 애니메이션 작업 시                              | figma           | use_figma 툴로 노드 애니메이션(키프레임/이징/타임라인) 작업                                          |
| `figma:figma-use-slides`                | 슬라이드 컨텍스트 use_figma 사용 시                  | figma           | 슬라이드 컨텍스트에서 use_figma 툴 사용 보조                                                         |
| `figma:figma-3d-transforms`             | 3D·원근·아이소메트릭·패럴랙스 표현 요청 시           | figma           | Figma 노드에 깊이·원근·z축 회전·틸트 등 3D 트랜스폼 추가/편집                                        |
| `figma:figma-shaders`                   | Figma 셰이더 효과/필 작업 시                         | figma           | `create_shader`/`update_shader` 호출 전 필수 로드 — 프로시저럴 셰이더 효과·필 생성/수정              |
| `figma:figma-generative-plugins`        | 재사용 가능한 Figma 제너레이티브 플러그인 작업 시    | figma           | `create_generative_plugin`/`update_generative_plugin` 호출 전 필수 로드 — 플러그인 작성·수정·확장    |
| `design-consultation`                   | `/design-consultation`                               | gstack          | 제품 이해 → 랜드스케이프 리서치 → 디자인 시스템 제안 + 폰트·컬러 프리뷰                              |
| `design-html`                           | `/design-html`                                       | gstack          | 프로덕션급 Pretext-native HTML/CSS 디자인 확정                                                       |
| `design-shotgun`                        | `/design-shotgun`                                    | gstack          | 다중 AI 디자인 변형 생성·비교 보드·피드백·반복                                                       |
| `hallmark` | 새 웹사이트/페이지 디자인 요청 시 (`/hallmark redesign <path>`) | custom | 생성된 티가 아닌 디자인된 느낌의 웹사이트·신규 페이지 제작 |
| `unslop` | AI 티 나는 UI 정리/리디자인 요청 시 | custom | 바이브코딩된 UI를 제품 고유 방향으로 재디자인 — 간격·색·아이콘·카피·타이포·레이아웃·모션 순차 개선 |

### 오피스 문서 생성

| 스킬                   | 트리거                    | 소속            | 설명                                |
| ---------------------- | ------------------------- | --------------- | ----------------------------------- |
| `document-skills:docx` | .docx 파일 작업 요청 시   | document-skills | Word 문서 생성/편집/추출            |
| `document-skills:pptx` | .pptx 파일 작업 요청 시   | document-skills | PowerPoint 슬라이드 덱 생성/편집    |
| `document-skills:xlsx` | 스프레드시트 작업 요청 시 | document-skills | Excel(.xlsx/.csv 등) 생성/편집/정제 |
| `document-skills:pdf`  | PDF 작업 요청 시          | document-skills | PDF 읽기/병합/분할/OCR 등           |

### 외부 도구 연동

#### Slack

| 스킬                       | 트리거                       | 소속  | 설명                               |
| -------------------------- | ---------------------------- | ----- | ---------------------------------- |
| `slack:slack-messaging`    | Slack 메시지 작성 시         | slack | Slack용 마크다운 포맷팅 가이드     |
| `slack:slack-search`       | Slack 검색 시                | slack | 메시지/파일/채널/사람 검색 가이드  |
| `slack:summarize-channel`  | 채널 요약 요청 시            | slack | 특정 채널 최근 활동 요약           |
| `slack:channel-digest`     | 여러 채널 다이제스트 요청 시 | slack | 여러 채널 활동을 한 번에 요약      |
| `slack:find-discussions`   | 특정 주제 논의 찾기 요청 시  | slack | 채널 전반에서 토픽 관련 논의 검색  |
| `slack:draft-announcement` | 공지 초안 작성 요청 시       | slack | 잘 포맷팅된 공지 초안 작성 후 저장 |
| `slack:standup`            | 스탠드업 업데이트 요청 시    | slack | 최근 Slack 활동 기반 스탠드업 생성 |
| `slack:block-kit`          | Block Kit 레이아웃 작성 시   | slack | Slack 메시지/모달/홈탭용 Block Kit JSON 작성·검증 |
| `slack:slack-api`          | Slack Web API 호출 작업 시   | slack | Slack Web API 메서드 탐색·스코프 확인·호출/디버깅 |
| `slack:slack-cli`          | Slack CLI 사용 시            | slack | Slack CLI로 앱 생성·로컬 실행·매니페스트 관리, 개발자 문서 검색 |
| `slack:create-slack-app`   | Slack 앱/에이전트 생성 시    | slack | Slack CLI + Bolt(JS/Python) 기반 Slack 앱 생성 가이드 |
| `slack:deploy-slack-app`   | Slack 앱 배포/호스팅 시      | slack | Railway·Heroku·`slack deploy` 등으로 Slack 앱(Bolt/Deno SDK)을 상시 실행 환경에 배포·해제 |
| `slack:slack-docs`         | Slack 플랫폼 문서 조회 시    | slack | docs.slack.dev 공식 문서 검색·요약 |
| `slack:test-slack-app`     | Slack 앱 동작 테스트 시      | slack | 개발자 샌드박스에서 `slack run`으로 슬래시 명령·이벤트·모달 등 실동작 점검 |
| `rewrite-slack`            | `/rewrite-slack`             | custom | 이커머스 사업부 슬랙에 보낼 메시지 초안을 사용자 평소 톤으로 리라이팅 (전송 없이 문안만 반환) |

#### Notion

| 스킬                         | 트리거                        | 소속   | 설명                                       |
| ---------------------------- | ----------------------------- | ------ | ------------------------------------------ |
| `Notion:search`              | Notion 검색 요청 시           | Notion | Notion 워크스페이스 검색                   |
| `Notion:find`                | Notion 페이지/DB 찾기 요청 시 | Notion | 키워드로 페이지/DB 빠르게 찾기             |
| `Notion:create-page`         | Notion 페이지 생성 요청 시    | Notion | 새 페이지 생성                             |
| `Notion:create-database-row` | DB 행 추가 요청 시            | Notion | 자연어 속성값으로 DB에 행 삽입             |
| `Notion:create-task`         | Notion 태스크 생성 요청 시    | Notion | 태스크 DB에 새 태스크 생성                 |
| `Notion:database-query`      | DB 조회 요청 시               | Notion | DB 쿼리 후 구조화된 결과 반환              |
| `Notion:tasks:setup`         | 태스크 보드 셋업 요청 시      | Notion | Notion 태스크 보드 초기 구성               |
| `Notion:tasks:plan`          | 태스크 플래닝 요청 시         | Notion | Notion 페이지 URL 기반 플래닝              |
| `Notion:tasks:build`         | 태스크 빌드 요청 시           | Notion | Notion 페이지 URL 기반 태스크 구축         |
| `Notion:tasks:explain-diff`  | 코드 변경 설명 문서 작성 시   | Notion | 코드 변경 내용을 설명하는 Notion 문서 생성 |
| `notion-link-mention-fetch`  | 노션 멘션 링크가 비어 있을 때 | custom | MCP fetch가 빠뜨린 link_preview 멘션 URL을 ntn CLI raw API로 추출 |

#### Atlassian (Jira/Confluence)

| 스킬                                         | 트리거                          | 소속      | 설명                                                                                         |
| -------------------------------------------- | ------------------------------- | --------- | -------------------------------------------------------------------------------------------- |
| `atlassian:capture-tasks-from-meeting-notes` | 회의록 기반 Jira 태스크 생성 시 | atlassian | 회의록에서 액션 아이템 추출하여 Jira 태스크 생성                                             |
| `atlassian:generate-status-report`           | 프로젝트 상태 보고서 작성 시    | atlassian | Jira 이슈 기반 상태 보고서 생성 및 Confluence 게시                                           |
| `atlassian:search-company-knowledge`         | 사내 지식 검색 요청 시          | atlassian | Confluence/Jira 등 사내 지식 베이스 통합 검색                                                |
| `atlassian:spec-to-backlog`                  | 스펙 → Jira 백로그 변환 시      | atlassian | Confluence 스펙 문서를 Epic + 구현 티켓으로 변환                                             |
| `atlassian:jira-sprint-dashboard`            | Jira 스프린트 대시보드 생성 시  | atlassian | Jira 프로젝트·스프린트·보드·JQL 데이터로 시각적 스프린트 대시보드(캔버스/HTML/마크다운) 생성 |
| `atlassian:triage-issue`                     | 버그 트리아지 요청 시           | atlassian | Jira에서 중복 검색 후 신규 이슈 생성/기존 이슈 코멘트                                        |

#### Postman

| 스킬                            | 트리거                                 | 소속    | 설명                                                                     |
| ------------------------------- | -------------------------------------- | ------- | ------------------------------------------------------------------------ |
| `postman:api-engineer`          | API 설계/구현/목/테스트/배포 작업 시   | postman | API 엔지니어링 기본 진입점 — 로컬 계약·테스트·목 기반으로 Postman 스킬 라우팅 |
| `postman:api-discovery`         | API·소유자·소비자 탐색 시              | postman | API/소유자 찾기, 퍼블릭 프로바이더 연동, 엔드포인트 소비자·변경 영향 조사 |
| `postman:api-documentation`     | API 문서 생성/게시 시                  | postman | 컬렉션/OpenAPI 기반 API 계약 정의 및 문서 생성·게시                      |
| `postman:api-mocking`           | 목 백엔드 생성 시                      | postman | 컬렉션/OpenAPI로 스탠드인 백엔드(Code Mock) 생성·실패 시나리오 테스트    |
| `postman:api-simulation`        | 의존 API 목으로 서비스 실행 시         | postman | 의존 HTTP API 목을 한 포트로 조합해 업스트림 호출 검증·장애 시나리오 실행 |
| `postman:api-testing`           | 엔드포인트 테스트 시                   | postman | 컬렉션 어서션 실행, 실 트래픽의 API 계약 준수 검사                        |
| `postman:application-testing`   | Playwright 테스트를 Postman과 연결 시  | postman | `postman application test`로 Playwright 트래픽 캡처·컬렉션 계약 대조·결과 게시 |
| `postman:api-monitoring`        | 정기 API 체크 설정 시                  | postman | Postman Monitor 설정·실행·진단, 셀프호스트 러너로 사설 API 점검          |
| `postman:performance-testing`   | API 부하 테스트 시                     | postman | 가상 사용자 동시 부하·지연/에러 임계값 기반 벤치마크                     |
| `postman:ai-readiness`          | API의 AI 에이전트 준비도 평가 시       | postman | 컬렉션/OpenAPI 스펙의 에이전트 사용성 점수화 및 계약 개선                |
| `postman:ci-integration`        | CI에 API 검사 추가 시                  | postman | API 테스트·거버넌스 린트·AI 준비도 게이트를 CI에 추가, 머지 후 게시      |
| `postman:collection-schema-v3`  | v3 컬렉션 YAML 작성/디버깅 시          | postman | 로컬 Postman v3 컬렉션·환경 YAML 스키마 작성 및 린트 실패 해결           |
| `postman:datasets`              | 컬렉션 테스트 입력 데이터 구성 시      | postman | 쿼리/조인 데이터셋·스프레드시트·DB 행을 `pm.datasets()`로 활용          |
| `postman:variables`             | 변수 스코프/시크릿 배치 결정 시        | postman | 환경별 요청 파라미터화, 변수 스코프 선택, 시크릿 노출 없이 참조          |
| `postman:flows`                 | Postman Flow 실행/배포/디버깅 시       | postman | Postman Flow 로컬 실행·웹훅 배포·실패 블록 추적                          |
| `postman:postman-mcp-server`    | Postman MCP 도구 사용 시               | postman | Postman MCP로 워크스페이스 리소스 조회·변경 및 MCP 제약 처리             |
| `postman:mcp-testing`           | MCP 서버 점검/디버깅/테스트 작성 시    | postman | 로컬·원격 MCP 서버 연결 확인, 툴 호출 실패 디버깅, 회귀 테스트 작성      |
| `postman:cli-install`           | Postman CLI 미설치/`command not found` 시 | postman | Postman CLI 전역 설치, 설치 불가 시 호스티드 MCP 서버로 대체          |
| `postman:workspaces`            | 레포 Postman 초기화/워크스페이스 연결 시 | postman | `postman init`·워크스페이스 바인딩, 인증·플랜·크레딧 제한 관련 CLI 제안 처리 |
| `postman:webhook-testing`       | 웹훅 핸들러 테스트 시                  | postman | 공개 URL로 웹훅 수신·기록·로컬 포워딩, 재전송·서명 검증                  |
| `postman:add-marketplace`       | 새 벤더 플러그인 라우트 추가 시        | postman | Postman 플러그인 레포에 신규 마켓플레이스/에이전트 타깃 연결             |
| `postman:release-installer`     | Postman 인스톨러 npm 릴리스 시         | postman | `@postman/postman-plugin` 인스톨러를 npm next/latest 태그로 릴리스       |

### Claude API·MCP 빌드

| 스킬                          | 트리거                     | 소속            | 설명                                           |
| ----------------------------- | -------------------------- | --------------- | ---------------------------------------------- |
| `claude-api`                  | Anthropic SDK 코드 작업 시 | built-in        | Claude API/Anthropic SDK 앱 구축·디버깅·최적화 |
| `document-skills:claude-api`  | 동일                       | document-skills | 동일 스킬의 document-skills 마켓플레이스 버전  |
| `document-skills:mcp-builder` | MCP 서버 구축 요청 시      | document-skills | 고품질 MCP 서버 생성 가이드                    |

### 하네스·스킬 관리

| 스킬                                      | 트리거                            | 소속                 | 설명                                                                  |
| ----------------------------------------- | --------------------------------- | -------------------- | --------------------------------------------------------------------- |
| `claude-md-management:claude-md-improver` | CLAUDE.md 감사/개선 요청 시       | claude-md-management | 레포의 CLAUDE.md 파일 품질 평가 및 개선                               |
| `claude-md-management:revise-claude-md`   | 세션 학습 반영 요청 시            | claude-md-management | 세션 학습을 CLAUDE.md에 반영                                          |
| `skill-creator:skill-creator`             | 스킬 생성/수정/평가 요청 시       | skill-creator        | 신규 스킬 생성, 기존 스킬 개선, 변량 분석 기반 성능 벤치마크          |
| `document-skills:skill-creator`           | 스킬 생성/평가 요청 시            | document-skills      | document-skills 마켓플레이스의 스킬 생성기                            |
| `find-skills`                             | 스킬 검색/설치 요청 시            | custom               | 설치 가능한 스킬 발견                                                 |
| `init`                                    | `/init`                           | built-in             | CLAUDE.md 초기 생성                                                   |
| `document-skills:academy-guide`           | Claude 제품 사용법 질문 시        | document-skills      | Claude Academy(academy.claude.com)의 코스·튜토리얼·유스케이스 추천    |
| `ponytail-help` | `/ponytail-help` | custom | ponytail 레벨·스킬·명령 빠른 참조 |
| `ponytail-gain` | `/ponytail-gain` | custom | 벤치마크 기반 ponytail 절감 효과(코드·비용·속도) 표시 |
| `pstack:setup-pstack` | `/setup-pstack` | pstack | pstack 역할별 사용 모델과 추론 예산 설정 |
| `pstack:poteto-help` | `/poteto-help` | pstack | pstack 설정과 작업에 맞는 스킬·플레이북·원칙 선택 안내 |
| `pstack:automate-me` | 개인 작업 스타일 스킬화 요청 시 | pstack | 사용자의 선호와 작업 방식을 개인 `-mode` 스킬로 작성·갱신 |
| `pstack:reflect` | 세션 회고(reflect) 요청 시 | pstack | 현재 대화에서 지속 가능한 학습을 뽑아 기존 스킬 수정으로 반영 |
| `pstack:correct` | `/correct` | pstack | 에이전트의 반복 실수를 아키텍처·타입·린트·테스트로 원천 차단 |
| `pstack:no-prose` | `/no-prose` | pstack | 에이전트용 산문 지침을 코드·타입·린트·테스트로 대체하고 나머지를 정리 |
| `pstack:principle-encode-lessons-in-structure` | 같은 지시/교정이 반복될 때 | pstack | 반복 규칙을 글 대신 린트·런타임 체크·스크립트로 고정하는 원칙 |
| `pstack:principle-guard-the-context-window` | 컨텍스트가 차오를 때 | pstack | 대량 출력은 서브에이전트로 보내고 메인 스레드에는 요약만 두는 원칙 |
| `pstack:principle-never-block-on-the-human` | 되돌릴 수 있는 작업의 진행 여부를 묻고 싶을 때 | pstack | 되돌릴 수 있는 작업은 확인을 기다리지 않고 진행하는 원칙 |

### GEO·SEO 분석

AI 검색(ChatGPT, Claude, Perplexity, Gemini, Google AI Overviews) 가시성 최적화 도메인 스킬 모음.

| 스킬                     | 트리거                           | 소속   | 설명                                                                                           |
| ------------------------ | -------------------------------- | ------ | ---------------------------------------------------------------------------------------------- |
| `geo`                    | GEO/SEO/AI 가시성 분석 요청 시   | custom | GEO 우선 SEO 분석 도구. 풀 감사·인용성·크롤러·llms.txt·브랜드 멘션·플랫폼별 최적화 통합 진입점 |
| `geo-audit`              | 전체 GEO+SEO 감사 요청 시        | custom | 병렬 서브에이전트 기반 풀 감사. 합산 GEO Score(0-100) 및 우선순위 액션 플랜 생성               |
| `geo-citability`         | AI 인용 가능성 점수화 요청 시    | custom | 페이지 콘텐츠가 AI에 인용될 가능성을 점수화하고 리라이트 제안                                  |
| `geo-brand-mentions`     | 브랜드 멘션/권위 분석 요청 시    | custom | AI가 신뢰하는 플랫폼 전반의 브랜드 권위 스캐너 (Brand Authority Score)                         |
| `geo-crawlers`           | AI 크롤러 접근성 분석 요청 시    | custom | robots.txt/메타/헤더로 AI 크롤러 접근 가능성 매핑                                              |
| `geo-llmstxt`            | llms.txt 분석/생성 요청 시       | custom | llms.txt 유효성 검사 또는 사이트 크롤로 신규 생성                                              |
| `geo-platform-optimizer` | 플랫폼별 AI 검색 최적화 요청 시  | custom | Google AI Overviews·ChatGPT·Perplexity·Gemini·Bing Copilot 개별 최적화                         |
| `geo-content`            | E-E-A-T 콘텐츠 품질 평가 요청 시 | custom | Experience/Expertise/Authoritativeness/Trustworthiness 기준 콘텐츠 품질 평가                   |
| `geo-schema`             | Schema.org 구조화 데이터 작업 시 | custom | AI 발견성을 위한 JSON-LD 마크업 감사·생성                                                      |
| `geo-technical`          | 테크니컬 SEO 감사 요청 시        | custom | 크롤러빌리티·인덱서빌리티·보안·성능·SSR 등 GEO 특화 테크니컬 감사                              |
| `geo-compare`            | 월간 GEO 진행 비교 요청 시       | custom | 베이스라인 vs 현재 감사 델타 추적 및 클라이언트 진행 리포트                                    |
| `geo-report`             | GEO 클라이언트 리포트 생성 시    | custom | 감사 결과 종합 클라이언트 대상 리포트(점수·발견·우선순위 액션)                                 |
| `geo-report-pdf`         | GEO 리포트 PDF 변환 요청 시      | custom | pandoc + Chrome headless로 GEO-AUDIT-REPORT.md를 스타일 적용 PDF로 변환                        |
| `geo-proposal`           | GEO 서비스 제안서 생성 요청 시   | custom | 감사 데이터에서 패키지·가격·일정 포함 클라이언트 제안서 자동 생성                              |
| `geo-prospect`           | GEO 프로스펙트/CRM 관리 시       | custom | 리드→Qualified→제안→Won/Lost 파이프라인 CRM                                                    |
| `geo-update`             | GEO 스킬 업데이트 요청 시        | custom | 업스트림 레포에서 GEO 스킬·에이전트·스크립트 최신화                                            |

### 환경·자동화

| 스킬                         | 트리거                        | 소속              | 설명                                                                |
| ---------------------------- | ----------------------------- | ----------------- | ------------------------------------------------------------------- |
| `update-config`              | settings.json 변경 요청 시    | built-in          | 권한, 환경 변수, 훅 등 settings 구성                                |
| `keybindings-help`           | 키바인딩 커스터마이즈 요청 시 | built-in          | `~/.claude/keybindings.json` 수정                                   |
| `fewer-permission-prompts`   | 권한 프롬프트 최소화 요청 시  | built-in          | 자주 쓰는 read-only 명령을 allowlist로 추가                         |
| `loop`                       | 반복 실행 요청 시             | built-in          | 프롬프트/슬래시 명령을 주기적으로 실행                              |
| `git-guardrails-claude-code` | 파괴적 git 명령 차단 셋업 시  | custom            | Claude Code 훅으로 위험한 git 명령(push, reset --hard 등) 사전 차단 |
| `bye`                        | `/bye`                        | custom            | 현재 Claude Code 세션 프로세스와 MCP 자식 프로세스만 종료 (VSCode 확장의 `/exit` 부재 우회) |
| `deploy-egnis-vibe`          | `/deploy-egnis-vibe {주소}`   | custom            | 현재 프로젝트 폴더를 Egnis Vibe(vibe.egnis.net)에 배포해 사내 URL 발급 (명시적 요청 시에만 실행) |
| `scaffold-exercises`         | 코스 연습문제 스캐폴드 시     | mattpocock/skills | 섹션·문제·솔루션·해설 포함 연습문제 디렉토리 구조 생성(린트 통과)   |
| `orca-cli`                   | Orca 워크트리/터미널/브라우저 조작·에이전트 핸드오프 시 | custom | `orca` CLI로 Orca 관리 워크트리·터미널·레포·자동화·내장 브라우저를 조작하고 다른 에이전트에 작업 인계·메시지 전달 |
| `orca-computer-use`          | 로컬 앱 창 GUI 제어가 필요할 때 | custom          | `orca computer`로 네이티브 앱·외부 브라우저 창을 백그라운드에서 조작 (접근성 트리·클릭·타이핑·메뉴·스크린샷), 프로그래매틱 경로가 없을 때만 사용 |

### gstack 전용 (gstack 스택 종속)

gstack의 런타임·인프라(browse 엔진, gstack 브라우저, gbrain, 세션 스토어, iOS 디버그 브리지, gstack 자체 설정)가 있어야 동작하는 스킬. gstack 없이는 의미가 없어 기능 카테고리와 분리한다. 소속은 전부 `gstack`.

#### 브라우저 엔진 (`browse` 기반)

| 스킬                    | 트리거                   | 소속   | 설명                                                          |
| ----------------------- | ------------------------ | ------ | ------------------------------------------------------------- |
| `browse`                | `/browse`                | gstack | 빠른 헤드리스 브라우저로 QA 테스트·사이트 도그푸딩            |
| `qa`                    | `/qa`                    | gstack | 웹 앱 QA 테스트 후 발견된 버그 자동 수정                      |
| `qa-only`               | `/qa-only`               | gstack | 리포트 전용 QA 테스트 (수정 없이 보고만)                      |
| `scrape`                | `/scrape`                | gstack | 웹 페이지에서 데이터 추출                                     |
| `benchmark`             | `/benchmark`             | gstack | browse 데몬 기반 성능 회귀 감지                               |
| `canary`                | `/canary`                | gstack | 배포 후 카나리 모니터링                                       |
| `design-review`         | `/design-review`         | gstack | 디자이너 시각 QA — 시각 불일치·간격·위계·AI 슬롭 탐지 후 수정 |
| `setup-browser-cookies` | `/setup-browser-cookies` | gstack | 실제 Chromium 쿠키를 헤드리스 browse 세션으로 가져오기        |
| `skillify`              | `/skillify`              | gstack | 최근 성공한 `/scrape` 플로우를 영구 브라우저 스킬로 코드화    |

#### gstack 브라우저 앱

| 스킬                  | 트리거                 | 소속   | 설명                                                         |
| --------------------- | ---------------------- | ------ | ------------------------------------------------------------ |
| `open-gstack-browser` | `/open-gstack-browser` | gstack | 사이드바 확장이 포함된 AI 제어 Chromium(GStack Browser) 실행 |
| `pair-agent`          | `/pair-agent`          | gstack | 원격 AI 에이전트를 브라우저에 페어링                         |

#### gbrain (시맨틱 코드 인덱스)

| 스킬           | 트리거          | 소속   | 설명                                                     |
| -------------- | --------------- | ------ | -------------------------------------------------------- |
| `setup-gbrain` | `/setup-gbrain` | gstack | gbrain 설치·초기화(PGLite/Supabase)·MCP 등록             |
| `sync-gbrain`  | `/sync-gbrain`  | gstack | gbrain을 레포 코드와 동기화 + CLAUDE.md 검색 가이드 갱신 |

#### 세이프티·세션 모드

| 스킬              | 트리거             | 소속   | 설명                                                       |
| ----------------- | ------------------ | ------ | ---------------------------------------------------------- |
| `careful`         | `/careful`         | gstack | 파괴적 명령에 대한 안전 가드레일                           |
| `guard`           | `/guard`           | gstack | 풀 세이프티 모드 — 파괴적 명령 경고 + 디렉터리 스코프 편집 |
| `freeze`          | `/freeze`          | gstack | 세션 동안 특정 디렉터리로 편집 제한                        |
| `unfreeze`        | `/unfreeze`        | gstack | `/freeze` 경계 해제                                        |
| `cso`             | `/cso`             | gstack | Chief Security Officer 모드                                |
| `context-save`    | `/context-save`    | gstack | 작업 컨텍스트 저장                                         |
| `context-restore` | `/context-restore` | gstack | `/context-save`로 저장한 컨텍스트 복원                     |
| `learn`           | `/learn`           | gstack | 프로젝트 학습(learnings) 관리                              |

#### iOS 디버그 브리지

| 스킬                | 트리거               | 소속   | 설명                                                        |
| ------------------- | -------------------- | ------ | ----------------------------------------------------------- |
| `ios-qa`            | `/ios-qa`            | gstack | 실기기 SwiftUI iOS 앱 QA                                    |
| `ios-fix`           | `/ios-fix`           | gstack | 자율 iOS 버그 픽서                                          |
| `ios-design-review` | `/ios-design-review` | gstack | 실기기 iOS 앱 시각 디자인 감사                              |
| `ios-sync`          | `/ios-sync`          | gstack | iOS 디버그 브리지를 최신 gstack 템플릿으로 재생성           |
| `ios-clean`         | `/ios-clean`         | gstack | iOS 앱에서 DebugBridge SPM 패키지·`#if DEBUG` 와이어링 제거 |

#### gstack 관리·운영

| 스킬               | 트리거              | 소속   | 설명                                                 |
| ------------------ | ------------------- | ------ | ---------------------------------------------------- |
| `gstack-upgrade`   | `/gstack-upgrade`   | gstack | gstack을 최신 버전으로 업그레이드                    |
| `benchmark-models` | `/benchmark-models` | gstack | gstack 스킬 크로스 모델 벤치마크                     |
| `plan-tune`        | `/plan-tune`        | gstack | 계획 리뷰 질문 민감도 자기튜닝 + 개발자 사이코그래픽 |
| `landing-report`   | `/landing-report`   | gstack | 워크스페이스 인지 ship용 읽기 전용 큐 대시보드       |
| `setup-deploy`     | `/setup-deploy`     | gstack | `/land-and-deploy`용 배포 설정 구성                  |

<!-- AUTO:END skills -->

---

## 훅 (Hooks)

<!-- AUTO:BEGIN hooks -->

| 이벤트         | 실행 명령                                                                                                              | 비동기    | 설명                                                             |
| -------------- | ---------------------------------------------------------------------------------------------------------------------- | --------- | ---------------------------------------------------------------- |
| `ConfigChange` | `"$DOTCLAUDE_DIR/scripts/local-skills-link/local-skills-link.sh"; node "$DOTCLAUDE_DIR/scripts/harness-sync/harness-sync.mjs"` | ❌ (sync) | 설정 변경 시 로컬 스킬 심볼릭 링크 갱신 + HARNESS.md 자동 갱신 (fingerprint로 게이트) |
| `Notification` | `node "$DOTCLAUDE_DIR/scripts/hooks/notify.mjs"`                                                                       | ❌ (sync) | Claude Code 알림 발생 시 notify.mjs 실행                         |
| `Stop`         | `node "$DOTCLAUDE_DIR/scripts/hooks/notify.mjs" "응답이 완료되었습니다"`                                               | ✅ (async) | 응답 완료 시 완료 알림 전송                                      |
| `Stop`         | `node "$DOTCLAUDE_DIR/scripts/hooks/korean-reply-guard.mjs"`                                                           | ❌ (sync) | 응답 종료 시 한국어 응답 규칙 준수 여부 점검                     |
| `PreToolUse`   | `node "$DOTCLAUDE_DIR/scripts/hooks/browser-guard.mjs"`                                                                | ❌ (sync) | 공유 디버깅 Chrome을 교란하는 브라우저 툴(창 리사이즈·탭 닫기·격리 창 등) 호출 차단 |
| `Stop`         | `~/.orca/agent-hooks/claude-hook.sh` (없으면 `{}` 출력 후 종료하는 인라인 래퍼, Windows는 `claude-hook.cmd`)            | ❌ (sync) | 응답 종료 이벤트를 Orca 에이전트 훅으로 전달                     |
| `PreToolUse`   | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                                | ❌ (sync) | 툴 호출 직전 이벤트를 Orca 에이전트 훅으로 전달                  |
| `SessionStart` | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                                | ❌ (sync) | 세션 시작 이벤트를 Orca 에이전트 훅으로 전달                     |
| `UserPromptSubmit` | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                            | ❌ (sync) | 프롬프트 제출 이벤트를 Orca 에이전트 훅으로 전달                |
| `StopFailure`  | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                                | ❌ (sync) | 응답 실패 종료 이벤트를 Orca 에이전트 훅으로 전달                |
| `SubagentStart` | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                               | ❌ (sync) | 서브에이전트 시작 이벤트를 Orca 에이전트 훅으로 전달             |
| `SubagentStop` | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                                | ❌ (sync) | 서브에이전트 종료 이벤트를 Orca 에이전트 훅으로 전달             |
| `TeammateIdle` | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                                | ❌ (sync) | 팀메이트 유휴 이벤트를 Orca 에이전트 훅으로 전달                 |
| `PostToolUse`  | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                                | ❌ (sync) | 툴 호출 완료 이벤트를 Orca 에이전트 훅으로 전달                  |
| `PostToolUseFailure` | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                          | ❌ (sync) | 툴 호출 실패 이벤트를 Orca 에이전트 훅으로 전달                  |
| `PermissionRequest` | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                           | ❌ (sync) | 권한 요청 이벤트를 Orca 에이전트 훅으로 전달                     |
| `PostCompact`  | `~/.orca/agent-hooks/claude-hook.sh` (없으면 stdin만 비우는 인라인 래퍼)                                               | ❌ (sync) | 컴팩션 완료 이벤트를 Orca 에이전트 훅으로 전달                   |
| `Elicitation`  | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                                | ❌ (sync) | MCP 입력 요청(elicitation) 이벤트를 Orca 에이전트 훅으로 전달    |
| `ElicitationResult` | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                           | ❌ (sync) | MCP 입력 요청 결과 이벤트를 Orca 에이전트 훅으로 전달            |
| `SessionEnd`   | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                                | ❌ (sync) | 세션 종료 이벤트를 Orca 에이전트 훅으로 전달                     |
| `PostToolBatch` | `~/.orca/agent-hooks/claude-hook.sh` (동일 인라인 래퍼)                                                               | ❌ (sync) | 툴 배치 완료 이벤트를 Orca 에이전트 훅으로 전달                  |

<!-- AUTO:END hooks -->

---

## MCP 서버 (MCP Servers)

User-scope MCP 서버([`mcp-servers.json`](mcp-servers.json))와 활성 플러그인이 번들한 MCP 서버를 통합한 목록입니다.

<!-- AUTO:BEGIN mcps -->

| 서버              | 타입   | 엔드포인트                             | 설명                                                                   |
| ----------------- | ------ | -------------------------------------- | ---------------------------------------------------------------------- |
| `aws-knowledge`   | http   | `https://knowledge-mcp.global.api.aws` | AWS 공식 문서/지식 베이스 조회                                         |
| `context7`        | http   | `https://mcp.context7.com/mcp`         | 라이브러리/프레임워크 최신 문서 조회 (context7 플러그인 번들)          |
| `chrome-devtools` | stdio  | `npx chrome-devtools-mcp@1.11.0`       | Chrome 브라우저 제어/디버깅/자동화 (chrome-devtools-mcp 플러그인 번들) |
| `playwright`      | stdio  | `npx @playwright/mcp@latest`           | 브라우저 자동화 및 E2E 테스트 (playwright 플러그인 번들)               |
| `figma`           | (번들) | —                                      | Figma 디자인 파일 연동 (figma 플러그인 번들)                           |
| `atlassian`       | (번들) | —                                      | Jira/Confluence 연동 (atlassian 플러그인 번들)                         |
| `notion`          | (번들) | —                                      | Notion 워크스페이스 연동 (notion 플러그인 번들)                        |
| `slack`           | (번들) | —                                      | Slack 워크스페이스 연동 (slack 플러그인 번들)                          |

<!-- AUTO:END mcps -->

---

## 글로벌 인스트럭션 (CLAUDE.md)

```
- 스킬 생성 시 `--path`는 항상 `~/.claude/skills`를 사용할 것
```
