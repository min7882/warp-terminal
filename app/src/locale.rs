// Korean (ko-KR) UI string constants for personal localization.

// ── Menus ──────────────────────────────────────────────────────────────────
pub const MENU_FILE: &str = "파일";
pub const MENU_EDIT: &str = "편집";
pub const MENU_VIEW: &str = "보기";
pub const MENU_TAB: &str = "탭";
pub const MENU_AI: &str = "AI";
pub const MENU_BLOCKS: &str = "블록";
pub const MENU_DRIVE: &str = "드라이브";
pub const MENU_WINDOW: &str = "윈도우";
pub const MENU_HELP: &str = "도움말";

// ── App menu ────────────────────────────────────────────────────────────────
pub const PREFERENCES: &str = "환경설정";
pub const PRIVACY_POLICY: &str = "개인정보 처리방침...";
pub const DEBUG_SUBMENU: &str = "디버그";
pub const SET_DEFAULT_TERMINAL: &str = "Warp를 기본 터미널로 설정";
pub const LOG_OUT: &str = "로그아웃";

// ── File menu ───────────────────────────────────────────────────────────────
pub const NEW_WINDOW: &str = "새 윈도우";
pub const NEW_TERMINAL_TAB: &str = "새 터미널 탭";
pub const NEW_AGENT_TAB: &str = "새 에이전트 탭";
pub const REOPEN_CLOSED_SESSION: &str = "닫은 세션 다시 열기";
pub const LAUNCH_CONFIGURATIONS: &str = "실행 설정";
pub const OPEN_RECENT: &str = "최근 항목 열기";
pub const SAVE_NEW: &str = "새로 저장...";

// ── Edit menu ───────────────────────────────────────────────────────────────
pub const USE_WARP_PROMPT: &str = "Warp 프롬프트 사용";
pub const COPY_ON_SELECT: &str = "터미널에서 선택 시 자동 복사";
pub const SYNCHRONIZE_INPUTS: &str = "입력 동기화";

// ── View menu ───────────────────────────────────────────────────────────────
pub const TOGGLE_MOUSE_REPORTING: &str = "마우스 리포팅 전환";
pub const TOGGLE_SCROLL_REPORTING: &str = "스크롤 리포팅 전환";
pub const TOGGLE_FOCUS_REPORTING: &str = "포커스 리포팅 전환";
pub const COMPACT_MODE: &str = "컴팩트 모드";

// ── Help menu ───────────────────────────────────────────────────────────────
pub const SEND_FEEDBACK: &str = "피드백 보내기...";
pub const WARP_DOCUMENTATION: &str = "Warp 문서...";
pub const GITHUB_ISSUES: &str = "GitHub 이슈...";
pub const WARP_SLACK_COMMUNITY: &str = "Warp 슬랙 커뮤니티...";

// ── Debug menu strings (toggle pairs) ──────────────────────────────────────
pub const ENABLE_SHELL_DEBUG_MODE: &str = "새 세션에서 셸 디버그 모드 활성화 (-x)";
pub const DISABLE_SHELL_DEBUG_MODE: &str = "새 세션에서 셸 디버그 모드 비활성화 (-x)";
pub const ENABLE_IN_BAND_GENERATORS: &str = "새 세션에서 인밴드 생성기 활성화";
pub const DISABLE_IN_BAND_GENERATORS: &str = "새 세션에서 인밴드 생성기 비활성화";
pub const ENABLE_PTY_RECORDING: &str = "PTY 녹화 모드 활성화 (warp.pty.recording)";
pub const DISABLE_PTY_RECORDING: &str = "PTY 녹화 모드 비활성화 (warp.pty.recording)";
pub const SHOW_INITIALIZATION_BLOCK: &str = "초기화 블록 표시";
pub const HIDE_INITIALIZATION_BLOCK: &str = "초기화 블록 숨기기";
pub const SHOW_IN_BAND_COMMAND_BLOCKS: &str = "인밴드 명령 블록 표시";
pub const HIDE_IN_BAND_COMMAND_BLOCKS: &str = "인밴드 명령 블록 숨기기";
pub const SHOW_SSH_BLOCKS: &str = "Warpify SSH 블록 표시";
pub const HIDE_SSH_BLOCKS: &str = "Warpify SSH 블록 숨기기";
pub const EXPORT_DEFAULT_SETTINGS_CSV: &str = "기본 설정을 CSV로 홈 디렉터리에 내보내기";
pub const MANUALLY_TOGGLE_NETWORK_STATUS: &str = "네트워크 상태 수동 전환";
pub const CREATE_ANONYMOUS_USER: &str = "익명 사용자 생성";

// ── Terminal banners ────────────────────────────────────────────────────────
pub const BANNER_SHELL_SLOW: &str = "셸이 시작하는 데 시간이 걸리고 있습니다...  ";
pub const BANNER_SLOW_BOOTSTRAP_BUTTON: &str = "초기화 블록 표시";
pub const BANNER_COMPLETIONS_NOT_WORKING_1: &str = "자동완성이 작동하지 않는 것 같습니다 (";
pub const BANNER_COMPLETIONS_NOT_WORKING_2: &str = "). 설정에서 tmux warpification을 활성화하면 문제가 해결될 수 있습니다.";
pub const BANNER_COMPLETIONS_SETTINGS_LINK: &str = "설정";
pub const BANNER_COMPLETIONS_MORE_INFO: &str = "자세히 보기";
pub const BANNER_INCOMPATIBLE_SHELL: &str = "셸 설정이 Warp와 호환되지 않습니다...  ";
pub const BANNER_MORE_INFO: &str = "자세히 보기";
pub const BANNER_EMACS_QUESTION_1: &str = "ctrl-a / ctrl-e로 커서를 이동하려고 하셨나요?";
pub const BANNER_EMACS_YES: &str = "예, Emacs 스타일 키 바인딩 사용";
pub const BANNER_EMACS_NO: &str = "아니요, IDE 바인딩 유지";
pub const BANNER_P10K_OLD_1: &str = "Powerlevel10k가 이제 Warp를 지원합니다!  ";
pub const BANNER_P10K_OLD_2: &str = "지원되지 않는 이전 버전을 사용 중인 것 같습니다. ";
pub const BANNER_P10K_INSTRUCTIONS: &str = "이 안내를 따라";
pub const BANNER_P10K_OLD_3: &str = " 최신 버전으로 업데이트하세요.";
pub const BANNER_PURE_UNSUPPORTED: &str =
    "Pure는 Warp에서 아직 지원되지 않습니다. 지원되는 프롬프트 중 하나를 대안으로 사용해 보세요.  ";
pub const BANNER_LEARN_MORE: &str = "자세히 보기";

// ── OS Notifications ────────────────────────────────────────────────────────
pub const NOTIF_LONG_RUNNING_CMD: &str = "Warp가 오래 걸리는 명령이 완료되면 알려줍니다.";
pub const NOTIF_AGENT_COMPLETED: &str = "Warp가 에이전트가 응답을 완료하면 알려줍니다.";
pub const NOTIF_NEEDS_ATTENTION: &str = "Warp가 명령이나 에이전트의 확인이 필요하면 알려줍니다.";
pub const NOTIF_PASSWORD_PROMPT: &str = "Warp가 비밀번호 입력이 필요하면 알려줍니다.";
pub const NOTIF_FINISHED: &str = " 완료됨";
pub const NOTIF_FAILED: &str = " 실패";
pub const NOTIF_BLOCKED: &str = " 차단됨";
pub const NOTIF_WAITING_PASSWORD: &str = "는 비밀번호를 기다리고 있습니다";
pub const NOTIF_LATEST_OUTPUT_PREFIX: &str = "최근 출력: ";
pub const NOTIF_ERROR_PREFIX: &str = "오류: ";

// ── Input hint text ─────────────────────────────────────────────────────────
pub const HINT_CLI_AGENT: &str = "에이전트에게 무엇을 만들지 알려주세요...";
pub const HINT_CLOUD_MODE: &str = "클라우드 에이전트 시작";
pub const HINT_RUN_COMMANDS: &str = "명령어 실행";
pub const HINT_AI_COMMAND_SEARCH: &str = "AI 명령 제안을 보려면 '#'을 입력하세요";
pub const HINT_STEER_AGENT: &str = "실행 중인 에이전트 조종";
pub const HINT_STEER_AGENT_BACKSPACE: &str = "실행 중인 에이전트를 조종하거나, 백스페이스로 종료";
pub const HINT_FOLLOW_UP: &str = "후속 질문 입력";
pub const HINT_FOLLOW_UP_BACKSPACE: &str = "후속 질문을 입력하거나, 백스페이스로 종료";
pub const HINT_WHAT_HAPPENED: &str = "무슨 일이 있었나요?";

// ── Completions/suggestions dropdown ───────────────────────────────────────
pub const SEARCH_QUERIES: &str = "쿼리 검색";
pub const SEARCH_QUERIES_REWIND: &str = "되감기할 쿼리 검색";
pub const SEARCH_CONVERSATIONS: &str = "대화 검색";
pub const SEARCH_SKILLS: &str = "스킬 검색";
pub const SEARCH_MODELS: &str = "모델 검색";
pub const SEARCH_PROFILES: &str = "프로필 검색";
pub const SEARCH_COMMANDS: &str = "명령어 검색";
pub const SEARCH_PROMPTS: &str = "프롬프트 검색";
pub const SEARCH_INDEXED_REPOS: &str = "인덱싱된 저장소 검색";
pub const SEARCH_PLANS: &str = "플랜 검색";

// ── Dynamic enum / completions messages ─────────────────────────────────────
pub const DYNAMIC_ENUM_GENERATE: &str = "다음 명령을 실행하여 목록을 생성하세요:";
pub const DYNAMIC_ENUM_RUN: &str = "명령 실행";
pub const DYNAMIC_ENUM_PENDING: &str = "명령 실행 중...";
pub const DYNAMIC_ENUM_FAILED: &str = "명령 실패";
pub const DYNAMIC_ENUM_NO_RESULTS: &str = "명령 결과 없음";

// ── Terminal key binding descriptions ───────────────────────────────────────
pub const BIND_ALTERNATE_PASTE: &str = "터미널 대체 붙여넣기";
pub const BIND_TOGGLE_CLI_AGENT_RICH_INPUT: &str = "CLI 에이전트 리치 입력 전환";
pub const BIND_WARPIFY_SUBSHELL: &str = "서브셸 Warpify";
pub const BIND_WARPIFY_SSH: &str = "SSH 세션 Warpify";
pub const BIND_ACCEPT_PROMPT_SUGGESTION: &str = "프롬프트 제안 수락";
pub const BIND_COPY_OR_CANCEL: &str = "텍스트 복사 또는 실행 중인 프로세스 취소";
pub const BIND_CANCEL_PROCESS: &str = "실행 중인 프로세스 취소";
pub const BIND_FOCUS_TERMINAL_INPUT: &str = "터미널 입력 포커스";
pub const BIND_PASTE: &str = "붙여넣기";
pub const BIND_COPY: &str = "복사";
pub const BIND_REINPUT_SELECTED: &str = "선택한 명령 재입력";
pub const BIND_REINPUT_SELECTED_ROOT: &str = "선택한 명령을 루트로 재입력";
pub const BIND_FIND_IN_TERMINAL: &str = "터미널에서 찾기";
pub const BIND_BOOKMARK_UP: &str = "위쪽 가장 가까운 북마크 선택";
pub const BIND_BOOKMARK_DOWN: &str = "아래쪽 가장 가까운 북마크 선택";
pub const BIND_TOGGLE_WORKFLOW_MODAL: &str = "팀 워크플로우 모달 전환";
pub const BIND_COPY_GIT_BRANCH: &str = "Git 브랜치 복사";
pub const BIND_CLEAR_BLOCKS: &str = "블록 지우기";
pub const BIND_CURSOR_WORD_LEFT: &str = "실행 중인 명령에서 한 단어 왼쪽으로 커서 이동";
pub const BIND_CURSOR_WORD_RIGHT: &str = "실행 중인 명령에서 한 단어 오른쪽으로 커서 이동";
pub const BIND_CURSOR_HOME: &str = "실행 중인 명령에서 커서를 줄 처음으로 이동";
pub const BIND_CURSOR_END: &str = "실행 중인 명령에서 커서를 줄 끝으로 이동";
pub const BIND_DELETE_WORD_LEFT: &str = "실행 중인 명령에서 왼쪽 단어 삭제";
pub const BIND_DELETE_TO_LINE_START: &str = "실행 중인 명령에서 줄 처음까지 삭제";
pub const BIND_DELETE_TO_LINE_END: &str = "실행 중인 명령에서 줄 끝까지 삭제";
pub const BIND_BACKWARD_TAB: &str = "실행 중인 명령에서 역방향 탭";
pub const BIND_SELECT_PREV_BLOCK: &str = "이전 블록 선택";
pub const BIND_SELECT_NEXT_BLOCK: &str = "다음 블록 선택";
pub const BIND_SHARE_BLOCK: &str = "선택한 블록 공유";
pub const BIND_BOOKMARK_BLOCK: &str = "선택한 블록 북마크";
pub const BIND_FIND_IN_BLOCK: &str = "선택한 블록 내 검색";
pub const BIND_COPY_CMD_AND_OUTPUT: &str = "명령 및 출력 복사";
pub const BIND_COPY_CMD_OUTPUT: &str = "명령 출력 복사";
pub const BIND_COPY_CMD: &str = "명령 복사";
pub const BIND_SCROLL_UP_LINE: &str = "터미널 출력을 한 줄 위로 스크롤";
pub const BIND_SCROLL_DOWN_LINE: &str = "터미널 출력을 한 줄 아래로 스크롤";
pub const BIND_SCROLL_TO_TOP_BLOCK: &str = "선택한 블록의 맨 위로 스크롤";
pub const BIND_SCROLL_TO_BOTTOM_BLOCK: &str = "선택한 블록의 맨 아래로 스크롤";
pub const BIND_SELECT_ALL_BLOCKS: &str = "모든 블록 선택";
pub const BIND_EXPAND_BLOCKS_ABOVE: &str = "위쪽으로 선택한 블록 확장";
pub const BIND_EXPAND_BLOCKS_BELOW: &str = "아래쪽으로 선택한 블록 확장";
pub const BIND_ATTACH_BLOCK_AS_AGENT_CONTEXT: &str = "선택한 블록을 에이전트 컨텍스트로 첨부";
pub const BIND_ATTACH_BLOCK_AS_AGENT_CONTEXT_SHORT: &str = "선택 항목을 에이전트 컨텍스트로 첨부";
pub const BIND_ATTACH_TEXT_AS_AGENT_CONTEXT: &str = "선택한 텍스트를 에이전트 컨텍스트로 첨부";
pub const BIND_ASK_AI_SELECTION: &str = "선택 항목에 대해 Warp AI에게 질문";
pub const BIND_ASK_AI_LAST_BLOCK: &str = "마지막 블록에 대해 Warp AI에게 질문";
pub const BIND_ASK_AI: &str = "Warp AI에게 질문";
pub const BIND_INSERT_CORRECTION: &str = "명령 수정 삽입";
pub const BIND_SETUP_GUIDE: &str = "설정 가이드";
pub const BIND_IMPORT_EXTERNAL_SETTINGS: &str = "외부 설정 가져오기";
pub const BIND_SHARE_SESSION: &str = "현재 세션 공유";
pub const BIND_STOP_SHARING: &str = "현재 세션 공유 중지";
pub const BIND_TOGGLE_BLOCK_FILTER: &str = "선택한 블록 또는 마지막 블록의 필터 전환";
pub const BIND_TOGGLE_STICKY_HEADER: &str = "활성 창의 고정 명령 헤더 전환";
pub const BIND_TOGGLE_AUTOEXECUTE: &str = "자동 실행 모드 전환";
pub const BIND_TOGGLE_QUEUE_PROMPT: &str = "다음 프롬프트 대기열 전환";
pub const BIND_SET_AGENT_MODE: &str = "입력 모드를 에이전트 모드로 설정";
pub const BIND_SET_TERMINAL_MODE: &str = "입력 모드를 터미널 모드로 설정";
pub const BIND_TOGGLE_HIDE_CLI_RESPONSES: &str = "CLI 응답 숨기기 전환";

// ── Workspace key binding descriptions ──────────────────────────────────────
pub const BIND_SWITCH_NEXT_TAB: &str = "다음 탭으로 전환";
pub const BIND_SWITCH_PREV_TAB: &str = "이전 탭으로 전환";
pub const BIND_CREATE_NEW_WINDOW: &str = "새 윈도우 만들기";
pub const BIND_NEW_FILE: &str = "새 파일";
pub const BIND_ZOOM_IN: &str = "확대";
pub const BIND_ZOOM_OUT: &str = "축소";
pub const BIND_RESET_ZOOM: &str = "확대/축소 초기화";
pub const BIND_INCREASE_ZOOM: &str = "확대 단계 늘리기";
pub const BIND_DECREASE_ZOOM: &str = "축소 단계 줄이기";
pub const BIND_RESET_ZOOM_DEFAULT: &str = "확대/축소 기본값으로 초기화";
pub const BIND_INCREASE_FONT: &str = "글꼴 크기 늘리기";
pub const BIND_DECREASE_FONT: &str = "글꼴 크기 줄이기";
pub const BIND_RESET_FONT: &str = "글꼴 크기 초기화";
pub const BIND_RESET_FONT_DEFAULT: &str = "글꼴 크기 기본값으로 초기화";
pub const BIND_SAVE_LAUNCH_CONFIG: &str = "새 실행 설정 저장";
pub const BIND_OPEN_THEME_PICKER: &str = "테마 선택기 열기";
pub const BIND_OPEN_TAB_CONFIGS: &str = "탭 설정 메뉴 열기";
pub const BIND_SWITCH_TAB_1: &str = "1번 탭으로 전환";
pub const BIND_SWITCH_TAB_2: &str = "2번 탭으로 전환";
pub const BIND_SWITCH_TAB_3: &str = "3번 탭으로 전환";
pub const BIND_SWITCH_TAB_4: &str = "4번 탭으로 전환";
pub const BIND_SWITCH_TAB_5: &str = "5번 탭으로 전환";
pub const BIND_SWITCH_TAB_6: &str = "6번 탭으로 전환";
pub const BIND_SWITCH_TAB_7: &str = "7번 탭으로 전환";
pub const BIND_SWITCH_TAB_8: &str = "8번 탭으로 전환";
pub const BIND_SWITCH_TAB_LAST: &str = "마지막 탭으로 전환";
pub const BIND_ACTIVATE_PREV_TAB: &str = "이전 탭 활성화";
pub const BIND_ACTIVATE_NEXT_TAB: &str = "다음 탭 활성화";
pub const BIND_ACTIVATE_PREV_PANE: &str = "이전 창 활성화";
pub const BIND_ACTIVATE_NEXT_PANE: &str = "다음 창 활성화";
pub const BIND_TOGGLE_MOUSE_REPORTING: &str = "마우스 리포팅 전환";
pub const BIND_NEW_TEAM_NOTEBOOK: &str = "새 팀 노트북 만들기";
pub const BIND_NEW_TEAM_NOTEBOOK_MENU: &str = "새 팀 노트북";
pub const BIND_NEW_PERSONAL_NOTEBOOK: &str = "새 개인 노트북 만들기";
pub const BIND_NEW_PERSONAL_NOTEBOOK_MENU: &str = "새 개인 노트북";
pub const BIND_NEW_TEAM_WORKFLOW: &str = "새 팀 워크플로우 만들기";
pub const BIND_NEW_TEAM_WORKFLOW_MENU: &str = "새 팀 워크플로우";
pub const BIND_NEW_PERSONAL_WORKFLOW: &str = "새 개인 워크플로우 만들기";
pub const BIND_NEW_PERSONAL_WORKFLOW_MENU: &str = "새 개인 워크플로우";
pub const BIND_NEW_TEAM_FOLDER: &str = "새 팀 폴더 만들기";
pub const BIND_NEW_TEAM_FOLDER_MENU: &str = "새 팀 폴더";
pub const BIND_NEW_PERSONAL_FOLDER: &str = "새 개인 폴더 만들기";
pub const BIND_NEW_PERSONAL_FOLDER_MENU: &str = "새 개인 폴더";
pub const BIND_CREATE_NEW_TAB: &str = "새 탭 만들기";
pub const BIND_NEW_TERMINAL_TAB: &str = "새 터미널 탭";
pub const BIND_NEW_AGENT_TAB: &str = "새 에이전트 탭";
pub const BIND_NEW_CLOUD_AGENT_TAB: &str = "새 클라우드 에이전트 탭";
pub const BIND_OPEN_LEFT_PANEL: &str = "왼쪽 패널 열기";
pub const BIND_TOGGLE_CODE_REVIEW: &str = "코드 리뷰 전환";
pub const BIND_TOGGLE_CODE_REVIEW_MENU: &str = "코드 리뷰 전환";
pub const BIND_TOGGLE_VERTICAL_TABS: &str = "세로 탭 패널 전환";
pub const BIND_TOGGLE_VERTICAL_TABS_MENU: &str = "세로 탭 패널 전환";
pub const BIND_LEFT_PANEL_AGENT: &str = "왼쪽 패널: 에이전트 대화";
pub const BIND_LEFT_PANEL_EXPLORER: &str = "왼쪽 패널: 프로젝트 탐색기";
pub const BIND_LEFT_PANEL_SEARCH: &str = "왼쪽 패널: 전체 검색";
pub const BIND_LEFT_PANEL_DRIVE: &str = "왼쪽 패널: Warp 드라이브";
pub const BIND_TOGGLE_PROJECT_EXPLORER: &str = "프로젝트 탐색기 전환";
pub const BIND_PROJECT_EXPLORER_MENU: &str = "프로젝트 탐색기";
pub const BIND_OPEN_GLOBAL_SEARCH: &str = "전체 검색 열기";
pub const BIND_GLOBAL_SEARCH_MENU: &str = "전체 검색";
pub const BIND_TOGGLE_WARP_DRIVE: &str = "Warp 드라이브 전환";
pub const BIND_WARP_DRIVE_MENU: &str = "Warp 드라이브";
pub const BIND_TOGGLE_AGENT_CONV_LIST: &str = "에이전트 대화 목록 전환";
pub const BIND_AGENT_CONV_LIST_MENU: &str = "에이전트 대화 목록";
pub const BIND_CLOSE_FOCUSED_PANEL: &str = "포커스된 패널 닫기";
pub const BIND_TOGGLE_COMMAND_PALETTE: &str = "명령 팔레트 전환";
pub const BIND_MOVE_TAB_LEFT: &str = "탭 왼쪽으로 이동";
pub const BIND_MOVE_TAB_RIGHT: &str = "탭 오른쪽으로 이동";
pub const BIND_TOGGLE_KEYBOARD_SHORTCUTS: &str = "키보드 단축키 전환";
pub const BIND_OPEN_KEYBINDINGS_EDITOR: &str = "키 바인딩 편집기 열기";
pub const BIND_TOGGLE_STICKY_CMD_HEADER: &str = "고정 명령 헤더 전환";
pub const BIND_RENAME_TAB: &str = "현재 탭 이름 변경";
pub const BIND_QUIT_WARP: &str = "Warp 종료";
pub const BIND_CLOSE_WINDOW: &str = "윈도우 닫기";
pub const BIND_CLOSE_TAB: &str = "현재 탭 닫기";
pub const BIND_CLOSE_OTHER_TABS: &str = "다른 탭 닫기";
pub const BIND_NOTIFICATIONS_ON: &str = "알림 켜기";
pub const BIND_NOTIFICATIONS_OFF: &str = "알림 끄기";
pub const BIND_LOG_OUT: &str = "로그아웃";

// ── Input key binding descriptions ──────────────────────────────────────────
pub const BIND_SHOW_HISTORY: &str = "기록 표시";
pub const BIND_SHOW_WARP_NETWORK_LOG: &str = "Warp 네트워크 로그 표시";
pub const BIND_CLEAR_SCREEN: &str = "화면 지우기";
pub const BIND_EDIT_PROMPT: &str = "프롬프트 편집";
pub const BIND_COMMAND_SEARCH: &str = "명령어 검색";
pub const BIND_HISTORY_SEARCH: &str = "기록 검색";
pub const BIND_OPEN_COMPLETIONS: &str = "자동완성 메뉴 열기";
pub const BIND_WORKFLOWS: &str = "워크플로우";
pub const BIND_AI_COMMAND_SUGGESTIONS: &str = "AI 명령 제안 열기";
pub const BIND_NEW_AGENT_CONVERSATION: &str = "새 에이전트 대화";
pub const BIND_TRIGGER_AUTO_DETECTION: &str = "자동 감지 시작";
pub const BIND_CLEAR_AI_CONTEXT: &str = "AI 컨텍스트 메뉴 쿼리 초기화";
