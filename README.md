# environments
개발환경을 위한 개인 설정 파일들

일부 기능들은 [dongho-jung/scripts](https://github.com/dongho-jung/scripts)에 의존

## GitHub SSH

세 프로필 모두 GitHub 연결에 OpenSSH 9.9 이상의 `mlkem768x25519-sha256` 키 교환을
요구한다. GitHub 서버는 고정한 RSA 공개키와 SHA-2 서명으로 확인한다. 사용자
인증에는 기기마다 별도로 생성한 ECDSA P-384 키를 쓴다. P-384와 RSA는 양자내성
서명으로 넘어가기 전까지 쓰는 방식이다. 다른 SSH 서버에 연결할 때는 Mac에서
ML-KEM을 우선하고 서버가 지원하지 않으면 OpenSSH의 다른 방식을 허용한다.

기존 기기를 전환할 때는 먼저 해당 프로필 디렉터리에서
`terraform apply -target=host_ssh_key.github`로 새 키만 준비한다. 기존
`~/.ssh/id_ed25519` 파일은 남는다. [GitHub SSH 키 설정](https://github.com/settings/keys)에
그 기기의 `~/.ssh/id_github_p384.pub`를 Authentication Key로 등록한다.
Arch는 같은 공개키를 Signing Key로도 등록한다.

등록 후 Mac에서는 해당 프로필에서 `terraform apply -target=host_ssh_config_host.defaults`를
실행한다. Arch에서는 `terraform apply -target=host_ssh_config_host.github -target=host_file.gitconfig`로
SSH와 Git 서명을 함께 적용한다. Arch의 로컬 서명자 목록도 새 키로 바뀐다.
저장소에서 `git ls-remote origin HEAD`로 접근을 확인하고 이전 키를 쓰는 다른
작업이 없는지 확인한 뒤 GitHub에서 해당 기기의 이전 인증키만 삭제한다.

## mac-air

MacBook Air에서 처음 설치할 때는 `BOOTSTRAP_PROFILE=mac-air ./bootstrap.sh`를
실행한다. 아래 mac-desktop과 같은 설치 절차를 쓴다. 이후 `./bootstrap.sh`는
기존 로컬 state가 있는 프로필을 선택한다. 같은 계정에 두 프로필을 함께
적용하지 않는다. state가 없으면 기본값은 `mac-desktop`이다.

```sh
terraform -chdir=mac-air init
terraform -chdir=mac-air plan
terraform -chdir=mac-air apply
```

- 공통 설정은 `mac-desktop` 파일로 연결한다. 링크를 편집하면 양쪽이 바뀐다.
  한쪽에서만 바꾸려면 먼저 Air의 해당 링크를 복사본으로 교체한다. 표시 언어,
  키보드, 메뉴 막대 시계, Shottr, iTerm2, 오디오, SSH, Claude처럼 Desktop과
  값이 다른 파일은 이미 복사본이다. 기존 셸 이력은
  `~/projects/shell-history/mac-desktop`에서 계속 읽고 쓴다.
- Hammerspoon은 Desktop 설정을 공유하고 Karabiner 설정은 따로 둔다. Shift 등
  보조키가 눌린 상태에서도 Caps Lock은 영어와 마지막 한글·일본어 입력기를
  전환한다. Fn을 단독으로 누르면 한글과 일본어를 전환한다.
- `o`는 Codex를 승인 요청과 샌드박스 없이, `c`는 Claude Code를 권한 확인
  없이 실행한다. 두 명령은 현재 작업 폴더에서 실행되며, Air에서는
  `agents_override.tf`가 두 도구의 전역 지침을 `agent-instructions.md`에 연결한다.
- 일본어 표시 언어와 일본 지역 설정을 쓴다. 일본어 로마자,
  한글 두벌식, ABC를 사용할 수 있다. 표시 언어 변경은 앱에 따라 다시
  실행하거나 로그아웃한 뒤 반영된다.
- Homebrew로 Kosugi Maru를 설치하고 Fontconfig의 일본어 요청과 iTerm2 두
  프로필의 가나·한자·일본어 문장부호에 적용한다. iTerm2는 다음 실행부터
  설정을 읽는다. macOS 메뉴와 자체 폰트를 지정한 앱은 기존 글꼴을 쓴다.
- BetterTouchTool에서 세 손가락을 아래로 쓸면 `⌘W`를 보낸다. 처음에는
  BetterTouchTool의 손쉬운 사용 권한과 터미널의 자동화 권한을 허용한다.
  `osascript -l JavaScript mac-air/swipe-down.js check`로 매핑을 확인한다.
  규칙을 지웠다면 `check` 대신 `install`로 복구할 수 있다.
- Claude 설정은 Air에서 따로 관리한다. OpenVPN Connect는 설치된 경우에만
  로그인 항목을 관리한다.
- 추가 개인 저장소는 Git에서 제외한 `mac-air/terraform.tfvars.json`에
  `{"additional_projects": ["example"]}` 형식으로 지정한다. 목록에서 빼도
  로컬 체크아웃은 삭제하지 않는다. 기기 이전 시 이 목록은 별도로 옮긴다.

## mac-desktop

새로 민 맥에서는 `bootstrap.sh` 하나면 된다.

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/dongho-jung/environments/main/bootstrap.sh)"
```

체크아웃이 이미 있으면 그냥 `./bootstrap.sh`. Command Line Tools, Homebrew,
Terraform, 클론, `terraform init`/`apply`까지 알아서 간다. 여러 번 돌려도
안전하고, 사람이 낄 자리는 맨 앞 두 군데뿐이다.

- sudo 비밀번호 한 번. 그 뒤로는 백그라운드에서 timestamp를 갱신하므로
  Homebrew도 cask 설치도 프로바이더도 다시 묻지 않는다.
- 만들어진 `~/.ssh/id_github_p384.pub`를 GitHub에 붙여넣기 한 번. 클립보드에
  복사해주고 브라우저도 열어주며, 등록될 때까지 기다렸다가 이어서 진행한다.
  private repo(`shell-history`, `vault`)와 거기로 HISTFILE을 넘기는
  `~/.zshrc`가 이 키에 걸려 있다.

`github.com` 호스트 키는 미리 박아두니 authenticity yes/no는 나오지 않는다.
앱이 깔린 뒤 macOS가 직접 띄우는 승인(Karabiner 드라이버 확장, BlackHole
오디오 드라이버, Hammerspoon·KeyCastr·Shottr·BetterTouchTool 손쉬운 사용 및
입력 모니터링, Docker Desktop 권한 도우미)은 스크립트가 대신 눌러줄 수 없다.
허용한 다음 `./bootstrap.sh`를 다시 돌리면 나머지가 수렴한다. 손쉬운 사용과
입력 모니터링 같은 개인정보 보호 권한은 `mac-desktop/permissions.tf`에
선언돼 있어서, 무엇이 빠졌고 어느 창에서 켜야 하는지는 Terraform이 알려준다.
상태까지 읽으려면 터미널에 전체 디스크 접근 권한이 필요하다.

`~/.zshrc`는 Terraform이 통째로 관리한다. 다른 도구가 덧붙인 줄은 다음
apply에서 지워지므로 남길 줄은 선언에 넣는다. 공개하면 안 되는 줄은 Git에서
제외한 `mac-desktop/terraform.tfvars.json`에
`{"local_zshrc_lines": ["export EXAMPLE=1"]}` 형식으로 적는다.

`--plan`은 apply 대신 plan에서 멈추고, 나머지 옵션은 `./bootstrap.sh --help`.

## arch-desktop

`dongho` 사용자로 `sudo -v && terraform apply -target=host_ssh_key.github`를 실행한다.
출력된 `github_ssh_key`를 GitHub에 인증용과 서명용으로 각각 등록한 다음
`terraform apply`를 실행하면 private repo(`shell-history`)까지 붙는다.
