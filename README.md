# 오늘의 오하루 · 뽀뽀 대작전

하루에게 뽀뽀해 주는 미니게임이에요. 그림과 캐릭터: @today_o_haru

## GitHub Pages에 올리는 법 (웹에서, 설치 없이)

1. github.com에 로그인 → 오른쪽 위 **+** → **New repository**
2. 이름을 정해요 (예: `haru-kiss`). **Public**으로 두고 **Create repository**
3. 새 저장소 화면에서 **uploading an existing file** 링크를 눌러요
4. 이 폴더 안의 파일을 **전부** 끌어다 놓아요
   (index.html, title.webp, f_normal.webp, f_grumpy.webp, f_tired.webp, thumb.png, README.md, supabase-setup.sql)
   → **Commit changes**
5. 저장소의 **Settings → Pages**에서
   Source: **Deploy from a branch**, Branch: **main** / **(root)** → **Save**
6. 1~2분 뒤 같은 화면 위쪽에 주소가 나타나요:
   `https://내아이디.github.io/haru-kiss/`

## 카톡·인스타 링크 미리보기 그림

`index.html`의 이 줄을 실제 주소로 바꾸면 미리보기에 썸네일이 확실히 떠요.

```html
<meta property="og:image" content="thumb.png">
```
↓
```html
<meta property="og:image" content="https://내아이디.github.io/haru-kiss/thumb.png">
```

## 모두의 순위표 켜기 (Supabase, 무료)

순위표는 기본적으로 각자 기기에만 저장돼요. 아래를 하면 모든 사람의 기록이 한 순위표에 모여요.

1. supabase.com 에서 GitHub 계정으로 로그인 → **New project**
   - 이름: 아무거나 (예: haru-kiss) · 비밀번호: 아무거나 (게임에는 안 써요) · Region: **Northeast Asia (Seoul)**
2. 프로젝트가 만들어지면 왼쪽 메뉴 **SQL Editor** → 이 폴더의 `supabase-setup.sql` 내용을 통째로 붙여넣고 **Run**
3. 왼쪽 메뉴 **Project Settings → API** (또는 Data API) 에서 두 값을 복사해요
   - **Project URL** (예: `https://abcdefgh.supabase.co`)
   - **anon public** 키 (긴 글자)
4. GitHub 저장소에서 `index.html` → 연필 아이콘(편집) → `SUPABASE_URL` 을 검색해서 두 줄을 채워요
   ```js
   const SUPABASE_URL='https://abcdefgh.supabase.co';
   const SUPABASE_ANON_KEY='복사한 anon 키';
   ```
   → **Commit changes**. 1~2분 뒤 순위표 아래에 "모두의 순위표예요"라고 나오면 성공!

- anon 키는 공개돼도 괜찮은 키예요 (순위표 읽기와 기록 추가만 허용돼요). **service_role** 키는 절대 넣지 마세요.
- 이상한 기록은 Supabase **Table Editor → scores** 에서 직접 지울 수 있어요.
- 무료 프로젝트는 1주일 동안 아무도 안 쓰면 잠들어요. 대시보드에서 **Restore** 를 누르면 깨어나요.

## 알아두면 좋은 것

- Supabase를 연결하지 않으면 순위표는 **각자 기기(브라우저)에** 저장돼요.
- 인스타 버튼은 `https://www.instagram.com/today_o_haru/`로 연결돼요.
  주소를 바꾸려면 `index.html`에서 이 주소를 찾아 바꾸면 돼요.
