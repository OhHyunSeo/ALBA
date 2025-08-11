# Project Progress & Memory

이 문서는 신규 개발자나 AI 에이전트가 프로젝트의 현재 맥락을 빠르게 파악하도록 돕는 진행 로그이자 요약 메모입니다.

## 1) 한눈에 보기
- 목적: 알바몬 모바일 웹의 검색 결과 페이지를 기능 동등성(MVP) 기준으로 모바일 앱(Flutter)로 재구현
- 참조 링크: https://m.albamon.com/total-search?keyword=%EC%95%8C%EB%B0%94
- 규칙: `.cursor/rules/instructions.mdc` 참고
- 문서: 개요(`README.md`), 기술/로드맵(`TECHNICAL_DETAILS.md`), 체크리스트(`CHECKLISTS.md`)
 - 타임스탬프 표기: KST (UTC+9)

## 2) 현재까지의 결정(Decisions)
- 스택: Flutter + Dart, 상태관리 Riverpod
- 데이터: 1단계 Mock JSON, 2단계 임시 API(옵션)
- 문서 구조: 개요/기술/체크리스트 분리 완료
- 규칙 파일: `.mdc` 방식 채택, 기존 `cursor.json` 제거

## 3) 화면/흐름 분석 요약(핵심만)
- 최상단 헤더: 뒤로가기, 검색창, X(검색어 지우기), 메뉴(사이드바)
- 헤더 하위 그룹: 추천 키워드 박스(초보가능/친구와 함께/점심제공 등), 맞춤조건 설정(근무시간/성별/연령/고용형태/키워드/제외 등) → 큰 구분선으로 본문과 분리
- 본문 상단 바: 좌측 총 공고 건수, 우측 등록일 필터(전체/오늘/3일/7일) + 정렬(관련도/최신/거리/급여 등, 첨부 이미지 5)
- 결과 리스트: 카드(제목, 기업/지역, 급여, 배지, 스크랩, 즉시지원), 무한 스크롤
- 하단 탭바: 홈, AI추천, 알바지도, 채팅, 마이페이지(일부 화면에서 숨김 → 글로벌 고정 아님)
- 가이드 준수: 현재 단계는 "분석/설계" 중심. 세부 기능 동작의 완벽성은 우선순위 낮음

## 4) 다음 단계(Next)
- 와이어프레임: 추천/필터/정렬/리스트/빈상태 구성 확정
- 데이터 모델 확정: JobPosting, Filters(맞춤조건/등록일/정렬), Pagination
- Provider 스켈레톤 구현: `searchQueryProvider`, `customFiltersProvider`, `postedDateFilterProvider`, `sortOptionProvider`, `paginationProvider`, `jobListProvider`
- Mock 데이터: `assets/mock/jobs.json` 추가 및 `pubspec.yaml` 반영 → `jobListProvider`에 바인딩
- UI: 등록일/정렬 드롭다운(모달/바텀시트) 연결, 맞춤조건 설정 화면 라우트(`/filters`) 생성
- 페이지네이션: `ScrollController` + debounce 로드, 상태 변경 시 페이지 리셋 규칙 적용
- 네비게이션: 특정 화면에서 하단 탭 숨김 처리, 라우트(`/search`, `/filters`, `/sort`, `/post/:id`) 연결

## 5) 남은 이슈(Open Questions)
- 정렬/필터의 실제 조합 규칙(우선순위/동시 적용) 정의 필요
- 거리순 정렬 사용 시 위치 권한 플로우 정의
- 스크랩/즉시지원 버튼의 상태 관리 범위(MVP에서 단순 토글로 처리?)

## 6) 오늘의 변경 로그(Changelog)
 - 2025-08-09 21:46 KST : 화면 구조 정정(헤더 구성, 검색 그룹화, 본문 상단 바 좌/우 내용) 및 문서 반영
 - 2025-08-11 23:55 KST : Flutter 프로젝트 초기화, Riverpod 추가, 폴더 구조 생성, `main.dart`를 `ProviderScope`로 감싸고 홈을 `SearchResultPage`로 지정, 검색결과 화면 스켈레톤(UI) 구현, 분석기 경고 정리, iOS 실행 시도(백그라운드)
- 문서 분리: `README.md`(개요), `TECHNICAL_DETAILS.md`(기술), `CHECKLISTS.md`(체크리스트)
- 규칙 추가: `.cursor/rules/instructions.mdc`
- 분석 보정: 추천/맞춤조건/등록일 필터/정렬/하단 탭바 내용 정정
- 진행 메모 파일 신설: `PROGRESS.md`

## 7) 참고 링크
- 문제 접근 방식 가이드: README의 "문제 접근 방식 가이드" 섹션 참고
- 알바몬 모바일 웹: 위 참조 링크
