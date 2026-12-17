# Starship

[Neovim의 먹색과 옥빛 테마](../nvim/colors/graphite.lua)에 맞춘 두 줄 프롬프트입니다. 첫 줄에는 작업 환경을, 둘째 줄에는 직전 명령의 실패 여부와 입력 기호를 표시합니다. 색상은 [starship.toml](starship.toml)의 `[palettes.graphite]`에서 관리합니다.

```text
~/dotfiles ⎇ main
❯ git status

~/workspace/amr_ws/src ⎇ feat/odom !2 +1 ?1 ↑1
❯ git diff

user@gpu-server ~/workspace/vision ⎇ main (.venv)
exit 127 ❯
```

## 설치와 실행

macOS에서는 `brew install starship`을 실행하십시오. Linux에서는 아래 명령으로 설치하십시오.

```bash
curl -sS https://starship.rs/install.sh | sh
```

설정 파일을 연결하십시오.

```bash
mkdir -p ~/.config
ln -sfn ~/dotfiles/starship/starship.toml ~/.config/starship.toml
```

사용하는 셸에 맞는 초기화 명령을 한 번만 추가하십시오.

```bash
# ~/.bashrc
eval "$(starship init bash)"
```

```zsh
# ~/.zshrc
eval "$(starship init zsh)"
```

새 터미널을 열어 적용하십시오. 이미 초기화한 셸은 다음 프롬프트부터 TOML 변경을 반영합니다.

## 주요 설정

- 전체 경로와 입력 기호 `❯`는 옥빛입니다. 읽기 전용 경로에는 `ro`를 붙입니다.
- SSH 접속 시 `사용자@호스트`를 표시합니다. 활성 Python 가상환경은 `(.venv)`처럼 괄호로 감쌉니다.
- 브랜치 이름 앞에는 `⎇`를 붙이고 detached HEAD에서는 짧은 커밋 해시를 표시합니다. 병합이나 리베이스 중에는 진행 상태도 표시합니다.
- Git 변경 개수는 금색으로 표시합니다. `!` 수정, `?` 미추적, `+` 스테이징, `r` 이름 변경, `x` 삭제, `=` 충돌, `$` stash입니다. 원격과의 차이는 브랜치와 같은 하늘색으로 `↑`와 `↓`를 표시합니다.
- 직전 명령이 실패하면 둘째 줄에서 종료 코드와 입력 기호를 `exit 127 ❯`처럼 산호색으로 표시합니다.
- 명령 실행 시간과 오른쪽 프롬프트는 표시하지 않습니다. 여러 줄 명령을 입력하는 중에는 `..`을 표시합니다.
- Bash에서 `../blesh/blerc`를 사용하면 같은 경로의 이전 프롬프트를 `>`로 줄여 표시합니다.
