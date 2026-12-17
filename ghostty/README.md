# Ghostty

로컬 터미널과 SSH 연결에 사용할 글꼴, 셸 통합, 탭과 분할 창 단축키를 `ghostty/config`에서 관리합니다.

## 설치와 실행

Ghostty 1.3 이상과 Maple Mono NF 글꼴을 설치하십시오. macOS의 글꼴 설치 명령입니다.

```bash
brew install --cask font-maple-mono-nf
```

설정 파일을 연결하십시오.

```bash
mkdir -p ~/.config/ghostty
ln -sfn ~/dotfiles/ghostty/config ~/.config/ghostty/config
```

macOS에서는 `open -a Ghostty`, Linux에서는 `ghostty`로 실행하십시오.
설정을 변경한 뒤 `Cmd+R` 또는 `Super+R`로 다시 불러오십시오. 새 셸 통합은 새 탭을 열어 적용하십시오.

## 단축키

| 키 | 동작 |
| --- | --- |
| `Alt+z` / `Alt+x` | 이전 / 다음 탭 |
| `Alt+t` | 새 탭 |
| `Alt+v` / `Alt+s` | 오른쪽 / 아래 분할 생성 |
| `Alt+g` → `h/j/k/l` | Ghostty 분할 창을 왼쪽 / 아래 / 위 / 오른쪽으로 이동 |
| `Alt+Shift+h/j/k/l` | 분할 크기 조절 |
| `Alt+Enter` | 현재 분할 확대 전환 |
| `Alt+e` | 분할 크기 균등화 |
| `Alt+q` | 현재 분할 창 닫기 |
| `Cmd+백틱` | macOS 빠른 터미널 전환 |

`Alt+h/j/k/l`은 tmux와 Neovim의 통합 이동에 전달됩니다.
탭 이동 키는 Ghostty가 먼저 처리합니다. ble.sh의 기본 Emacs 모드에서 문자까지 삭제하거나 이름으로 명령을 실행하려면 각각 `Esc` 다음 `z` 또는 `x`를 누르십시오.

## 주요 설정

- [먹색과 옥빛](../nvim/colors/graphite.lua) 테마의 배경색 `#1B1D1D`와 커서 색상 `#8ED0C0`을 사용합니다. ANSI 16색은 [config](config)에 직접 지정합니다.
- tmux와 동일하게 선택 영역은 어두운 청록색, 현재 검색 결과는 옥빛, 나머지 검색 결과는 금빛으로 표시합니다.
- 배경 불투명도는 0.9, 비활성 분할 불투명도는 0.6입니다. 배경 흐림을 사용합니다.
- Maple Mono NF Light 14pt, 셀 높이 +30%입니다. 글자 획 두껍게 처리와 합자는 사용하지 않습니다.
- `shell-integration = detect`로 Bash와 Zsh를 감지합니다. 커서는 막대 모양이며 새 탭은 현재 작업 경로를 상속합니다.
- 30초 이상 걸린 명령이 끝날 때 해당 터미널에 포커스가 없으면 알림을 표시합니다. SSH나 tmux 안에서는 명령 시작·종료 신호가 Ghostty까지 전달되어야 합니다.
- 클립보드 읽기와 쓰기를 허용하며 마우스로 텍스트를 선택하면 클립보드로 복사합니다.
