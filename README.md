# 초등 연산 앱 구현 결과

## 1) 학년·학기별 연산 단원 구조표 (2022 개정 성취기준 기반 앱 재구성)

| grade | semester | domain | unit_name | achievement_summary | app_level |
|---|---:|---|---|---|---|
| 1 | 1 | 수와 연산 | 9까지의 수와 한 자리 수 덧셈·뺄셈 기초 | 수 개념/순서/모으기·가르기와 한 자리 수 연산 기초 | 수세기, 가르기모으기, 한자리덧뺄 |
| 1 | 2 | 수와 연산 | 10을 넘는 수와 받아올림·받아내림 기초 | 20 이하 수와 10 경계 연산 | 20이하덧셈, 20이하뺄셈, 빈칸식 |
| 2 | 1 | 수와 연산 | 세 자리 수와 두 자리 수 덧셈·뺄셈 | 자릿값 기반 두 자리 수 계산 | 받아올림없음/한번, 받아내림없음/한번 |
| 2 | 2 | 수와 연산 | 곱셈구구와 곱셈 관계 확장 | 곱셈구구 및 기본 곱셈 상황 | 구구연산, 곱셈문장제 |
| 3 | 1 | 수와 연산 | 세 자리 수 연산과 나눗셈 기초 | 세 자리 수 사칙 확장, 나눗셈 의미 | 세자리덧뺄, 두자리×한자리, 기초나눗셈 |
| 3 | 2 | 수와 연산 | 분수·소수의 기초와 사칙 연계 | 분수/소수 기초와 간단 연산 | 단위분수, 소수한자리, 크기비교 |
| 4 | 1 | 수와 연산 | 큰 수, 곱셈·나눗셈 확장 | 큰 수와 곱셈·나눗셈 확장 | 큰수읽기, 두자리×두자리, 나눗셈 |
| 4 | 2 | 수와 연산 | 분수의 덧셈과 뺄셈 | 분모 같은/다른 분수 연산 | 분모같음, 단순통분, 대분수혼합 |
| 5 | 1 | 수와 연산 | 약분·통분과 분수·소수 연산 | 약분/통분 기반 분수·소수 덧뺄셈 | 약분통분, 분수덧뺄, 소수덧뺄 |
| 5 | 2 | 수와 연산 | 분수의 곱셈과 소수의 곱셈 | 분수·소수 곱셈 | 분수곱셈, 소수곱셈, 혼합곱셈 |
| 6 | 1 | 수와 연산 | 분수의 나눗셈과 소수의 나눗셈 | 분수·소수 나눗셈 원리 적용 | 분수나눗셈, 소수나눗셈, 혼합나눗셈 |
| 6 | 2 | 수와 연산 | 비와 비율 연산 강화 | 비/비율/비례식 해결 연산 | 비기초, 비율, 비례식 |

공식 근거: NCIC 초등 수학 성취기준(2022.12) 및 교육부 고시 제2022-33호 [별책 8]의 수와 연산 흐름을 앱 학습 단계로 재구성.

## 2) 앱 기능 명세 요약

- 학년(1~6), 학기(1/2), 단원 선택
- 단원 기준 오늘의 10문제 자동 생성
- 문제별 풀이 캔버스(쓰기/전체지우기)
- 답 입력칸 제출형 자동 채점
- 정오/점수 표시 및 오답 다시풀기
- 자유 연습장 제공
- 학습기록 로컬 저장(Hive)
- 오프라인 중심 동작

## 3) 프로젝트 폴더 구조

```text
assets/data/
  curriculum_map.json
  unit_levels.json
  sample_problem_templates.json
lib/
  app/providers.dart
  data/local_data_source.dart
  domain/models.dart
  features/
    curriculum/selection_flow_screen.dart
    grading/result_screen.dart
    history/history_screen.dart
    home/home_screen.dart
    practice/practice_canvas_screen.dart
    practice/solve_canvas_dialog.dart
    problem_generation/problem_generator.dart
    session/daily_sheet_screen.dart
  main.dart
pubspec.yaml
```

## 4) 필요한 패키지 목록

- `flutter_riverpod`
- `hive`
- `hive_flutter`
- `path_provider`
- `signature`
- `uuid`
- `collection`

## 5) Flutter 전체 코드 파일 생성

핵심 파일은 위 폴더 구조에 모두 생성되어 있으며, 바로 열어 수정/확장할 수 있습니다.

## 6) 실행 방법

1. Flutter SDK 설치 후 PATH 설정
2. 프로젝트 루트에서:
   - `flutter pub get`
   - `flutter run -d android`
3. 첫 실행 시 Hive 박스(`study_records`, `wrong_answer_notes`, `app_settings`)가 자동 생성됩니다.

## 7) 다음 개선 과제

- 문제 유형 확장(문장제/선다형 비중 조절)
- 문제별 풀이 이미지 임시 저장 파일 연동
- 학습 분석 리포트(주간 정확도, 취약 유형)
- TTS(문제 음성 읽기) 옵션 추가
- 교사용 모드(후속 버전)

## 앱 이름 후보 3개

1. 오늘연산 10
2. 아침수학 한장
3. 매일연산 노트
