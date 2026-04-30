// Korean (ko-KR) UI string constants for personal localization.
// Only covers strings that are hardcoded; action-description strings
// (fetched via ctx.description_for_custom_action) are defined elsewhere.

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
