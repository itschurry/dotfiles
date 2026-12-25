<h1 align="center">dotfiles</h1>

<p align="center">
  먹색과 옥빛 테마로 맞춘 개인 개발 환경 설정.<br>
  Neovim, tmux, Ghostty, Starship, ble.sh, CarryShell 설정을 한 저장소에서 관리합니다.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/platform-macOS%20%7C%20Linux%20%7C%20WSL-2ea889" alt="플랫폼: macOS, Linux, WSL">
  <img src="https://img.shields.io/badge/Neovim-0.12%2B-2ea889" alt="Neovim 0.12 이상">
  <img src="https://img.shields.io/badge/tmux-3.4-2ea889" alt="tmux 3.4">
  <img src="https://img.shields.io/badge/Ghostty-1.3%2B-2ea889" alt="Ghostty 1.3 이상">
</p>

<p align="center">
  <a href="#구성">구성</a> ·
  <a href="#설치">설치</a> ·
  <a href="#시작하기">시작하기</a> ·
  <a href="#단축키">단축키</a> ·
  <a href="#줄-간격">줄 간격</a> ·
  <a href="#구조">구조</a> ·
  <a href="#문서">문서</a>
</p>

## 구성

- **Neovim:** Lua 기반 설정(0.12 이상). 플러그인을 직접 관리하고 지연 로드로 경량화했습니다. `Ctrl+p` 파일 검색, `Ctrl+s` 저장, LSP·포맷터·Treesitter, LazyGit·LazyDocker 팝업을 지원합니다.
- **tmux:** 3.4 기준 설정. 접두 키 `Ctrl+b`를 누르면 상태 표시줄에 다음 키가 표시되며, `Alt+h/j/k/l`로 Neovim 분할 창과 tmux pane 사이를 같은 키로 이동합니다. 복사는 OSC 52를 사용합니다.
- **Ghostty:** 먹색 배경(`#1B1D1D`), 옥빛 커서(`#8ED0C0`), Maple Mono NF Light 14pt, 셀 높이 +30%를 사용합니다. 30초 이상 걸린 명령이 비활성 터미널에서 끝나면 알림을 표시합니다.
- **Starship:** [먹색과 옥빛 테마](nvim/colors/graphite.lua)를 공유하는 두 줄 프롬프트. 첫 줄에 경로·Git 상태·가상환경을, 둘째 줄에 실패 시 종료 코드와 입력 기호를 표시합니다.
- **ble.sh:** Bash에 문법 하이라이트, 히스토리 자동제안, 수동 자동완성 메뉴, prefix/substring 히스토리 검색을 더합니다.
- **CarryShell:** `nvim-graphite` 테마, 글꼴, 투명도, 단축키, 호스트 그룹 설정을 `carryshell/settings.json`에 동기화합니다.
- **clangd · 스크립트:** C/C++ 컴파일 데이터베이스 기본 설정(`clangd/clangd`), catkin `compile_commands.json` 병합 스크립트, Windows Terminal 줄 간격 스크립트를 포함합니다.

## 설치

| 도구 | 버전 / 비고 |
| --- | --- |
| [Neovim](https://neovim.io) | 0.12 이상 |
| [tmux](https://github.com/tmux/tmux) | 3.4 기준, [TPM](https://github.com/tmux-plugins/tpm) 필요 |
| [Ghostty](https://ghostty.org) | 1.3 이상 |
| [Maple Mono NF](https://github.com/subframe7536/maple-font) | `brew install --cask font-maple-mono-nf` |
| [Starship](https://starship.rs) | 최신 버전 |
| [ble.sh](https://github.com/akinomyoga/ble.sh) | Bash 사용 시 선택 |
| `rg`, `fzf`, `lazygit`, `lazydocker` | 검색·팝업용 도구(선택) |

**1. 저장소 받기**

```sh
git clone git@github.com:itschurry/dotfiles.git ~/dotfiles
```

**2. 설정 파일 연결하기**

```sh
mkdir -p ~/.config ~/.config/ghostty
ln -sfn ~/dotfiles/nvim ~/.config/nvim
ln -sfn ~/dotfiles/tmux/tmux.conf ~/.tmux.conf
ln -sfn ~/dotfiles/starship/starship.toml ~/.config/starship.toml
ln -sfn ~/dotfiles/blesh/blerc ~/.blerc
ln -sfn ~/dotfiles/ghostty/config ~/.config/ghostty/config
```

**3. 추가 설치**

<details open>
<summary><b>tmux 플러그인</b></summary>

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

`tmux` 실행 뒤 `Ctrl+b` → `Shift+i`를 눌러 플러그인을 설치하십시오.

</details>

<details>
<summary><b>Starship 초기화</b></summary>

사용하는 셸 설정 파일 끝에 한 번만 추가하십시오.

```sh
# ~/.bashrc
eval "$(starship init bash)"

# ~/.zshrc
eval "$(starship init zsh)"
```

</details>

<details>
<summary><b>ble.sh (Bash)</b></summary>

```sh
git clone --recursive https://github.com/akinomyoga/ble.sh.git /tmp/ble.sh
make -C /tmp/ble.sh
make -C /tmp/ble.sh install PREFIX=~/.local
```

`~/.bashrc` 끝에 `source ~/.local/share/blesh/ble.sh`를 추가하십시오.

</details>

## 시작하기

1. **Neovim을 실행합니다.** 처음 실행하면 `lua/plugins/init.lua`의 플러그인을 자동으로 받습니다. 완료 후 다시 시작하십시오. Treesitter 파서는 `:TSInstallConfigured`로 설치합니다.
2. **tmux를 시작합니다.** `tmux` 실행 후 `Ctrl+b` → `?`로 [단축키 안내](tmux/KEYMAP.md)를 열고, `Ctrl+b` → `f` → `k`로 단축키를 검색합니다.
3. **Ghostty를 엽니다.** macOS는 `open -a Ghostty`, Linux는 `ghostty`로 실행합니다. 설정을 바꾼 뒤에는 `Cmd+R` 또는 `Super+R`로 다시 불러옵니다.
4. **Bash/Zsh 프롬프트를 적용합니다.** 새 터미널을 열거나 `source ~/.bashrc`를 실행하십시오.
5. **CarryShell 설정을 맞춥니다(선택).** CarryShell의 설정 동기화에서 이 저장소의 `carryshell/settings.json`을 사용합니다.

## 단축키

Ghostty, tmux, Neovim에서 비슷한 동작에 같은 계열의 키를 배치했습니다.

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

전체 단축키는 [Neovim 단축키](nvim/KEYMAP.md)와 [tmux 단축키](tmux/KEYMAP.md)에서 확인할 수 있습니다. `LazyGit`과 `LazyDocker` 팝업은 실행 호스트의 `PATH`에 해당 실행 파일이 있어야 합니다.

## 줄 간격

기본 테마는 [먹색과 옥빛](nvim/colors/graphite.lua)입니다. Markdown에서 `,mr`로 최대 120열 읽기 모드를 전환하십시오. SSH 접속 시 줄 간격은 로컬 터미널이 결정합니다.

- Ghostty는 기본 셀 높이를 30% 늘립니다.
- Windows Terminal에서는 SSH 접속 전에 **Windows 쪽 저장소 루트**에서 다음 명령을 실행하십시오.

```powershell
.\scripts\set-windows-terminal-spacing.ps1
```

현재 프로필의 `font.cellHeight`를 `"1.65"`로 지정하는 설정 조각 파일을 따로 저장하므로 기존 `settings.json`과 글꼴은 유지됩니다. Windows Terminal을 다시 시작하면 적용되며, 되돌리려면 출력된 파일만 삭제하십시오.

## 구조

```text
blesh/          ble.sh 설정과 안내
carryshell/     CarryShell 앱 동기화 설정 (settings.json)
clangd/         clangd 기본 설정
ghostty/        Ghostty 설정과 안내
nvim/           Neovim Lua 설정, 테마, 스니펫, 단축키 안내
scripts/        compile_commands.json 병합, Windows Terminal 줄 간격 스크립트
starship/       Starship 프롬프트 설정과 안내
tmux/           tmux 설정, 단축키 검색 스크립트, 단축키 안내
```

## 문서

| 문서 | 내용 |
| --- | --- |
| [Neovim](nvim/README.md) · [단축키](nvim/KEYMAP.md) | 플러그인, LSP, 포맷터, OSC 52, 전체 키맵 |
| [tmux](tmux/README.md) · [단축키](tmux/KEYMAP.md) | 접두 그룹, 세션 복원, 클립보드, 팝업 |
| [Ghostty](ghostty/README.md) | 색상, 글꼴, 셸 통합, 완료 알림 |
| [Starship](starship/README.md) | 프롬프트 구성과 Git 상태 기호 |
| [ble.sh](blesh/README.md) | 자동제안, 자동완성 메뉴, 히스토리 검색 |
