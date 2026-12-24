# agent-toolbox

직접 만든 스킬·플러그인과 자주 쓰는 외부 스킬을 한곳에 모은 목록입니다. 새 PC에서는 스크립트 하나로 같은 구성을 설치합니다.

외부 스킬은 복사하지 않고 원본 저장소의 특정 커밋에 링크합니다.

목록 구성은 [shanraisshan/claude-code-best-practice](https://github.com/shanraisshan/claude-code-best-practice)를 참고했습니다. Claude Code 팁과 워크플로 비교표를 출처와 함께 모아 둔 저장소입니다.

## 새 PC에 설치

필요한 것: Claude Code, `git`, `python3`

```sh
git clone https://github.com/yeochul-jeon/agent-toolbox.git
cd agent-toolbox && ./setup.sh
```

- `./setup.sh --all`은 선택 항목까지 설치합니다.
- 여러 번 실행해도 됩니다. `git pull` 뒤 다시 실행하면 바뀐 내용이 반영됩니다.
- 이 폴더를 배포처로 등록하므로 설치 뒤에 폴더를 옮기거나 지우지 마세요.
- 실패한 항목은 끝에 모아서 보여 줍니다.

하나만 골라 설치할 수도 있습니다.

```sh
claude plugin marketplace add yeochul-jeon/agent-toolbox
claude plugin install overnight@agent-toolbox
```

## 직접 만든 것

| 이름 | 하는 일 | 설치 |
|---|---|---|
| [devflow-mods](https://github.com/yeochul-jeon/devflow-mods) | 세션 상황판, 작업 계획, 용어 풀이, 쉬운 설명 등 Claude Code 플러그인 11개 | 기본 |
| [spring-skills](https://github.com/yeochul-jeon/spring-boot-claude-skill) | Spring Boot 개발 스킬 10종 | 선택 |

새로 만드는 스킬과 플러그인은 `plugins/`에 둡니다.

## 외부 스킬과 mod

| 이름 | 하는 일 | 원본 | 가이드 |
|---|---|---|---|
| overnight | 자기 전에 밤샘 작업을 맡기고 아침에 브리핑 받기 | [HyunSeob/skills](https://github.com/HyunSeob/skills) | [한국어 가이드](docs/overnight.md) |
| in-your-own-words | AI가 이해한 내 목표와 문제를 자기 말로 다시 설명 | [pstack](https://github.com/cursor/plugins) | |
| principle-attack-the-premise | 같은 전제로 두 번 이상 고쳐도 실패할 때 전제부터 시험 | [pstack](https://github.com/cursor/plugins) | |
| reframe | 지금 만드는 것을 가리키는 전문 용어를 배우고 설명을 다시 쓰기 | [pstack](https://github.com/cursor/plugins) | |
| sharpen | 작업을 크게가 아니라 깊게 만들어 프롬프트 다시 쓰기 | [pstack](https://github.com/cursor/plugins) | |
| agent-flow | 서브에이전트 트리 보기 | [davila7/claude-code-templates](https://github.com/davila7/claude-code-templates) | |
| mermaid-draw | 답변의 mermaid 블록을 그림으로 보기 | [galElmalah/claude-mods](https://github.com/galElmalah/claude-mods) | |

플러그인으로 설치하면 이름이 `/overnight:overnight`처럼 바뀝니다.

## 외부 플러그인

원래 배포처에서 설치합니다.

| 이름 | 하는 일 |
|---|---|
| [claude-hud](https://github.com/jarrodwatts/claude-hud) | 컨텍스트 사용량, 실행 중인 도구와 에이전트 표시 |
| [claude-mem](https://github.com/thedotmack/claude-mem) | 세션 사이에 작업 기억 이어 가기 |
| [codex](https://github.com/openai/codex-plugin-cc) | Claude Code에서 Codex에 리뷰·작업 맡기기 |
| [eli5](https://github.com/anthropics/claude-plugins-community) | 어려운 주제를 그림으로 쉽게 설명 |
| [watch](https://github.com/bradautomates/claude-video) | 영상의 화면과 자막 읽기 |
| [warp](https://github.com/warpdotdev/claude-code-warp) | Warp 터미널 알림 연동 |
| [antigravity](https://github.com/yuting0624/antigravity-for-claude-code) | Antigravity(Gemini)에 작업 맡기기 |
| [claude-code-setup](https://github.com/anthropics/claude-plugins-official) | 프로젝트에 맞는 Claude Code 자동화 추천 |

## 관심 목록

설치하지 않고 링크만 둡니다.

| 저장소 | 내용 |
|---|---|
| [mattpocock/skills](https://github.com/mattpocock/skills) | 개발 작업용 스킬 모음 |
| [obra/superpowers](https://github.com/obra/superpowers) | 스킬 기반 개발 방법론 |
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | 명세부터 배포까지의 엔지니어링 스킬 |
| [EveryInc/compound-engineering-plugin](https://github.com/EveryInc/compound-engineering-plugin) | 계획·작업·리뷰·학습 기록 플러그인 |
| [ibelick/skills](https://github.com/ibelick/skills) | UI·디자인 스킬 |
| [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills) | Obsidian 문서 형식 스킬 |
| [vercel-labs/skills](https://github.com/vercel-labs/skills) | 스킬 설치 도구 `npx skills` |
| [anthropics/skills](https://github.com/anthropics/skills) | Anthropic 공개 스킬 |
| [shanraisshan/claude-code-best-practice](https://github.com/shanraisshan/claude-code-best-practice) | Claude Code 팁과 워크플로 비교 |

## 항목 추가하기

**내 스킬**

1. `plugins/<이름>/.claude-plugin/plugin.json`과 `plugins/<이름>/skills/<이름>/SKILL.md`를 만듭니다.
2. `.claude-plugin/marketplace.json`에 `{"name": "<이름>", "source": "./plugins/<이름>"}`을 추가합니다.
3. `install-list.txt`에 `sync <이름>@agent-toolbox`를 추가합니다.

**외부 스킬**

1. 원본의 `SKILL.md`와 라이선스를 읽습니다.
2. `marketplace.json`에 `git-subdir` 항목을 추가합니다. `path`는 스킬 폴더의 **상위 폴더**, `skills`는 그 안의 스킬 이름, `sha`는 읽어 본 커밋입니다. 기존 `overnight` 항목을 복사해 고치면 됩니다.
3. `install-list.txt`에 `sync <이름>@agent-toolbox`를 추가합니다.

저장소 전체를 링크하면 그 안의 스킬이 모두 설치됩니다. `path`에 스킬 폴더를 직접 적으면 Codex가 스킬을 인식하지 못하고, `github` 형식의 링크는 Codex 목록에 나오지 않습니다(codex-cli 0.178.0에서 확인).

**버전 올리기**: 원본에서 바뀐 내용을 읽고 `sha`를 바꾼 뒤 `./setup.sh`를 다시 실행합니다.

## Codex에서 쓰기

같은 목록을 Codex에도 등록할 수 있습니다. `setup.sh`는 Claude Code에만 설치하므로 필요한 스킬만 골라 설치합니다.

```sh
codex plugin marketplace add yeochul-jeon/agent-toolbox
codex plugin add overnight@agent-toolbox
```

`agent-flow`와 `mermaid-draw`는 Claude Code 화면을 바꾸는 mod라 Codex에서는 쓰지 않습니다.

## 라이선스

이 저장소의 파일은 [MIT](LICENSE)입니다. 링크한 외부 스킬과 플러그인은 각 원본의 라이선스를 따릅니다.
