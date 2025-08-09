# 기술 세부 사항

## 로드맵 (Project Roadmap)

### Phase 1: 분석 및 비전 수립 (AI as Analyst)
- 기존 알바몬 웹 페이지의 사용자 플로우, UI/UX의 장단점 및 Pain Point 분석
- 네이티브 앱 관점의 사용자 가치 정의

### Phase 2: 아키텍처 및 UX/UI 디자인 (AI as Architect)
- Riverpod 기반 클린 아키텍처 설계
- 2025 트렌드 기반 UI 컨셉 정리(Glassmorphism는 선택 적용)

### Phase 3: 구현 및 페어 프로그래밍 (AI as Collaborator)
- 핵심 위젯 구현, 기능 단위 커밋, 점진적 완성
- Mock 데이터/임시 API 연동

### Phase 4: 문서화 및 스토리텔링 (AI as Communicator)
- 전체 AI 대화 로그 정리 및 최고의 협업 기록 작성

---

## MVP 범위 (검색 결과 페이지 기능 체크리스트)

- 검색 입력: 키워드 입력, 최근 검색 표시
- 필터: 지역, 직무, 근무기간, 급여, 고용형태, 근무시간
- 정렬: 최신/인기/거리/급여
- 결과 목록: 무한 스크롤(또는 페이지네이션)
- 공고 카드: 제목, 기업명, 지역, 급여, 배지(급구/당일지급 등), 스크랩/즉시지원 버튼
- 상태 UX: 빈 상태/오류 상태 및 재시도 버튼

---

## 실행 방법 (How to Run)

- 환경: Flutter 3.x / Dart 3.x
- 설치: `flutter pub get`
- 실행: `flutter run -d ios` 또는 `flutter run -d android`
- 환경 설정: `lib/config/app_config.dart`에서 Mock 데이터 스위치 제공(예정)

---

## 데이터 전략 (Data Strategy)

- 1단계: 앱 내 Mock JSON으로 네트워크 의존성 제거 및 데모 안정성 확보
- 2단계(옵션): 임시 API 엔드포인트로 대체하여 실제 fetch 흐름 검증

---

## 기술 스택 (Tech Stack)

- 프론트엔드: Flutter / Dart
- 상태 관리: Riverpod
- 백엔드(임시): Mock JSON 또는 간단한 API 서버
- AI 도구: Cursor IDE, Claude Code, Gemini CLI 등

---

## 선택적 고급 기능 (Optional Enhancements)

- AI 커리어 조종사 컨셉 구체화(선택):
  - 이력서/공고 분석, 매칭/설명(XAI) 등은 범위 관리 차원에서 별도 브랜치로 실험
- 자연어 필터 추천 및 검색어 리라이트

---

## 알바몬 모바일 웹 분석 요약 (링크 기반)

- 기준 링크: [https://m.albamon.com/total-search?keyword=%EC%95%8C%EB%B0%94](https://m.albamon.com/total-search?keyword=%EC%95%8C%EB%B0%94)

### 화면 구조(정정 반영)
- 최상단 헤더: [뒤로가기] [검색창] [검색어 지우기(X)] [메뉴(사이드바)]
- 헤더 하위(검색 그룹):
  - 추천 키워드 박스(초보가능/친구와 함께/점심제공 등)
  - 맞춤조건 설정 진입(근무시간/성별/연령/고용형태/키워드/제외 등)
  - 위 두 요소는 검색창과 같은 그룹으로 묶이며, 큰 구분선으로 본문과 분리
- 본문 상단 바:
  - 좌측: 조건에 부합하는 총 공고 건수
  - 우측: 등록일 필터(전체/오늘/3일/7일), 정렬(관련도/최신/거리/급여 등)
- 결과 리스트: 카드형 항목(제목, 기업/지역, 급여, 배지, 스크랩, 즉시지원), 무한 스크롤
- 하단 탭바: 홈, AI추천, 알바지도, 채팅, 마이페이지(일부 화면에서 숨김 → 글로벌 고정 아님)

### 비고
- 문제 접근 방식 가이드에 따라 현재 단계에서는 화면 구성/흐름 분석에 집중하며, 세부 기능 동작의 완벽성은 우선순위에서 낮음

### 앱 구현 시 고려사항
- 성능: 스크롤 최적화, 이미지 지연 로딩, 필터/정렬 변경 시 재활용 리스트 상태 유지
- 접근성: 터치 타겟 크기, 명도 대비, 동적 폰트 크기 대응
- 상태 관리: 검색어/맞춤조건/등록일 필터/정렬/페이지네이션을 Provider 단위로 분리

---

## 구현 계획 (Flutter + Riverpod)

### 네비게이션 구조
- `BottomNavigationBar`: 홈 | AI추천 | 알바지도 | 채팅 | 마이페이지
- 검색 결과 화면은 홈 탭 내 `SearchResultPage`로 구현(탭 숨김 허용)
- 라우트: `/search`, `/filters`(맞춤조건), `/sort`, `/post/:id`

### 데이터 모델
- `JobPosting { id, title, company, location, pay, badges[], postedAt, isScrapped, quickApply }`
- `SearchQuery { keyword }`
- `CustomFilters { workTime[], gender?, age?, employmentTypes[], includeKeywords[], excludeKeywords[] }`
- `PostedDateFilter { type: all|today|within3d|within7d }`
- `SortOption { type: relevance|latest|distance|wage_hour|wage_day|wage_week|wage_month|wage_year|per_case }`
- `PaginationState { page, pageSize, hasMore }`

### Providers (Riverpod)
- `searchQueryProvider(StateProvider<SearchQuery>)`
- `recommendedKeywordsProvider(Provider<List<String>>)`
- `customFiltersProvider(StateNotifierProvider<...>)`
- `postedDateFilterProvider(StateProvider<PostedDateFilter>)`
- `sortOptionProvider(StateProvider<SortOption>)`
- `paginationProvider(StateNotifierProvider<PaginationState>)`
- `jobListProvider(AsyncNotifier<List<JobPosting>>)` → 쿼리/필터/정렬/페이지네이션을 의존성으로 사용, 변경 시 첫 페이지로 리셋
- `bottomBarVisibilityProvider` → 특정 화면에서 숨김 처리

### UI 컴포넌트
- `SearchHeader`: 뒤로가기/검색창/지우기/메뉴
- `RecommendedKeywordsBar`: 토글형 칩 리스트
- `CustomFiltersEntry`: 맞춤조건 요약 + 진입 버튼
- `ResultTopBar`: 좌측 총 건수, 우측 [등록일] 드롭다운 + [정렬] 드롭다운
- `JobCard`: 제목/기업/지역/급여/배지 + 스크랩/즉시지원

### 페이지네이션 & 네트워크
- `ScrollController` + debounce로 하단 근접 시 `paginationProvider.next()` 호출
- 1단계: `assets/mock/jobs.json`에서 페이지 단위로 slice
- 2단계(옵션): 간단한 임시 API로 교체

### 상태 전파 규칙
- 검색어/맞춤조건/등록일/정렬 변경 시 `pagination` 초기화 → `jobListProvider` 재로딩

### 마일스톤(예시)
- D1: 와이어프레임 & 모델/Provider 스켈레톤
- D2: 헤더/추천/맞춤조건 그룹 UI + ResultTopBar
- D3: JobCard 리스트 + 무한 스크롤(Mock)
- D4: 등록일/정렬 드롭다운 동작 + 상태 연동
- D5: 폴리싱(빈/오류 상태, 접근성, 성능)