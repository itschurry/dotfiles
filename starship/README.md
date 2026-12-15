# Starship

[Pure 프리셋](https://starship.rs/presets/pure-preset)을 바탕으로 TokyoNight 색상을 적용한 두 줄 프롬프트입니다. `starship/starship.toml`에서 관리합니다.

```text
~/workspace/project main !2 ?1 .venv
❯

~/workspace/project main $2 !1 .venv exit 127
❯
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

- 첫 줄에 SSH 접속 정보, 전체 경로, Git 상태, 활성 Python 가상환경을 표시합니다. 읽기 전용 경로에는 `ro`를 붙입니다.
- 브랜치에 연결된 상태에서는 브랜치 이름을, detached HEAD에서는 짧은 커밋 해시를 표시합니다. 병합이나 리베이스 중에는 진행 상태도 표시합니다.
- Git 변경 개수는 `!` 수정, `?` 미추적, `+` 스테이징, `r` 이름 변경, `x` 삭제, `=` 충돌, `$` stash로 표시합니다. 원격과의 차이는 `↑`와 `↓`로 표시합니다.
- 직전 명령이 실패하면 첫 줄 끝에 `exit 127`처럼 종료 코드를 표시하고 둘째 줄의 입력 기호를 빨간색으로 표시합니다.
- 명령 실행 시간과 오른쪽 프롬프트는 표시하지 않습니다. 여러 줄 명령을 입력하는 중에는 `..`을 표시합니다.
- Bash에서 `../blesh/blerc`를 사용하면 같은 경로의 이전 프롬프트를 `>`로 줄여 표시합니다.
