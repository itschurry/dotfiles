# dotfiles

## 목적

Neovim, tmux, Starship, ble.sh 기반 Bash 입력 환경, Ghostty/WezTerm 터미널 사용 흐름, VS Code, clangd 설정을 관리하는 개인 개발 환경 저장소.

## 설치

```bash
git clone <repo-url> ~/dotfiles
mkdir -p ~/.config
ln -sfn ~/dotfiles/nvim ~/.config/nvim
ln -sfn ~/dotfiles/tmux/tmux.conf ~/.tmux.conf
ln -sfn ~/dotfiles/starship/starship.toml ~/.config/starship.toml
ln -sfn ~/dotfiles/blesh/blerc ~/.blerc
mkdir -p ~/.config/ghostty
ln -sfn ~/dotfiles/ghostty/config ~/.config/ghostty/config
```

Windows WezTerm:

```powershell
New-Item -ItemType SymbolicLink `
  -Path "$env:USERPROFILE\.wezterm.lua" `
  -Target "\\wsl.localhost\Ubuntu-24.04\home\user\dotfiles\wezterm\wezterm.lua" `
  -Force
```

## 실행

Neovim:

```bash
nvim
```

tmux:

```bash
tmux
```

Starship:

```bash
starship prompt
```

ble.sh:

```bash
source ~/.bashrc
```

Ghostty:

```bash
open -a Ghostty
```

WezTerm:

```powershell
wezterm
```

## 디렉터리 구조

```text
.
├── clangd/
│   └── clangd
├── blesh/
│   ├── README.md
│   └── blerc
├── legacy/
│   └── ros-docker/
│       ├── build.sh
│       ├── Dockerfile
│       └── run.sh
├── ghostty/
│   ├── README.md
│   └── config
├── nvim/
│   └── README.md
├── scripts/
│   ├── merge_compile_commands.py
│   └── set-windows-terminal-spacing.ps1
├── starship/
│   ├── README.md
│   └── starship.toml
├── tmux/
│   ├── KEYMAP.md
│   ├── README.md
│   ├── key-search.sh
│   └── tmux.conf
├── wezterm/
│   ├── README.md
│   └── wezterm.lua
└── vscode/
    ├── c_cpp_properties.json
    ├── launch.json
    ├── settings.json
    ├── sftp.json
    └── tasks.json
```

## 주요 설정

- `~/.config/nvim`: `~/dotfiles/nvim`으로 연결
- `~/.tmux.conf`: `~/dotfiles/tmux/tmux.conf`으로 연결
- `~/.config/starship.toml`: `~/dotfiles/starship/starship.toml`으로 연결
- `~/.blerc`: `~/dotfiles/blesh/blerc`으로 연결
- `~/.config/ghostty/config`: `~/dotfiles/ghostty/config`으로 연결
- `%USERPROFILE%\.wezterm.lua`: `wezterm/wezterm.lua`로 연결
- [Starship](starship/README.md)은 Neovim의 옥빛 강조색을 사용합니다. 첫 줄에 전체 경로, Git 상태와 가상환경을 표시하고, 명령이 실패하면 둘째 줄 입력 기호 앞에 종료 코드를 표시합니다.
- ble.sh 세부 설정: `blesh/README.md`
- Bash 입력 개선: 문법 하이라이트, 히스토리 자동제안, 수동 자동완성 메뉴, prefix/substring 히스토리 검색
- [Ghostty](ghostty/README.md)는 먹색 배경과 옥빛 커서, Maple Mono NF Light 14pt, 셀 높이 +30%를 사용합니다. 30초 이상 걸린 명령이 비활성 터미널에서 끝나면 알림을 표시합니다.
- [Neovim](nvim/README.md)은 0.12 이상이 필요합니다. `Ctrl+p`로 파일을 열고 `Ctrl+s`로 저장하십시오. `,?`로 [단축키 안내](nvim/KEYMAP.md)를 엽니다. `,gd`는 정의 이동, `,ff`는 파일 검색, `,bw`는 열린 버퍼 목록, `,Gs`는 Git 변경 파일 목록입니다.
- [tmux](tmux/README.md)는 활성 창과 분할선을 옥빛으로 표시합니다. 접두 키 `Ctrl+b`를 누르면 상태 표시줄에 다음 키가 표시됩니다. `Ctrl+b` → `?`로 [단축키 안내](tmux/KEYMAP.md)를 열고 `Ctrl+b` → `f` → `k`로 단축키를 검색합니다. 새 창은 현재 경로에서 열리며 복사에는 OSC 52를 사용합니다.
- [Neovim](nvim/KEYMAP.md#lazygit과-lazydocker)과 [tmux](tmux/KEYMAP.md#lazygit과-lazydocker)에서 LazyGit과 LazyDocker를 팝업으로 엽니다. 실행 호스트의 `PATH`에 `lazygit`과 `lazydocker`가 있어야 합니다.

## 터미널 줄 간격

Neovim의 기본 테마는 [먹색과 옥빛](nvim/colors/graphite.lua)입니다. Markdown에서 `,mr`로 최대 120열 읽기 모드를 전환하십시오. SSH로 접속할 때 줄 간격은 로컬 터미널에서 결정합니다.

- Ghostty와 WezTerm은 기본 셀 높이를 30% 늘립니다.
- Windows Terminal의 기본 또는 동적 PowerShell 프로필에서는 SSH 접속 전에 **Windows 쪽 저장소 루트**에서 다음 명령을 실행하십시오.

```powershell
.\scripts\set-windows-terminal-spacing.ps1
```

현재 프로필의 `font.cellHeight`를 `"1.65"`로 지정하는 [설정 조각](https://learn.microsoft.com/windows/terminal/json-fragment-extensions)을 별도 파일로 저장합니다. 기존 `settings.json`과 글꼴은 유지합니다. 프로필에 직접 지정한 값이 있으면 해당 값이 우선합니다. Windows Terminal을 다시 시작하십시오. 되돌리려면 명령이 출력한 파일만 삭제하십시오.

## 공통 단축키

| 동작 | Ghostty | tmux | Neovim 일반 모드 |
| --- | --- | --- | --- |
| 이전 / 다음 | `Alt+z/x` 탭 | `Ctrl+b` → `z/x` 창 | `,z` / `,x` 버퍼 |
| 목록 | — | `Ctrl+b` → `w` | `,bw` |
| 단축키 안내 | — | `Ctrl+b` → `?` | `,?` |
| 단축키 검색 | — | `Ctrl+b` → `f` → `k` | `,fk` |
| 설정 문서 | — | `Ctrl+b` → `g` → `R` | `,gR` |
| LazyGit | — | `Ctrl+b` → `G` | `,gG` |
| LazyDocker | — | `Ctrl+b` → `D` | `,gD` |
| 좌우 / 상하 분할 | `Alt+v/s` | `Ctrl+b` → `v/s` | `,v` / `,s` |
| 분할 이동 | `Alt+g` → `h/j/k/l` | `Alt+h/j/k/l` | `Alt+h/j/k/l` |
| 분할 크기 조절 | `Alt+Shift+h/j/k/l` | `Ctrl+b` → `Ctrl+h/j/k/l` | `,` → `Ctrl+h/j/k/l` |
| 닫기 | `Alt+q` | `Ctrl+b` → `q` 확인 후 종료 | `,q` 창 닫기 |

## WezTerm

- WezTerm 세부 설정: `wezterm/README.md`
- WezTerm split 조작:
  - split 이동: `Alt+H/J/K/L`
  - split 생성: `Alt+V/S`
  - split 크기 조절: `Alt+Shift+H/J/K/L`
  - tab 이동: `Alt+Shift+[` / `Alt+Shift+]`
  - 물리 키 위치 기준 tab 이동: `Alt+Shift+LeftBracket` / `Alt+Shift+RightBracket`
  - Linux 키 해석 대응 tab 이동: `Alt+{` / `Alt+}`
  - Windows WSL 기본 실행: `wsl.exe -d Ubuntu-24.04 --cd ~`
  - 제목 표시줄 표시, resize 유지, 반투명 Acrylic 배경
  - 창 제목: `wezterm`으로 고정
  - 탭 제목: Windows는 `Ubuntu`, 그 외 플랫폼은 `wezterm`
- `legacy/ros-docker`: 특정 ROS Docker 환경용 예전 스크립트

## 저장소 이름

권장 GitHub 저장소 이름:

```text
dotfiles
```

GitHub에서 저장소 이름을 `nvim-config`에서 `dotfiles`로 변경한 경우 원격 주소를 갱신하십시오.

```bash
git remote set-url origin git@github.com:itschurry/dotfiles.git
```
