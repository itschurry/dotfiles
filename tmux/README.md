# tmux

프로젝트별 세션과 창을 관리하고, Neovim 분할 창과 tmux pane 사이를 같은 키로 이동합니다.

`Ctrl+b`를 눌렀다 놓으면 상태 표시줄에 기능 그룹이 나타납니다. `Ctrl+b` → `?`로 [전체 단축키](KEYMAP.md)를 열고 `Ctrl+b` → `f` → `k`로 현재 서버의 단축키를 검색하십시오.

## 설치와 실행

tmux 3.4 기준입니다. `tmux/tmux.conf`는 설정 파일이고 플러그인은 `~/.tmux/plugins`에 설치합니다.
처음 설치할 때 다음 명령을 실행하십시오.

```bash
ln -sfn ~/dotfiles/tmux/tmux.conf ~/.tmux.conf
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
tmux
```

tmux 안에서 `Ctrl+b`를 눌렀다 놓고 `Shift+i`를 눌러 플러그인을 설치하십시오.
팝업을 사용하려면 tmux를 실행하는 호스트에 `lazygit`과 `lazydocker`를 설치하고 두 실행 파일을 `PATH`에 추가하십시오.
LazyDocker에는 Docker 데몬에 대한 접근 권한이 필요합니다. URL 선택과 단축키 검색에는 `fzf`, 문서 보기에는 `less`, 설정 파일 경로 확인에는 `realpath`가 필요합니다.
`tmux.conf`와 같은 폴더에 `KEYMAP.md`, `README.md`, [key-search.sh](key-search.sh)를 함께 두십시오.

설정을 바꾼 뒤에는 `Ctrl+b` → `r`로 다시 불러오십시오.
포커스 전달 설정을 변경했다면 기존 클라이언트는 분리한 뒤 다시 연결하십시오.
스크롤 기록 50,000줄은 새로 만든 창부터 적용됩니다.

Windows Terminal에서 SSH로 tmux에 접속할 때 배경색 응답(`11;rgb:…`)이 입력줄에 남는 현상을 줄이기 위해 `escape-time`을 100ms로 설정합니다.

## 기능별 접두사

`Ctrl+b` → 그룹 → 동작 순서로 입력하십시오. 예를 들어 창 검색은 `Ctrl+b` → `f` → `w`입니다. 그룹을 선택하면 상태 표시줄에 다음 키가 표시됩니다. `Esc`로 취소하십시오.

| 그룹 | 동작 |
| --- | --- |
| `f` 검색 | `w` 창 · `g` 문자열 · `f` 경로 · `u` URL · `i` IP · `h` 해시 · `d` 숫자 · `G` Git 변경 파일명 · `k` 단축키 |
| `g` 이동 | `s` 세션 목록 · `w` 창 목록 · `p` pane 번호 · `R` 이 문서 |
| `S` 세션 | `c` 생성 · `r` 이름 변경 · `z` / `x` 이전 / 다음 · `l` 직전 세션 · `d` 분리 · `s` 저장 · `R` 복원 |
| `W` 창 | `c` 생성 · `r` 이름 변경 · `m` 이동 · `h` / `l` 이전 / 다음 창과 교환 · `q` 종료 확인 |
| `P` 분할 | `b` 별도 창으로 분리 · `m` / `M` 표시 전환 / 해제 · `e` 크기 균등 조절 · `t` 격자 · `Space` 다음 배치 · `Z` 확대 전환 |

**창 검색은 `f` → `w`, 직전 세션은 `S` → `l`로 변경했습니다.** LazyGit과 LazyDocker는 `Ctrl+b` 다음에 바로 `G`와 `D`를 누르십시오.

## 주요 단축키

아래 표는 `Ctrl+b`를 눌렀다 놓은 다음 입력하는 키입니다.

| 키 | 동작 |
| --- | --- |
| `?` / `g` → `R` | 단축키 / 설정 문서 열기. `/`로 검색하고 `q`로 닫기 |
| `f` → `k` | 단축키 검색. `Enter` 또는 `Esc`로 닫기 |
| `c` | 현재 pane 경로에서 새 창 생성 |
| `v` / `s` | 현재 경로에서 좌우 / 상하 분할 |
| `z` / `x` | 이전 / 다음 창 |
| `Tab` | 직전 창 |
| `w` | 세션과 창 목록 |
| `h/j/k/l` | 왼쪽 / 아래 / 위 / 오른쪽 pane 선택 |
| `H/J/K/L` | 왼쪽 / 아래 / 위 / 오른쪽 pane과 자리 교환 |
| `Ctrl+h/j/k/l` | pane 크기 조절 |
| `Z` | 현재 pane 확대 전환 |
| `p` | pane 번호 표시 및 선택 |
| `q` | 현재 pane 종료 확인. `y`로 종료, Enter로 취소 |
| `G` (`Shift+g`) | 현재 pane 경로에서 LazyGit 팝업 열기 |
| `D` (`Shift+d`) | 현재 pane 경로에서 LazyDocker 팝업 열기 |
| `u` | 현재 화면에서 URL을 찾아 선택 |
| `[` / `]` | 복사 모드 진입 / tmux 버퍼 붙여넣기 |
| `y` / `Y` | 커서가 있는 줄 전체 / 현재 pane 경로 복사 |
| `d` | 세션 분리 |
| `Alt+d` | 분리할 클라이언트 선택 화면 열기 |
| `Ctrl+s` / `Ctrl+r` | 세션 상태 저장 / 복원 |
| `r` | 설정 다시 불러오기 |

LazyGit과 LazyDocker 팝업은 화면 너비와 높이의 90%로 열립니다. 프로그램이 정상 종료되면 원래 화면으로 돌아가고, 오류로 종료되면 메시지를 확인할 수 있도록 팝업이 유지됩니다.

`Alt+h/j/k/l`은 접두 키 없이 Neovim 일반 모드의 분할 창과 tmux pane 사이를 이동합니다.
Ghostty 자체 분할 이동은 `Alt+g`를 누른 뒤 `h/j/k/l`을 누르십시오.
`Ctrl+h/j/k/l`과 `Ctrl+\\`은 접두 키 없이 누르면 실행 중인 프로그램에 전달됩니다.

## 클립보드

복사 모드에서 `v` 또는 `Space`로 문자 선택을 시작하고 이동한 뒤 `y`를 누르십시오. `V`는 줄 선택, `Ctrl+v`는 사각형 선택 전환입니다.
tmux가 마우스 입력을 받는 상태에서는 드래그를 마칠 때도 원문을 복사합니다.
`Ctrl+b` → `y`로 줄을 복사할 때는 셸 프롬프트도 포함될 수 있습니다.

`set-clipboard on`과 OSC 52를 사용합니다. SSH 접속에 사용하는 터미널에서 클립보드 쓰기를 허용하십시오.
로컬에서 새로 복사한 내용을 원격 Neovim에 넣을 때는 입력 모드에서 Ghostty의 붙여넣기 키를 사용하십시오.
tmux 3.4의 OSC 52 읽기는 tmux의 최근 복사 버퍼를 반환합니다.

## 세션과 상태 표시줄

- [먹색과 옥빛](../nvim/colors/graphite.lua) 테마를 사용합니다. 활성 창과 활성 pane의 테두리는 옥빛으로, 접두 키 안내와 복사 모드 표시는 금빛으로 강조합니다.
- 복사 모드의 선택 영역은 어두운 청록색입니다. 검색할 때 현재 결과는 옥빛, 나머지 결과는 금빛으로 표시합니다.
- `tmux-continuum`은 상태 표시줄이 갱신되는 동안 15분 간격으로 세션을 저장하고 tmux 서버가 새로 시작될 때 복원합니다.
- `tmux-resurrect`는 기본 복원 프로그램에 LazyGit을 추가합니다. Neovim의 미저장 변경이나 열린 버퍼 구성을 저장하는 기능은 포함하지 않습니다.
- `focus-events on`으로 포커스 변화를 전달합니다. Neovim은 복귀 시 `checktime`으로 외부 변경을 확인합니다.
- 상태 표시줄에는 호스트, 세션, 작업 폴더, 창, 접두 키 및 복사 모드 상태, 시각과 날짜를 표시합니다. 배터리 잔량은 macOS에서만 표시합니다. Git 정보는 Starship과 Neovim에서 확인하십시오.
- 플러그인은 TPM, tmux-resurrect, tmux-continuum, vim-tmux-navigator, tmux-copycat, tmux-fzf-url입니다.
