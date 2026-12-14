# Neovim Config

Neovim용 Lua 설정이다. 플러그인은 별도 매니저 없이 `site/pack/plugins/start`, `site/pack/plugins/opt`에 직접 `git clone`해서 쓴다.

## 자주 쓰는 작업 (Leader는 `,`)

- `,?`: 이 설정 안내 열기. `,fk`: 전체 단축키 검색. `,`를 누르고 기다리면 which-key 안내.
- `,n`: 탐색기 열기/닫기. `,fn`: 현재 파일을 탐색기에서 찾기. 트리에서 `?` 또는 `g?`: 트리 단축키 안내.
- `,ff`: 파일 찾기, `,fg`: 프로젝트 문자열 검색, `,f/`: 현재 파일 검색, `,fo`: 최근 파일, `,fb`: 열린 버퍼.
- Normal의 `Ctrl+p`: 파일 빠르게 열기. `,fw`: 커서 아래 단어를 프로젝트에서 검색.
- `Ctrl+s` / `,w`: 저장, `,q`: 현재 창 닫기, `,d`: 현재 버퍼 닫기. 수정한 파일을 닫을 때는 저장 여부 확인.
- `,d`와 BufferLine 닫기(닫기 아이콘·마우스 오른쪽/가운데 클릭·선택/일괄 닫기)는 편집 창과 탐색기 폭을 유지해. 마지막 파일을 닫으면 빈 편집 버퍼를 남겨. 저장하지 않은 변경은 저장/버리기/취소 중 선택해.
- `:q`, `:x`, `:wq`, `,q`: 마지막 편집 창을 닫을 때 같은 탭의 탐색기도 닫아. 다른 탭이 없으면 Neovim을 종료하고, 저장하지 않은 변경은 기본 종료 검사를 따라. 다른 편집 창이나 탭은 한꺼번에 닫지 않아.
- `:bd`/`:bdelete`는 기본 동작을 유지해. 탐색기 폭을 유지하면서 버퍼만 닫으려면 `,d`를 써. 탐색기에 커서가 있을 때 `,d`는 동작하지 않고, 트리는 `q` 또는 `,n`으로 닫아.
- 검색 창에서 `Ctrl+n/p`: 선택 이동, Enter: 열기, `Esc`: 바로 닫기.
- 자동완성: `Ctrl+Space`로 열기, `Tab` / `Shift+Tab`으로 다음/이전 후보 선택, Enter로 확정. 완성창이 닫혀 있으면 Tab은 일반 들여쓰기, 방향키는 커서 이동, `Ctrl+k/j`는 스니펫 이동.
- 코드: `gd` / F12 정의, `gr` 참조 목록, F2 / `,rn` 심볼 이름 변경, `K` 문서, `,ca` 코드 액션, `,cs` 함수 인자 안내.
- 진단: `[d` / `]d` 이전/다음 오류·경고, `,e` 현재 위치 상세, `,E` 프로젝트 진단 목록. `,gp`: Git 변경 미리보기.
- 마우스: 코드·탭 클릭, 선택, 스크롤, 분할 경계 드래그. 터미널 자체 텍스트 선택은 Shift를 누르고 드래그.

### 파일/폴더 정리

설치된 nvim-tree `v1-9-g478c69c` 기준이다. 업데이트 후에는 트리의 `?`에서 실제 키를 확인한다.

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

여러 파일은 각각 `m`으로 표시한 뒤 목적지 폴더에 커서를 놓고 `bmv`를 누른다.
`Move to:` 경로를 확인하고 Enter를 누르면 이동한다. Esc는 취소하고 표시는 남으므로 `mc`로 해제할 수 있다.
트리를 유지하도록 설정했으므로 파일을 연 후 `,l`로 오른쪽 탐색기로 돌아올 수 있다.

루트 이동은 트리 안에서 `h`/`l`로 통일했고, 기존 `-`/`Ctrl+]` 매핑은 제거했어.
`e`는 확장자를 유지하고, `r`은 확장자를 포함한 전체 파일명을 변경해. 폴더 펼치기/접기는 Enter 또는 `o`를 사용해.
숨김 파일은 기본 표시하고 `.git` 디렉터리는 숨겨. `H`로 숨김 파일, `U`로 `.git` 같은 사용자 제외 필터를 토글해.
현재 편집 파일을 자동으로 따라가지만 트리 루트는 자동 변경하지 않아. 빈 중간 폴더는 묶어 표시하며 `L`로 묶음을 토글해.
파일과 닫힌 폴더에 오류·경고 표시, 저장하지 않은 파일에는 수정 표시를 붙여.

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

Neovim **0.12 이상**이 필요해. `nvim-treesitter`의 `main` 브랜치 요구 버전이야.
먼저 필수 도구를 설치해. macOS:

```sh
brew install neovim ripgrep node luarocks tree-sitter
```

Linux에서는 Neovim 0.12 이상을 설치한 뒤:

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

처음 실행하면 `lua/plugins/init.lua`에 정의된 플러그인을 자동 설치한다. 설치가 끝나면 Neovim을 한 번 재시작해.
시작 때 필요 없는 플러그인은 `site/pack/plugins/opt`에 두고 사용할 때 `packadd`로 로드한다.
`blink.cmp`는 v1 태그의 prebuilt fuzzy matcher를 받기 때문에 `git`, `curl`이 필요하다.
Rust matcher를 명시적으로 사용하며 바이너리가 준비되지 않으면 오류를 표시한다.
프로젝트 문자열 검색은 `rg` (`ripgrep`)가 필요하다.
Treesitter parser 설치는 `tree-sitter` CLI와 C 컴파일러가 필요하다.
`rest.nvim`은 `curl`과 LuaRocks 의존성(`mimetypes`, `xml2lua`)이 필요하다.
이 설정은 Neovim 데이터 경로 아래 `rocks` 트리를 Lua module path로 추가한다.

```sh
NVIM_DATA="$(nvim --headless +'lua io.write(vim.fn.stdpath("data"))' +qa)"
luarocks --lua-version=5.1 --tree "$NVIM_DATA/rocks" install mimetypes
luarocks --lua-version=5.1 --tree "$NVIM_DATA/rocks" install xml2lua
```

`npm`을 쓰지 않는 환경이면 아래처럼 설치해.

```sh
cargo install tree-sitter-cli
```

Treesitter parser는 시작 시 자동 설치하지 않는다. 처음 설치하거나 parser를 갱신할 때 직접 실행해.

```vim
:TSInstallConfigured
```

포맷 기능을 쓰려면 필요한 포맷터를 먼저 설치해.

```vim
:MasonInstall stylua ruff clang-format cmakelang jq yamlfmt
```

`lua-language-server`, `bash-language-server`를 포함한 관리 대상 LSP 서버는 Mason이 자동 설치해.
Mason 서버 설치에는 `npm`/`node` 등이 필요하며 `:Mason`에서 설치 상태를 확인할 수 있어.
`clangd`는 PATH에 직접 준비해. C/C++ 프로젝트의 `.clangd`와 `compile_commands.json`도 맞춰야 해.
플러그인·서버 설치가 끝난 뒤 다시 시작하면 해당 파일을 열 때 연결돼.

## 실행

```sh
nvim
```

플러그인 업데이트:

```vim
:PlugUpdate
```

브랜치를 지정한 플러그인은 upstream의 강제 푸시도 반영하도록 원격 브랜치를 강제 동기화한다.
플러그인 저장소에서 직접 만든 로컬 커밋은 유지하지 않는다.

### SSH 클립보드

`SSH_CONNECTION`이 설정된 SSH 세션에서는 Neovim 내장 OSC 52 provider를 사용해.
`yy` 또는 Visual 선택 후 `y`로 복사하면 SSH에 접속한 로컬 컴퓨터의 클립보드에 전달돼.
macOS에서는 다른 앱에서 `Cmd+V`로 붙여넣어.

서버에서 설정을 갱신한 뒤 Neovim을 다시 시작해:

```sh
cd ~/dotfiles
git pull --ff-only
nvim
```

로컬 터미널은 OSC 52 클립보드 쓰기를 지원하고 허용해야 해.
이 저장소의 Ghostty 설정에는 `clipboard-write = allow`가 적용돼 있어.
서버에서 tmux를 쓰면 이 저장소의 `tmux/tmux.conf`처럼 `set -g set-clipboard on`을 적용해.
`p`로 로컬 클립보드를 읽으려면 터미널의 OSC 52 읽기도 지원하고 허용해야 해.
SSH 밖에서는 기존 시스템 클립보드 설정을 사용해.

## 디렉터리 구조

```text
init.lua
lua/core/                 기본 옵션, 키맵, autocommand, 프로젝트 설정
lua/plugins/init.lua      플러그인 설치/업데이트
lua/plugins/ui/           화면, 트리, 상태줄, 대시보드
lua/plugins/editor/       포맷, 폴딩, Treesitter, Markdown 렌더링
lua/plugins/editor/rest.lua REST API 요청 실행
lua/plugins/completion/   자동완성, 스니펫
lua/plugins/language/     LSP, Flutter
lua/plugins/navigation/   Telescope 탐색
lua/theme/                colorscheme 설정
lua/utils/                버퍼 닫기, 빌드, rsync, 터미널 유틸
```

## 주요 설정

- Leader: `,`
- 클립보드: `unnamed,unnamedplus`. SSH 접속 시 `SSH_CONNECTION`으로 감지하고 내장 OSC 52 provider를 지정해 로컬 터미널 클립보드와 연결해.
- 단축키 안내: `which-key.nvim`. Leader(`,`)나 단축키 접두 키를 누르고 300ms 기다리면 화면 아래에 후속 키 목록이 뜬다. `Esc`로 닫는다.
- 테마: `TokyoNight Night`, 불투명 배경. 주석은 밝은 회청색 평문, 비활성 창도 동일한 대비 유지.
- 화면: true color, 현재 줄/줄 번호 강조, 고정 1컬럼 Git/진단 gutter, 팝업 투명도 제거.
- Ghostty: `../ghostty/config`의 `Maple Mono NF Light` 14pt와 셀 높이 +30%를 함께 적용. 획 두껍게 처리는 비활성화. 적용 후 Ghostty에서 `Cmd+R`, Neovim 재시작.
- 상태줄: 분할 창 전체에서 하나만 표시, 구분 장식 제거, 파일 경로는 작업 디렉터리 기준 상대 경로.
- 편집: 마우스 활성화, 새 분할은 오른쪽/아래, 코드 자동 줄바꿈 비활성화. Markdown/텍스트/커밋 메시지는 단어 단위 줄바꿈.
- 수정 보존: 지속 undo (`stdpath("state")/undo`), 닫기 전 저장 확인. 외부 수정은 창 복귀 시 확인하며 저장하지 않은 변경은 자동으로 덮어쓰지 않아.
- 여백: Tab·줄 끝 공백·non-breaking space만 표시. 복사한 영역은 150ms 강조.
- 검색: 넓은 미리보기, 위쪽 입력창, Esc 한 번으로 닫기. 숨김 파일도 포함하되 Git ignore 규칙은 유지.
  - `node_modules`, `.git`, `build`, `install`, `log`, `.venv` 디렉터리는 제외. `build_tools.lua` 같은 파일명은 제외하지 않아.
- Git: 변경 gutter는 유지하고 현재 줄 blame 문구는 기본 숨김. 필요할 때 `:Gitsigns toggle_current_line_blame`으로 토글.
- 들여쓰기: 얇고 낮은 대비의 세로 가이드. 현재 scope의 시작/끝 밑줄은 표시하지 않음.
- BufferLine 구분선: 얇은 선(`thin`). 탭의 닫기 버튼과 중간/오른쪽 클릭 지원, 수정된 파일은 저장 확인.
- 로딩 정책:
  - 파일 없이 시작하면 Alpha가 초기 빈 버퍼를 대시보드로 재사용합니다. 탐색기에서 첫 파일을 열면 버퍼 목록에 빈 `[No Name]` 항목이 남지 않습니다. 테마는 `TokyoNight Night`이며 LSP와 자동 완성, 추가 UI 설정은 지연 로드합니다.
  - 파일 시작: 테마를 먼저 적용하고 LSP/자동완성/Markdown은 즉시 로드, UI/탐색/indent는 지연 로드한다.
- 플러그인 배치: 자동 로드가 필요한 최소 플러그인만 `start`에 두고, 테마/LSP/완성/UI/탐색 플러그인은 `opt`에 둔 뒤 설정 파일에서 `packadd`로 로드한다.
- Lua Treesitter parser: Neovim 번들 parser를 우선 사용한다. `nvim-treesitter` 안의 오래된 prebuilt parser가 런타임 query와 충돌하는 걸 막기 위해서다.
- Treesitter query 경로: `opt/nvim-treesitter/runtime`을 `runtimepath` 앞에 추가해 설치된 parser가 언어별 highlight query를 찾게 한다.
- Treesitter 로딩: 파일 시작처럼 `FileType` 이벤트 뒤에 Treesitter 설정이 로드돼도 현재 버퍼에 바로 적용한다.
- Treesitter 설치: `:TSInstallConfigured`는 parser와 query를 같이 맞추기 위해 설정된 언어를 강제 재설치한다.
- Shell Treesitter: `sh`, `zsh` filetype은 `bash` parser로 처리한다.
- LSP: `mason.nvim`, `mason-lspconfig.nvim`, Neovim LSP API
  - 활성 서버: `clangd`, `pyright`, `dockerls`, `jsonls`, `yamlls`, `lua_ls`, `bashls`
  - `clangd` compile database 위치는 프로젝트별 `.clangd` 설정을 따른다.
  - Flutter를 포함한 모든 서버에 동일한 탐색/문서/이름 변경 키맵 적용.
  - 진단: gutter·밑줄은 유지, 현재 줄에만 오류/경고 문구 표시. 입력 중에는 진단 표시를 갱신하지 않아.
- Flutter: `flutter-tools.nvim`
  - `dartls`는 `flutter-tools.nvim`이 관리한다.
  - Flutter SDK는 `flutter` 명령이 PATH에 있는 머신에서만 로드한다.
- 자동완성: `blink.cmp` v1.10.2, `LuaSnip`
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
  - Markdown 파일에서 기본 활성화
  - 토글: `<leader>mt`
  - 분할 미리보기: `<leader>mp`
  - 명령어: `:RenderMarkdown toggle`, `:RenderMarkdown preview`
- REST API 클라이언트: `rest.nvim`
  - `.http`, `.rest` 파일을 `http` filetype으로 연다.
  - 요청 실행: `<leader>rr`, `:Rest run`
  - 마지막 요청 재실행: `<leader>rl`, `:Rest last`
  - env 파일 선택: `<leader>re`, `:Rest env select`
- 주석: `<leader>/`, `<M-/>` 모두 Neovim 내장 줄 주석 토글 (Normal/Visual), Neovim 0.10 이상 필요
- 파일 탐색: `<leader>n` (`nvim-tree`, 오른쪽 40컬럼, 파일을 열어도 유지)
- 심볼 탐색: `<leader>t` (Aerial)
- Alpha 대시보드: `ItsChurry Lab` 로고, 작업 버튼, 현재 경로/버전 footer 표시
- UI 효과: `noice.nvim`, `nvim-notify`
  - command-line 입력은 popup UI로 표시한다.
- tmux와 맞춘 창 조작:
  - `<leader>v`: 좌우 split
  - `<leader>s`: 상하 split
  - `<leader>h/j/k/l`: split 이동
  - `<leader><C-h/C-j/C-k/C-l>`: split 크기 조절

## 단축키

Leader 키는 `,`다.

### 기본

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader>nh` | 검색 하이라이트 제거 |
| Normal | `<leader>N` | 줄 번호/상대 줄 번호 토글 |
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
| Normal | `<leader>d` | 편집 창과 탐색기 폭을 유지하며 현재 버퍼 닫기 |
| Normal | `<leader>bb` | BufferLine 버퍼 선택 |
| Normal | `<leader>bD` | BufferLine 버퍼 선택 후 닫기 |
| Normal | `<leader>bo` | 현재 버퍼만 남기고 닫기 |
| Normal | `<leader>bL` | 현재 버퍼 왼쪽 버퍼 닫기 |
| Normal | `<leader>bR` | 현재 버퍼 오른쪽 버퍼 닫기 |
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
| Normal | `<leader>fb` | Telescope 버퍼 목록 |
| Normal | `<leader>fh` | Telescope help tags |
| Normal | `<leader>fo` | Telescope 최근 파일 |
| Normal | `<leader>fs` | Telescope 문서 심볼 |
| Normal | `<leader>fr` | Telescope 참조 찾기 |
| Normal | `<leader>fd` | 버퍼 2개 선택해서 diff |
| Insert | `<C-n>` | Telescope 선택 항목 아래로 이동 |
| Insert | `<C-p>` | Telescope 선택 항목 위로 이동 |
| Insert/Normal | `<Esc>` | Telescope 닫기 |

### LSP/진단/포맷

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `gd` | 정의로 이동 |
| Normal | `<F12>` | 정의로 이동 |
| Normal | `gD` | 선언으로 이동 |
| Normal | `gi` | 구현으로 이동 |
| Normal | `gy` | 타입 정의로 이동 |
| Normal | `gr` | 참조를 Telescope에서 찾기 |
| Normal | `K` | hover 문서 보기 |
| Normal | `<leader>e` | 현재 위치 진단 팝업 |
| Normal | `<leader>E` | 전체 진단 Telescope로 보기 |
| Normal | `<leader>ca` | code action |
| Normal | `<leader>rn` | symbol rename |
| Normal | `<F2>` | symbol rename |
| Normal | `<leader>cs` | 함수 인자 안내 |
| Normal | `[d` / `]d` | 이전/다음 진단 (Neovim 기본 키) |
| Normal | `<leader>gp` | Git 변경 미리보기 |
| Normal | `<leader>F` | 현재 버퍼 포맷 |

### 주석/폴딩

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal/Visual | `<leader>/` | 라인 주석 토글 |
| Normal/Visual | `<M-/>` | 라인 주석 토글 (`<leader>/`와 동일) |
| Normal | `<leader>ft` | 현재 버퍼의 실제 파일 형식 선택 |

주석은 확장자뿐 아니라 파일 이름·경로·shebang으로 감지한 filetype과 commentstring을 사용한다.
`.ssh/config`, `.ssh/config.d/*`, `.bashrc`, Dockerfile, Makefile, `.env`, `.env.*`, `.clangd` 등도 지원한다.
주석 전용 parser 설치는 필요 없다. HTML/CSS처럼 줄 주석이 없는 형식은 해당 형식의 주석 구문으로 줄을 감싼다.
알 수 없는 파일은 내용을 변경하지 않고 `,ft` 또는 `:setlocal filetype=<형식>`으로 실제 문법을 지정하도록 안내한다.
`,ft`는 버퍼에만 적용하며 파일 내용을 변환하지 않는다. 목록에 없는 형식은 `:setlocal filetype=<형식>`으로 지정한다.
엄격한 JSON은 주석을 허용하지 않는다. 실제로 JSONC를 받는 파일/도구인 경우에만 JSONC를 선택한다.
`Alt+/` 전달 여부는 터미널에 따라 다르므로 기본 키는 `,/`이며, 내장 `gcc` / Visual `gc`도 사용할 수 있다.

### Markdown

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader>mt` | Markdown 렌더링 토글 |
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
| Insert/Select | `<C-K>` | LuaSnip expand 또는 다음 jump |
| Insert/Select | `<C-J>` | LuaSnip 이전 jump |

### 빌드/Rsync/터미널

| 모드 | 키 | 동작 |
| --- | --- | --- |
| Normal | `<leader>cb` | catkin/colcon 빌드 |
| Normal | `<leader>cl` | catkin/colcon 클린 |
| Normal | `<leader>ru` | rsync 업로드 |
| Normal | `<leader>rd` | rsync 다운로드 |
| Terminal | `<Esc>` | popup terminal 닫기 |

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

시작 화면에서만 동작한다.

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

- 공통 도움말: `:Man <명령>`과 `:help <주제>`는 Normal 모드의 `q`로 창을 닫는다. 개인 `,?` 안내도 `q` 또는 `,d`로 닫는다.
- `K`는 기존 언어별 도움말/keywordprg를 유지한다. LSP가 연결된 파일에서는 기존 hover 동작을 유지한다.
- `man`을 실행하는 Neovim 터미널 및 runtime의 man/Shell/Zsh 도움말 래퍼는 자동으로 Terminal 모드에 들어간다. Normal로 돌아와도 `h`/`q`를 pager에 전달한다. `q`로 pager를 종료하면 도움말 창을 닫는다. 짧은 builtin 도움말은 실행이 끝나도 내용을 남겨 두며 `q`로 닫는다.
- 외부 `less`의 `h`는 도움말이고 `q`는 종료다. `h`로 연 less 도움말에서 `q`는 먼저 man 본문으로 돌아오므로, 종료하려면 다시 `q`를 누른다. 내장 `:Man`/`:help`의 `h`는 왼쪽 이동이다.
- 예: SSH 옵션 위의 `K`는 원래 runtime의 man 도움말을 열고, Shell의 `K`는 builtin help 또는 man을 연다. SSH 전용 처리 없이 같은 터미널 규칙을 적용한다.
- 일반 shell/빌드 터미널 및 사용자 정의 임의 wrapper는 자동 판별 범위에 포함하지 않는다. 해당 터미널은 `i`로 Terminal 모드에 들어가야 프로그램에 키가 전달된다. 같은 창에서 연 도움말은 이전 편집 버퍼로 돌아간다. 이전 버퍼가 없는 마지막 창은 종료 화면을 남긴다.
- 트리 `?`/`g?` 도움말은 기존 `q` 또는 Esc로 닫는다.

## 명령어

| 명령어 | 동작 |
| --- | --- |
| `:PlugUpdate` | 직접 관리하는 플러그인 업데이트 |
| `:TSInstallConfigured` | 설정된 Treesitter parser/query 재설치 |
| `:Rest run` | 커서 아래 REST 요청 실행 |
| `:Rest last` | 마지막 REST 요청 재실행 |
| `:Rest env select` | REST env 파일 선택 |
| `:UiEffectsEnable` | `noice.nvim`, `nvim-notify` UI 효과 재활성화 |
| `:RsyncUp [path]` | 로컬에서 원격으로 rsync |
| `:RsyncDown [path]` | 원격에서 로컬로 rsync |

## 프로젝트별 설정

프로젝트 루트나 상위 디렉터리에 `.nvim.lua`를 두면 시작할 때 바로 실행한다.

```lua
vim.g.build_tool = "colcon"
vim.g.rsync_config_path = vim.fn.getcwd() .. "/.nvim-rsync.lua"
```

`vim.g.build_tool` 값:

- `catkin`: ROS Noetic `catkin build`
- `colcon`: ROS Humble `colcon build`

## 빌드 QuickFix

빌드는 quickfix 목록으로 결과를 넣는다.

```vim
<leader>cb
<leader>cl
:cnext
:cprev
```

## Rsync 설정

프로젝트 루트에 `.nvim-rsync.lua`를 만들어야 한다. 없으면 `:RsyncUp`, `:RsyncDown`은 바로 실패한다.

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

기본 설정 파일 경로를 바꾸려면 `init.lua` 쪽에서 직접 지정해.

```lua
vim.g.rsync_config_path = "/absolute/path/to/rsync.lua"
```

## 주의

Alpha 대시보드는 설치된 명령만 연결한다. `Telescope projects`, `SessionManager`처럼 플러그인이 없는 명령은 넣지 않는다.
