🔬 CS-LAB (Computer Science Lab)
이 저장소는 **프로그래밍 기초를 실제 손에 익히기 위한 개인 학습용 실험실(Lab)**입니다.

단순 문법 연습을 넘어 개발 환경 구성, 빌드 자동화, 파일 구조 설계, Git 워크플로우를 체계적으로 익히는 것을 목표로 합니다.

Note: 퀀트 메인 프로젝트인 Deep Alpha 수행을 위한 CS 기초 체력을 다지는 공간입니다.


🎯 저장소 운영 목적
다국어 기초 실습: C, C++, Python, SQL, Java 기초 파일의 체계적 누적

코드 정리 습관: 언어별·주제별 폴더 구조를 엄격히 유지

빌드 산출물 분리: 소스 코드와 실행 파일(.exe)을 분리하여 관리하는 환경 구축

프로세스 기록: GitHub를 단순 결과물이 아닌 학습 과정의 기록 공간으로 활용


📂 폴더 구조 (Directory Structure)
Plaintext

cs-lab/
├─ c/
│  ├─ basics/          # C 기초 문법 연습
│  ├─ pointers/        # 포인터 및 주소 연산 연습
│  ├─ memory/          # 메모리 구조 및 동적 할당
│  └─ cpp/            # C++ 기초 (C 연관 범위 중심)
│     └─ cpp_practice1.cpp
│
├─ python/
│  ├─ basics/          # 변수, 제어문, 함수 기초
│  ├─ data_structures/  # 리스트, 딕셔너리, 스택/큐
│  └─ numpy_pandas/    # 데이터 분석 기초 (Quant 준비)
│
├─ sql/
│  ├─ basics/          # SELECT, WHERE 기초
│  ├─ joins/           # Table Join 실습
│  └─ subqueries/      # 서브쿼리 활용 연습
│
├─ java/               # Java 객체지향 기초 연습
│
├─ tools/              # 빌드 자동화 스크립트
│  ├─ build_c.bat      # C 컴파일 스크립트
│  └─ build_cpp.bat    # C++ 컴파일 스크립트
│
├─ .gitignore          # 환경별 제외 설정 (.exe, .db 등)
└─ README.md           # Repository 가이드


🛠 빌드 및 실행 방식 (Windows / PowerShell)
본 저장소는 소스 폴더의 오염을 방지하기 위해 배치 파일을 통한 빌드 결과물 강제 분리 원칙을 고수합니다.

1. C 언어 빌드
PowerShell

.\tools\build_c.bat .\c\basics\c_practice1.c
성공 시: [OK] Built: "C:\Dev\build\c\c_practice1.exe"

실행: C:\Dev\build\c\c_practice1.exe

2. C++ 언어 빌드
PowerShell

.\tools\build_cpp.bat .\c\cpp\cpp_practice1.cpp
성공 시: [OK] Built: "C:\Dev\build\cpp\cpp_practice1.exe"

실행: C:\Dev\build\cpp\cpp_practice1.exe


⚠️ 빌드 산출물 분리 원칙
이 리포지토리는 Clean Code & Clean Structure를 지향합니다.

No Binary in Git: .exe 파일은 절대 소스 폴더에 생성되지 않습니다.

Local Build Only: 모든 실행 파일은 로컬 디렉토리(C:\Dev\build\...)에서만 관리됩니다.

Git Exclusion: .gitignore를 통해 다음 항목은 형상 관리에서 제외합니다.

실행 파일 (*.exe, *.out)

데이터베이스 파일 (*.db, *.sqlite)

IDE 설정 파일 (.vscode/, .idea/)


✍️ 학습 기록 방침
실행 중심: 모든 코드는 반드시 컴파일 및 실행 결과까지 확인 후 커밋합니다.

문서화: 코드 내 핵심 로직은 주석을 활용하고, 환경 구축 중 발생한 이슈는 추후 별도 문서(docs/)로 정리합니다.

단계별 접근: 기초 문법에서 시작하여 점진적으로 퀀트 알고리즘 구현에 필요한 데이터 처리 능력까지 확장합니다.