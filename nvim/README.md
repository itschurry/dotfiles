# Neovim Config

Neovim용 Lua 설정입니다. 플러그인은 `site/pack/plugins/start`, `site/pack/plugins/opt`에 직접 설치합니다.

일반 모드에서 `,?`로 [전체 단축키](KEYMAP.md)를, `,gR`로 이 설정 안내를 여십시오. 두 문서 모두 `q`로 닫습니다.

## 자주 쓰는 작업

일반 모드에서 **`,` → 기능 그룹 → 동작** 순서로 입력하십시오. `,` 다음에 잠시 기다리면 which-key가 그룹과 키를 표시합니다. 등록된 키는 `,fk`로 검색하십시오.

| 그룹 | 주요 단축키 |
| --- | --- |
| `,g` 이동 | `,gd` 정의 · `,gi` 구현 · `,gt` 타입 정의 · `,gr` 참조 · `,gf` 커서 아래 파일 · `,gn` 트리에서 현재 파일 |
| `,g` 도구와 문서 열기 | `,gG` LazyGit · `,gD` LazyDocker · `,gR` README |
| `,f` 검색 | `,ff` 파일명 · `,fg` 프로젝트 본문 · `,fw` 커서 아래 단어 · `,f/` 현재 파일 · `,fo` 최근 파일 · `,fR` 직전 검색 |
| `,b` 버퍼 | `,bw` 최근 사용 순 목록 · `,bb` 문자로 선택 · `,bd` 닫기 · `,bc` 비교 · `,bp` 상대 경로 복사 · `,bP` 절대 경로와 줄 번호 복사 |
| `,c` 코드 | `,cr` 이름 변경 · `,ca` 코드 액션 · `,cs` 함수 인자 · `,cf` 포맷 |
| `,G` Git | `,Gs` 변경 파일 · `,Gp` 변경 구간 미리보기 · `,Gd` 변경 표시 전환 |
| `,p` 프로젝트 | `,pb` 빌드 · `,pc` 정리 · `,pu` 업로드 · `,pd` 다운로드 |
| `,r` REST | `,rr` 요청 전송 · `,rl` 마지막 요청 재전송 · `,re` 환경 파일 선택 |
| `,m` Markdown | `,mr` 읽기 모드 · `,mt` 렌더링 전환 · `,mp` 미리보기 |
| `,F` Flutter | `,Fr` 실행 · `,FR` Hot Reload · `,FS` Hot Restart · `,Fq` 종료 |

**`,gd`는 정의 이동, `,gD`는 LazyDocker, `,Gd`는 Git 변경 표시입니다.** LSP 이동 키는 언어 서버가 연결된 버퍼에서 사용할 수 있습니다.

- `Ctrl+p`로 파일을 검색하고 `Ctrl+s` 또는 `,w`로 저장하십시오. `,n`은 파일 트리, `,t`는 심볼 탐색기를 전환합니다.
- `,z` / `,x`로 이전 / 다음 버퍼로 이동하십시오. `,d`와 `,bd`는 창 배치와 탐색기 폭을 유지하며 버퍼를 닫습니다. 마지막 파일을 닫으면 빈 편집 버퍼가 남습니다. 미저장 변경이 있으면 저장, 버리기, 취소 중 선택하십시오.
- `:q`, `:x`, `:wq`, `,q`로 마지막 편집 창을 닫으면 같은 탭의 탐색기도 닫힙니다. 다른 탭이 없으면 Neovim을 종료합니다.
- `:bd`와 `:bdelete`는 기본 동작을 유지합니다. 탐색기에서는 `,d`와 `,bd`가 동작하지 않습니다. 트리는 `q` 또는 `,n`으로 닫으십시오.
- 검색 창에서 `Ctrl+n` / `Ctrl+p`로 이동하고 `Enter`로 열거나 `Esc`로 닫으십시오. `Tab`으로 항목을 표시한 뒤 `Ctrl+q`로 Quickfix에 보냅니다. 선택 표시가 없으면 전체 결과를 보냅니다.
- 자동 완성은 `Ctrl+Space`로 열고 `Tab` / `Shift+Tab`으로 후보를 선택한 뒤 `Enter`로 확정하십시오. 완성 창이 닫혀 있으면 `Tab`은 일반 들여쓰기입니다. 방향키는 커서 이동, `Ctrl+k` / `Ctrl+j`는 스니펫 이동입니다.
- `[d` / `]d`로 이전 / 다음 진단으로 이동합니다. `,e`는 현재 줄 진단, `,E`는 전체 진단 목록입니다.
- 마우스로 코드와 탭을 선택하고 분할 경계를 조절합니다. 터미널 자체 텍스트 선택은 `Shift`를 누르고 드래그하십시오.

### 파일/폴더 정리

플러그인을 업데이트한 뒤에는 트리에서 `?`로 실제 키를 확인하십시오.

| 트리 키 | 동작 |
| --- | --- |
| Enter / `o` | 파일 열기 / 폴더 펼치기 |
| `a` | 파일 생성 (끝에 `/`를 붙이면 폴더) |
| `e` | 이름 변경 (확장자 유지) |
| `r` | 전체 파일명 변경 (확장자 포함) |
| `x` → 목적지 폴더에서 `p` | 잘라내기 → 이동 |
| `c` → 목적지 폴더에서 `p` | 복사 → 붙여넣기 |
| `m` | 선택 표시/해제 (여러 항목 또는 `V` 범위 선택 후 사용) |
| `bmv` | 표시한 항목을 일괄 이동: 목적지 폴더에서 실행하고 경로 확인 후 Enter |
| `mc` | 모든 선택 표시 해제 (이 설정의 추가 키) |
| `H` / `I` | 숨김 파일 / Git ignored 파일 표시 토글 |
| `h` / `l` | 상위 폴더를 루트로 / 선택한 폴더를 루트로 |
| Backspace | 현재 폴더 접고 부모로 이동 |
| `q` | 탐색기 닫기 |

여러 파일은 각각 `m`으로 표시한 뒤 목적지 폴더에서 `bmv`를 누르십시오.
경로를 확인하고 Enter로 이동하거나 Esc로 취소하십시오. 남은 표시는 `mc`로 해제합니다.
왼쪽 탐색기로 이동하려면 `,h`를, 현재 파일을 탐색기에서 바로 찾으려면 `,gn`을 누르십시오.

기본적으로 숨김 파일은 숨기고 Git이 무시하는 일반 파일은 표시합니다. `.git`에는 별도 제외 필터가 적용됩니다.
`H`로 숨김 파일, `I`로 Git 무시 파일, `U`로 사용자 제외 필터 표시를 전환하십시오.
트리는 루트를 유지하며 현재 파일을 따라갑니다. `L`로 빈 중간 폴더 묶음을 전환하십시오.
파일과 닫힌 폴더에는 오류·경고를, 저장하지 않은 파일에는 수정 표시를 붙입니다.

## 설치

```bash
cd /tmp
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
hash -r
nvim --version | head -n 1
```

이 설정은 Neovim **0.12 이상**을 사용합니다. macOS에서는 다음 도구를 설치하십시오.

```sh
brew install neovim ripgrep node luarocks tree-sitter
```

Linux에서는 Neovim 0.12 이상을 설치한 뒤 다음 명령을 실행하십시오.

```sh
sudo apt install git curl gcc luarocks ripgrep npm
npm install -g tree-sitter-cli
```

```sh
git clone git@github.com:itschurry/dotfiles.git ~/dotfiles
mkdir -p ~/.config
ln -sfn ~/dotfiles/nvim ~/.config/nvim
nvim
```

처음 실행하면 `lua/plugins/init.lua`에 정의된 플러그인을 자동 설치합니다. 설치가 끝나면 Neovim을 다시 시작하십시오.
시작 때 필요 없는 플러그인은 `site/pack/plugins/opt`에 두고 사용할 때 `packadd`로 로드합니다.
`blink.cmp`는 v1 태그의 prebuilt fuzzy matcher를 받기 때문에 `git`, `curl`이 필요합니다.
Rust matcher를 명시적으로 사용하며 바이너리가 준비되지 않으면 오류를 표시합니다.
프로젝트 문자열 검색은 `rg` (`ripgrep`)가 필요합니다.
LazyGit과 LazyDocker 팝업은 Neovim 내장 터미널을 사용합니다. 사용할 프로그램의 실행 파일(`lazygit`, `lazydocker`)을 `PATH`에 추가하십시오. LazyDocker는 Docker 데몬에 접근할 수 있어야 합니다.
Treesitter parser 설치는 `tree-sitter` CLI와 C 컴파일러가 필요합니다.
`rest.nvim`은 `curl`과 LuaRocks 의존성(`mimetypes`, `xml2lua`)이 필요합니다.
이 설정은 Neovim 데이터 경로 아래 `rocks` 트리를 Lua module path로 추가합니다.

```sh
NVIM_DATA="$(nvim --headless +'lua io.write(vim.fn.stdpath("data"))' +qa)"
luarocks --lua-version=5.1 --tree "$NVIM_DATA/rocks" install mimetypes
luarocks --lua-version=5.1 --tree "$NVIM_DATA/rocks" install xml2lua
```

`npm`을 사용하지 않는 환경에서는 다음 명령으로 설치하십시오.

```sh
cargo install tree-sitter-cli
```

Treesitter 파서는 시작할 때 자동 설치하지 않습니다. 전체 파서를 처음 설치하거나 재설치할 때 다음 명령을 실행하십시오.

```vim
:TSInstallConfigured
```

Dart와 HTTP 파서만 빠져 있다면 `:TSInstall dart http`로 두 개만 설치하십시오. 설치 과정에서 파서를 컴파일합니다.

포맷터는 `:ConformInfo`에서 확인하고 필요한 도구만 설치하십시오.

```vim
:MasonInstall stylua ruff clang-format cmakelang jq yamlfmt
```

`lua-language-server`, `bash-language-server`를 포함한 관리 대상 LSP 서버는 Mason이 자동으로 설치합니다.
Mason 서버 설치에는 `npm`/`node` 등이 필요하며 `:Mason`에서 설치 상태를 확인할 수 있습니다.
`clangd`는 PATH에서 실행할 수 있도록 준비하고, C/C++ 프로젝트의 `.clangd`와 `compile_commands.json`을 확인하십시오.
플러그인·서버 설치가 끝난 뒤 다시 시작하면 해당 파일을 열 때 연결됩니다.

## 실행

```sh
nvim
```

플러그인 업데이트:

```vim
:PlugUpdate
```

브랜치를 지정한 플러그인은 upstream의 강제 푸시도 반영하도록 원격 브랜치를 강제 동기화합니다.
플러그인 저장소에서 직접 만든 로컬 커밋은 유지하지 않습니다.

### SSH 클립보드

`SSH_CONNECTION`이 설정된 SSH 세션에서는 Neovim 내장 OSC 52를 사용합니다.
`yy` 또는 Visual 선택 후 `y`로 복사하면 로컬 터미널의 클립보드로 전송합니다.

서버에서 설정을 갱신한 뒤 Neovim을 다시 시작하십시오.

```sh
cd ~/dotfiles
git pull --ff-only
nvim
```

Ghostty의 `clipboard-write = allow`와 tmux의 `set-clipboard on`이 필요합니다.
tmux 3.4에서 `p`와 `,P`가 읽는 OSC 52 응답은 tmux의 최근 복사 버퍼입니다.
로컬에서 새로 복사한 텍스트는 입력 모드에서 터미널 붙여넣기 키로 넣으십시오.
SSH 밖에서는 시스템 클립보드를 사용합니다.

## 디렉터리 구조

```text
init.lua
colors/graphite.lua       CodeReader의 먹색과 옥빛 테마
lua/core/                 기본 옵션, 키맵, autocommand, 프로젝트 설정
lua/plugins/init.lua      플러그인 설치/업데이트
lua/plugins/ui/           화면, 트리, 상태줄, 대시보드
lua/plugins/editor/       포맷, 폴딩, Treesitter, Markdown 렌더링
lua/plugins/editor/rest.lua REST API 요청 실행
lua/plugins/completion/   자동완성, 스니펫
lua/plugins/language/     LSP, Flutter
lua/plugins/navigation/   Telescope 탐색
snippets/                 파일 형식별 스니펫(JSON)
lua/utils/                버퍼 닫기, 빌드, rsync, 터미널 유틸
```

## 주요 설정

- Leader: `,`
- 클립보드: `unnamed,unnamedplus`. SSH 접속 시 `SSH_CONNECTION`으로 감지하고 내장 OSC 52 provider를 지정해 로컬 터미널 클립보드와 연결합니다.
- 단축키 안내: `which-key.nvim`. Leader(`,`)나 단축키 접두 키를 누르고 300ms 기다리면 화면 아래에 후속 키 목록이 표시됩니다. `Esc`로 닫습니다.
- 기본 테마는 CodeReader의 [먹색과 옥빛](colors/graphite.lua)입니다. 먹색 배경(`#1B1D1D`), 본문(`#E6E4DC`), 옥빛 강조색(`#8ED0C0`)과 구문별 색상을 사용합니다. 설정을 갱신한 뒤 Neovim을 다시 시작하십시오.
- 화면: true color, 현재 줄/줄 번호 강조, 고정 1컬럼 Git/진단 gutter, 팝업 투명도 제거.
- 줄 간격은 [로컬 터미널](../README.md#터미널-줄-간격)에서 설정합니다. SSH와 tmux에서도 접속한 컴퓨터의 터미널 설정을 사용합니다.
- 상태줄: 분할 창 전체에서 하나만 표시, 구분 장식 제거, 파일 경로는 작업 디렉터리 기준 상대 경로.
- 편집: 마우스 활성화, 새 분할은 오른쪽/아래, 코드 자동 줄바꿈 비활성화. Markdown/텍스트/커밋 메시지는 단어 단위 줄바꿈.
- 수정 보존: 지속 undo (`stdpath("state")/undo`), 닫기 전 저장 확인. 외부 수정은 창 복귀 시 확인하며 저장하지 않은 변경은 자동으로 덮어쓰지 않습니다.
- 여백: Tab·줄 끝 공백·non-breaking space만 표시. 복사한 영역은 150ms 강조.
- 파일과 본문 검색은 `rg`로 숨김 파일을 포함하고 Git 무시 규칙을 유지합니다. `node_modules`, `.git`, `build`, `install`, `log`, `.venv` 디렉터리는 검색에서 제외합니다. 이 필터는 열린 버퍼, Git 목록, 참조, 진단에 적용하지 않습니다.
- Git: 변경 gutter는 유지하고 현재 줄 blame 문구는 기본 숨김. 필요할 때 `:Gitsigns toggle_current_line_blame`으로 토글.
- 들여쓰기: 얇고 낮은 대비의 세로 가이드. 현재 scope의 시작/끝 밑줄은 표시하지 않음.
- BufferLine 구분선: 얇은 선(`thin`). 탭의 닫기 버튼과 중간/오른쪽 클릭 지원, 수정된 파일은 저장 확인.
- 로딩 정책:
  - 파일 없이 시작하면 Alpha가 초기 빈 버퍼를 대시보드로 재사용합니다. 탐색기에서 첫 파일을 열면 버퍼 목록에 빈 `[No Name]` 항목이 남지 않습니다. LSP와 자동 완성, 추가 UI 설정은 지연 로드합니다.
  - 파일 시작: 테마를 먼저 적용하고 LSP/자동완성/Markdown은 즉시 로드, UI/탐색/indent는 지연 로드합니다.
- 플러그인 배치: 자동 로드가 필요한 최소 플러그인만 `start`에 두고, 테마/LSP/완성/UI/탐색 플러그인은 `opt`에 둔 뒤 설정 파일에서 `packadd`로 로드합니다.
- Lua Treesitter parser: Neovim 번들 parser를 우선 사용합니다. `nvim-treesitter` 안의 오래된 prebuilt parser가 런타임 query와 충돌하는 걸 막기 위해서입니다.
- Treesitter query 경로: 설치한 parser는 `site/queries`의 query를, Neovim 내장 parser는 내장 query를 사용합니다. `opt/nvim-treesitter/runtime`을 `runtimepath`에 추가하면 내장 parser와 query 버전이 어긋날 수 있습니다.
- Treesitter 로딩: 파일 시작처럼 `FileType` 이벤트 뒤에 Treesitter 설정이 로드돼도 현재 버퍼에 바로 적용합니다.
- Treesitter 설치: `:TSInstallConfigured`는 parser와 query를 같이 맞추기 위해 설정된 언어를 강제 재설치합니다.
- Shell Treesitter: `sh`, `zsh` filetype은 `bash` parser로 처리합니다.
- LSP: `mason.nvim`, `nvim-lspconfig`, Neovim LSP API
  - Mason은 빠진 서버가 있거나 `:Mason` 계열 명령을 실행할 때만 로드합니다.
  - 활성 서버: `clangd`, `pyright`, `dockerls`, `jsonls`, `yamlls`, `lua_ls`, `bashls`
  - `clangd` compile database 위치는 프로젝트별 `.clangd` 설정을 따릅니다.
  - Flutter를 포함한 모든 서버에 동일한 탐색/문서/이름 변경 키맵 적용.
  - 진단: gutter·밑줄은 유지, 현재 줄에만 오류/경고 문구 표시. 입력 중에는 진단 표시를 갱신하지 않습니다.
- Flutter: `flutter-tools.nvim`
  - `dartls`는 `flutter-tools.nvim`이 관리합니다.
  - Flutter SDK는 `flutter` 명령이 PATH에 있는 머신에서만 로드합니다.
- 자동완성: `blink.cmp` v1.10.2, Neovim 내장 스니펫(`vim.snippet`)
  - 스니펫은 `snippets/<filetype>.json`에 추가하십시오.
  - 첫 후보 자동 선택과 선택 중 코드 삽입을 끄고, 직접 선택 후 Enter로 확정.
  - 완성창은 최대 10줄, 종류 아이콘·이름·출처 표시. 선택한 후보 문서는 250ms 후 자동 표시.
  - 완성/문서/진단 팝업은 둥근 테두리, 알림은 이동 애니메이션 없이 표시.
- 저장 시 포맷: `conform.nvim`
  - Lua: `stylua`
  - Python: `ruff format`
  - C/C++: `clang-format`
  - CMake: `cmake-format`
  - JSON: `jq`
  - YAML: `yamlfmt`
- Markdown 보기: `render-markdown.nvim`
  - Markdown은 절대 줄 번호를 사용합니다. 제목과 인라인 코드에는 배경 없이 옥빛 글자를 표시하고 목록 기호는 회색으로 표시합니다.
  - `,mr`로 읽기 모드를 전환하십시오. 줄 번호와 표시 열을 숨기고 본문을 최대 120열로 가운데에 배치합니다. 화면에서만 줄을 바꾸며 파일 내용은 유지합니다.
  - 토글: `<leader>mt`
  - 분할 미리보기: `<leader>mp`
  - 명령어: `:RenderMarkdown toggle`, `:RenderMarkdown preview`
- REST API 클라이언트: `rest.nvim`
  - `.http`, `.rest` 파일을 `http` filetype으로 엽니다.
  - 요청 실행: `<leader>rr`, `:Rest run`
  - 마지막 요청 재실행: `<leader>rl`, `:Rest last`
  - env 파일 선택: `<leader>re`, `:Rest env select`
- 주석: `<leader>/`, `<M-/>` 모두 Neovim 내장 줄 주석 토글 (Normal/Visual), Neovim 0.10 이상 필요
- 파일 탐색: `<leader>n` (`nvim-tree`, 왼쪽 40열, 파일을 열어도 유지)
- 심볼 탐색: `<leader>t` (Aerial)
- Alpha 대시보드: `ItsChurry Lab` 로고, 작업 버튼, 현재 경로/버전 footer 표시
- UI 효과: `noice.nvim`, `nvim-notify`
  - command-line 입력은 popup UI로 표시합니다.
- tmux와 맞춘 창 조작:
  - `<leader>v`: 좌우 split
  - `<leader>s`: 상하 split
  - `<leader>h/j/k/l`: split 이동
  - `<leader><C-h/C-j/C-k/C-l>`: split 크기 조절

## 단축키

Leader 키는 `,`입니다. [기능별 접두사](KEYMAP.md#기능별-접두사)에서 그룹별로 확인하십시오.

### 기본

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader><Space>` | 검색 강조 해제 |
| Normal | `<leader>N` | 줄 번호/상대 줄 번호 토글 |
| Normal | `<leader>W` | 현재 창의 자동 줄바꿈 전환 |
| Normal | `<leader>u` | redo |
| Normal/Insert/Visual | `<C-s>` | 저장 (Insert 모드는 유지, Visual은 선택 해제) |
| Visual | `<` / `>` | 들여쓰기 변경 후 선택 유지 |
| Normal/Visual | `<leader>y` | 시스템 클립보드로 yank |
| Normal | `<leader>P` | 시스템 클립보드에서 paste |

### 창/버퍼

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader>z` | 이전 버퍼로 이동 |
| Normal | `<leader>x` | 다음 버퍼로 이동 |
| Normal | `<leader>bd` 또는 `<leader>d` | 편집 창과 탐색기 폭을 유지하며 현재 버퍼 닫기 |
| Normal | `<leader>bw` | 열린 버퍼 목록 검색 (Telescope, 최근 사용 순서) |
| Normal | `<leader>bb` | BufferLine 버퍼 선택 |
| Normal | `<leader>bD` | BufferLine 버퍼 선택 후 닫기 |
| Normal | `<leader>bo` | 현재 버퍼만 남기고 닫기 |
| Normal | `<leader>bL` | 현재 버퍼 왼쪽 버퍼 닫기 |
| Normal | `<leader>bR` | 현재 버퍼 오른쪽 버퍼 닫기 |
| Normal | `<leader>bc` | 버퍼 두 개 비교 |
| Normal | `<leader>bp` | 현재 작업 디렉터리 기준 파일 상대 경로 복사 |
| Normal | `<leader>bP` | 파일 절대 경로와 줄 번호 복사 (`경로:줄번호`) |
| Normal | `<leader>bt` | 현재 버퍼의 실제 파일 형식 선택 |
| Normal | `<leader>v` | 좌우 split 생성 |
| Normal | `<leader>s` | 상하 split 생성 |
| Normal | `<leader>h` | 왼쪽 split으로 이동 |
| Normal | `<leader>j` | 아래 split으로 이동 |
| Normal | `<leader>k` | 위 split으로 이동 |
| Normal | `<leader>l` | 오른쪽 split으로 이동 |
| Normal | `<leader><C-h>` | split 너비 줄이기 |
| Normal | `<leader><C-j>` | split 높이 키우기 |
| Normal | `<leader><C-k>` | split 높이 줄이기 |
| Normal | `<leader><C-l>` | split 너비 키우기 |
| Normal | `<leader>H` | 현재 버퍼를 왼쪽 split으로 이동 |
| Normal | `<leader>J` | 현재 버퍼를 아래 split으로 이동 |
| Normal | `<leader>K` | 현재 버퍼를 위 split으로 이동 |
| Normal | `<leader>L` | 현재 버퍼를 오른쪽 split으로 이동 |
| Normal | `<M-h>` | 왼쪽 Neovim split/tmux pane으로 이동 |
| Normal | `<M-j>` | 아래 Neovim split/tmux pane으로 이동 |
| Normal | `<M-k>` | 위 Neovim split/tmux pane으로 이동 |
| Normal | `<M-l>` | 오른쪽 Neovim split/tmux pane으로 이동 |

### 탐색

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader>n` | NvimTree 토글, 파일을 열어도 유지 |
| Normal | `<leader>t` | Aerial 심볼 아웃라인 토글 |
| Normal | `<leader>ff` | Telescope 파일 찾기 |
| Normal | `<C-p>` | 파일 빠르게 열기 |
| Normal | `<leader>fF` | Telescope Git 파일 찾기 |
| Normal | `<leader>fg` | Telescope live grep |
| Normal | `<leader>fw` | 커서 아래 단어를 프로젝트에서 검색 |
| Normal | `<leader>fR` | 직전 Telescope 검색 다시 열기 |
| Normal | `<leader>fh` | Telescope help tags |
| Normal | `<leader>fo` | Telescope 최근 파일 |
| Normal | `<leader>fs` | Telescope 문서 심볼 |
| Normal | `<leader>fS` | 작업 공간 심볼 검색 (LSP 지원 필요) |
| Normal | `<leader>gn` | 파일 트리에서 현재 파일로 이동 |
| Normal | `<leader>gf` 또는 `gf` | 커서 아래 파일로 이동 |
| Normal | `<leader>fk` | 단축키 검색 |
| Normal | `<leader>f/` | 현재 버퍼 본문 검색 |
| Insert | `<C-n>` | Telescope 선택 항목 아래로 이동 |
| Insert | `<C-p>` | Telescope 선택 항목 위로 이동 |
| Insert/Normal | `<Esc>` | Telescope 닫기 |

### LSP/진단/포맷

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader>gd` 또는 `gd` | 정의로 이동 |
| Normal | `<F12>` | 정의로 이동 |
| Normal | `gD` | 선언으로 이동 |
| Normal | `<leader>gi` 또는 `gi` | 구현으로 이동 |
| Normal | `<leader>gt` 또는 `gy` | 타입 정의로 이동 |
| Normal | `<leader>gr` | 참조를 Telescope에서 찾기 |
| Normal | `K` | hover 문서 보기 |
| Normal | `<leader>e` | 현재 위치 진단 팝업 |
| Normal | `<leader>E` | 전체 진단 Telescope로 보기 |
| Normal | `<leader>ca` | code action |
| Normal | `<leader>cr` 또는 `<F2>` | 심볼 이름 변경 |
| Normal | `<leader>cs` | 함수 인자 안내 |
| Normal | `[d` / `]d` | 이전/다음 진단 (Neovim 기본 키) |
| Normal | `<leader>cf` | 현재 버퍼 포맷 |

### Git과 Docker

| 키 | 동작 |
| --- | --- |
| `,gG` | 현재 파일이 속한 Git 저장소에서 LazyGit 열기 |
| `,gD` | Neovim 작업 디렉터리(`:pwd`)에서 LazyDocker 열기 |
| `[g` / `]g` | 스테이징 전의 이전 / 다음 변경 위치로 이동 |
| `,Gp` | 현재 변경 미리보기 |
| `,Gd` | 현재 파일과 Git 인덱스의 차이 표시 전환 |
| `,Gs` | 변경 파일 목록 열기. `Enter`로 파일 열기, `Tab`으로 선택, `Ctrl+g`로 현재 항목 스테이징 전환 |

두 앱은 tmux 없이도 화면 너비와 높이의 90% 크기로 열립니다. `Esc`는 앱에 전달합니다. 정상 종료하면 편집 화면으로 돌아가고 오류로 종료하면 출력을 확인할 수 있도록 팝업을 유지합니다. LazyGit 종료 시 `:checktime`으로 외부 파일 변경을 확인합니다.

### 주석/폴딩

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal/Visual | `<leader>/` | 라인 주석 토글 |
| Normal/Visual | `<M-/>` | 라인 주석 토글 (`<leader>/`와 동일) |

주석은 확장자뿐 아니라 파일 이름·경로·shebang으로 감지한 filetype과 commentstring을 사용합니다.
`.ssh/config`, `.ssh/config.d/*`, `.bashrc`, Dockerfile, Makefile, `.env`, `.env.*`, `.clangd` 등도 지원합니다.
주석 전용 parser 설치는 필요 없습니다. HTML/CSS처럼 줄 주석이 없는 형식은 해당 형식의 주석 구문으로 줄을 감쌉니다.
알 수 없는 파일은 내용을 변경하지 않고 `,bt` 또는 `:setlocal filetype=<형식>`으로 실제 문법을 지정하도록 안내합니다.
`,bt`는 버퍼에만 적용하며 파일 내용을 변환하지 않습니다. 목록에 없는 형식은 `:setlocal filetype=<형식>`으로 지정합니다.
엄격한 JSON은 주석을 허용하지 않습니다. 실제로 JSONC를 받는 파일/도구인 경우에만 JSONC를 선택합니다.
`Alt+/` 전달 여부는 터미널에 따라 다르므로 기본 키는 `,/`이며, 내장 `gcc` / Visual `gc`도 사용할 수 있습니다.

### Markdown

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader>mt` | Markdown 렌더링 토글 |
| Normal | `<leader>mr` | Markdown 읽기 모드 전환 |
| Normal | `<leader>mp` | Markdown 렌더링 분할 미리보기 |

### REST

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader>rr` | 커서 아래 REST 요청 실행 |
| Normal | `<leader>rl` | 마지막 REST 요청 재실행 |
| Normal | `<leader>re` | REST env 파일 선택 |

### 자동완성/스니펫

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Insert | `<C-Space>` | completion 메뉴/문서 표시 |
| Insert | `<CR>` | 직접 선택한 completion 확정, 선택이 없으면 줄바꿈 |
| Insert | `<Tab>` / `<C-n>` | 다음 completion 항목 |
| Insert | `<S-Tab>` / `<C-p>` | 이전 completion 항목 |
| Insert | `<C-e>` | completion 취소 |
| Insert | `<Tab>` (완성창 닫힘) | 일반 들여쓰기 |
| Insert | 위/아래 방향키 | 기본 커서 이동 |
| Insert/Select | `<C-K>` | 스니펫 확장 또는 다음 위치로 이동 |
| Insert/Select | `<C-J>` | 스니펫 이전 위치로 이동 |

### 빌드/Rsync/터미널

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader>pb` | 대상 아키텍처와 프로필을 선택해 프로젝트 빌드 |
| Normal | `<leader>pc` | 선택한 대상의 빌드 결과 정리 (기본 취소) |
| Normal | `<leader>pu` | rsync 업로드 |
| Normal | `<leader>pd` | rsync 다운로드 |
| Terminal | `<Esc>` | rsync 또는 `:PlugUpdate` 팝업 닫기 |

### Flutter

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader>Fr` | Flutter run |
| Normal | `<leader>FR` | Flutter hot reload |
| Normal | `<leader>FS` | Flutter hot restart |
| Normal | `<leader>Fq` | Flutter quit |
| Normal | `<leader>Fd` | Flutter device 선택 |
| Normal | `<leader>Fe` | Flutter emulator 선택 |
| Normal | `<leader>Fo` | Flutter outline 토글 |
| Normal | `<leader>Fl` | Flutter log 토글 |
| Normal | `<leader>Fp` | Flutter pub get |

### Alpha 대시보드

시작 화면에서만 동작합니다.

| 키 | 동작 |
| --- | --- |
| `e` | 새 파일 열기 |
| `n` | 탐색기 토글 |
| `f` | 파일 찾기 |
| `r` | 최근 파일 |
| `g` | grep 문자열 찾기 |
| `a` | `src` 아래 launch 파일 탐색 |
| `u` | 플러그인 업데이트 |
| `c` | Neovim 설정 열기 |
| `q` | 종료 |

### 도움말 창과 man 페이지

- `:Man`과 `:help` 창은 일반 모드에서 `q`로 닫으십시오. `,?`와 `,gR` 안내는 `q` 또는 `,d`, 탐색기 도움말은 `q` 또는 Esc로 닫습니다.
- `K`는 LSP가 연결된 파일에서 심볼 문서를 표시합니다. SSH 옵션에서는 man 페이지, 셸 명령에서는 내장 도움말 또는 man 페이지를 엽니다.
- Neovim 터미널에서 man이나 셸 도움말을 열면 입력 모드로 전환합니다. 일반 모드로 돌아와도 `h`와 `q`는 도움말 프로그램에 전달합니다. 짧은 내장 도움말은 명령이 끝난 뒤에도 `q`를 누를 때까지 표시합니다.
- 외부 `less`에서 `h`로 도움말을 열었다면 `q`로 본문에 돌아온 뒤 다시 `q`를 눌러 종료하십시오. 내장 `:Man`과 `:help`의 `h`는 왼쪽 이동입니다.
- 일반 셸, 빌드 터미널, 사용자 정의 래퍼에서는 `i`로 터미널 입력 모드에 진입하십시오. 같은 창에서 연 도움말은 닫을 때 이전 편집 버퍼로 돌아갑니다. 이전 버퍼가 없는 마지막 창은 종료 화면을 유지합니다.

## 명령어

| 명령어 | 동작 |
| --- | --- |
| `:PlugUpdate` | 직접 관리하는 플러그인 업데이트 |
| `:TSInstallConfigured` | 설정된 Treesitter parser/query 재설치 |
| `:Rest run` | 커서 아래 REST 요청 실행 |
| `:Rest last` | 마지막 REST 요청 재실행 |
| `:Rest env select` | REST env 파일 선택 |
| `:UiEffectsEnable` | `noice.nvim`, `nvim-notify` UI 효과 재활성화 |
| `:LazyGit` | 현재 저장소에서 LazyGit 열기 |
| `:LazyDocker` | 현재 작업 디렉터리에서 LazyDocker 열기 |
| `:RsyncUp [path]` | 로컬에서 원격으로 rsync |
| `:RsyncDown [path]` | 원격에서 로컬로 rsync |

## 프로젝트별 설정

프로젝트 루트나 상위 디렉터리에 `.nvim.lua`가 있으면 시작할 때 실행합니다.
처음 보거나 내용이 바뀐 파일은 실행하기 전에 확인 창을 표시합니다. `v`로 내용을 열고 `:trust`를 실행한 뒤 Neovim을 다시 시작하십시오.

```lua
vim.g.rsync_config_path = vim.fn.getcwd() .. "/.nvim-rsync.lua"
```

## 빌드와 정리

현재 파일에서 상위 디렉터리로 올라가며 `deploy.env`를 찾습니다. `scripts/deploy-kit/lib/common.sh`와 해당 실행 스크립트가 있는 프로젝트에서 사용하십시오. 기존 `vim.g.build_tool` 설정은 사용하지 않습니다.

- `,pb`에서 `amd64` 또는 `arm64`와 `debug` 또는 `release` 조합을 선택하십시오. `scripts/build.sh build <프로필> <아키텍처>`를 실행합니다. Docker, 크로스 컴파일, 네이티브 빌드 선택은 프로젝트가 처리합니다.
- `scripts/lib/colcon.sh`가 있는 프로젝트에서는 패키지 하나를 지정할 수 있습니다. 전체 빌드는 이름을 비워 두고 Enter를 누르십시오.
- `,pc`는 실행 전에 대상 경로를 표시합니다. 삭제를 선택하면 `scripts/clean.sh <프로필> <아키텍처>`를 실행합니다. `build`, `install`, `log` 아래 선택한 대상과 프로젝트가 `CLEAN_EXTRA`에 지정한 항목이 삭제됩니다.
- 결과는 quickfix 목록에 기록합니다. 실패 시 목록이 열립니다. `:cnext`와 `:cprev`로 오류 위치를 이동하십시오.

## Rsync 설정

`,pu`로 업로드하거나 `,pd`로 다운로드합니다. 하위 경로를 비우면 전체를 선택합니다. 방향과 범위를 확인한 뒤 `Y`로 실행하십시오. 기본값은 취소입니다. 아래 명령어를 직접 실행하면 확인 창을 거치지 않습니다.

프로젝트 루트에 `.nvim-rsync.lua`를 만드십시오. 없으면 `:RsyncUp`, `:RsyncDown`은 바로 실패합니다.

```lua
return {
  local_base = "~/catkin_ws/src",
  remote_base = "user@192.168.0.10:/home/user/workspace/src",
  exclude = {
    ".git",
    "build/",
    "log/",
    "*.log",
  },
  flags = { "-avz", "--progress" },
}
```

실행:

```vim
:RsyncUp
:RsyncDown
:RsyncUp package_name
:RsyncDown package_name
```

기본 설정 파일 경로를 바꾸려면 `init.lua`에서 직접 지정하십시오.

```lua
vim.g.rsync_config_path = "/absolute/path/to/rsync.lua"
```

## 주의

Alpha 대시보드는 설치된 명령만 연결합니다. `Telescope projects`, `SessionManager`처럼 플러그인이 없는 명령은 넣지 않습니다.
