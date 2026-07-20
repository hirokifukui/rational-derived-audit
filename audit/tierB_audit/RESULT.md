# RESULT — verify_audit Tier B 一括監査（先駆ノート層 5+2 本）

**ジョブ**: cc_tierB / 単一スレッド・オーケストレーション無し（Agent/Task/subagent 不使用）。
**日付**: 2026-07-18。
**主入力**: `verify_audit/pdf/tierB_scans/tierB_5papers_pasted.txt`（1235 行, JSTOR コピペ）。
**既転記2本**: `carroll1989_transcript.md`(p.129のみ), `bruggeman_gush1980_transcript.md`(Table1末尾欠).
**照合先**: `bm2000_audit/AUDIT_BM2000.md`（= Buchholz–MacDougall, *When Newton met Diophantus*,
J. Number Theory **81** (2000) 210–233）。
**Sage**: `/var/tmp/sage-10.8-current/local/bin/sage` (10.8)。
**Lean**: `~/lean/humanities-lean/AuditTierB.lean`（Lean 4 v4.31.0-rc1 + Mathlib rev d568c8c）。

**判定カテゴリ**: SOUND / SOUND-MC（Sage 機械検算で裏付け）/ GAP（逐語）/ CONJ /
REFUTED-BY-LATER（後年文献で反証; 反証者・出典明記）/ UNCHECKED / [ILLEGIBLE]。

---

## 0. 総括判定

| 論文 | 主題 | 総合判定 |
|---|---|---|
| **Buddenhagen–Ford–May 1992** | nice cubics / Pythagorean / 余弦定理 → `a²+b²+g·ab=c²` | **SOUND-MC**（全恒等式・全表を Sage 再計算一致） |
| **Schulz 1991** | 三有理根判定 `−3Δ=□`；**BM 2000 Thm 4 の原典** | **SOUND-MC**；**BM 再掲は忠実（恒等式レベルで一致）** |
| **Graham–Roberts 1989** | box 問題 → `a²+b²−ab=c²`；対称性・両表 | **SOUND-MC**（Table 1/2 各9行, 一般化まで一致） |
| **Guy 1989（Unsolved Problems 欄）** | Carroll `P₄` の楕円曲線・**Miller 反例** | **SOUND-MC**（曲線・4例を検算）＋**Carroll予想=REFUTED-BY-LATER**（§5参照） |
| **Griffiths–Hirst 1994** | 試験問題の逆問題 `4p³−27q²=□` | **SOUND-MC**（試験関係を厳密確認, 全族・表一致） |
| **Carroll 1989**（転記, p.130欠） | `Pₙ`＝全導関数が整数根の多項式 | **SOUND**（p.129 の代数骨格）／予想本体は **[ILLEGIBLE/MISSING]**（p.130 未取得） |
| **Bruggeman–Gush 1980**（転記, 表末欠） | ピタゴラス三つ組による nice cubic 構成 | **SOUND-MC**（構成恒等式・既知2行を検算） |

**過剰 SOUND 付与なし**: 「SOUND-MC」は計算可能な代数的核のみに付与。証明の非代数的
（存在論法・大域解析）段や、原典欠落部・後年反証は個別に格下げ／別カテゴリで明記した。

---

## 1. 論文別 主張表

### 1.1 Buddenhagen–Ford–May, *Math. Mag.* **65**(4) (Oct 1992) 245–249
書誌: 本文頁ヘッダ「VOL. 65, NO. 4, OCTOBER 1992 245–249」で確定。著者 3 名
(J. Buddenhagen / C. Ford / M. May S.J.), Saint Louis。
証明構造: (i) 3 問題（nice cubic 判別式・box・余弦定理）を単一 Diophantine 型
`a²+b²+g·ab=c²`(4) に帰着 → (ii) Dickson の一般解 [5,p.44] を採用し `u→i+j,v→j` で
再パラメータ化(6) → (iii) 各問題へ特殊化（nice cubic は g=1(2)、box は g=−1(3)、
三角形は d=2(1−cos γ)）→ (iv) automorph／単数群による 6 重対称性の説明。

| 主張 | 内容 | 判定 | 根拠(Sage `bfm.log`/`bfm2.log`) |
|---|---|---|---|
| eq (4) 一般解 | `k(u²−v²,2uv+gv²,u²+guv+v²)` が `a²+b²+gab=c²` | SOUND-MC | 恒等式残差 0 |
| eq (6) 再パラメータ | `d=2+g` 形も恒等的に解 | SOUND-MC | 残差 0 |
| eq (5) nice cubic | `(a,b)=k(i²+2ij,2ij+3j²)`, `C=i²+3ij+3j²` | SOUND-MC | `a²+b²+ab−C²=0` |
| 導入例 `2x³+5x²−4x−3` | `=(x+3)(2x+1)(x−1)`, `y'=2(x+2)(3x−1)` | SOUND-MC | 因数分解一致 |
| 6 個の派生 cubic | (x+3)x(x−5) から 6 本、全て導関数有理根 | SOUND-MC | 展開・有理根 全一致 |
| 8→4 本 (x(x−5)(x−8)) | 係数入替も含む | SOUND-MC | 展開一致 |
| 別 4 本 (l.114–117) | `(x+1)(2x−3)(x−3)=2x³−7x²+9`（x項0）含む | SOUND-MC | **x 係数 0 は真**（誤植でない） |
| box 表（10 組） | `k`規則(3∤(i−j)), `x=kij/2` | SOUND-MC | 10 組全一致, `a²+b²−ab`=□ |
| 三角形三つ組表 | γ=60°(6組), γ=120°(6組) | SOUND-MC | 全一致（60°の(4,1),(5,2)は原始形÷3 表示） |
| 有理余弦表（6組） | `(a,b,c)=(3n,m+2n,2m+n)` | SOUND-MC | 5組一致・cos=2/3 のみ **貼付テキストで(9,7,8)→正は(9,8,7)**（末2項転置; 法則を満たすのは(9,8,7)のみ） |
| 対称形 `(x²−r²)(x−s)` | niceness ⇔ `3r²+s²=C²` | SOUND-MC | 判別式`=4(3r²+s²)` |

**貼付テキスト起因の軽微な瑕疵（原典の誤りではなくOCR/コピペ）**:
(a) γ=60° の (i,j)=(4,1),(5,2) 行は原始形 (8,3,7),(15,8,13)（計算値の 1/3）で掲載——k=1/3
還元と整合。(b) 有理余弦 cos=2/3 の三つ組は貼付「(9,7,8)」だが法則 `a²+b²+gab=c²`
(g=−4/3) を満たすのは **(9,8,7)** のみ（末2項転置）。

### 1.2 Schulz, *Math. Mag.* **64**(3) (June 1991) 172–175 — *Cubics with a Rational Root*
書誌: 頁ヘッダ「VOL. 64, NO. 3, JUNE 1991 173–175」で確定。W. C. Schulz, Northern Arizona U.
記号: `Δ = (q/2)² + (p/3)³`（Cardano の √ 内量; 貼付では "A/1\/LA" と崩れ→前後関係で復元）。
証明構造: Tartaglia 解 `x=H+K` の体 `Q[H],Q[√K],F=Q[x₂],F[ω]` の相対次数図式を組み、
乗法性(3) `2=α·2β…` から指数を決定 → Theorem 1（`−q/2+√Δ` は `Q[√Δ]` の完全立方）→
Theorem 2/3/4。

| 主張 | 逐語（復元） | 判定 | 根拠(`schulz.log`) |
|---|---|---|---|
| **Thm 1** | 有理根 ⇒ `−q/2+√Δ` は `a+b√Δ` の立方 | SOUND（体論追跡） | 図式・指数論法は健全 |
| **Thm 2** | (a) `Q[x₂]=Q[√(−3Δ)]`; (b) `−3Δ` が非平方なら `x₂,x₃∉Q` | SOUND-MC | 全例で成立 |
| **Thm 3** | `x³+px+q` が3有理根 ⟺ 有理根1つ ∧ `−3Δ=□(∈Q)` | **SOUND-MC** | 5例で予測=実際 一致 |
| 反例 | `x³−12x+8`: `−3Δ=144=12²` だが有理根なし（既約） | SOUND-MC | Δ=−48, 既約確認 |
| 例I | `x³−3x−2=(x+1)²(x−2)`, Δ=0（重根, −q/2=1=立方） | SOUND-MC | Δ=0 一致 |
| 例II | `x³−7x−6=(x+1)(x+2)(x−3)`, Δ=(100/81)(−3) | SOUND-MC | Δ=−100/27 逐語一致 |
| 例III | `x³−6x−9=(x−3)(x²+3x+3)`, Δ=49/4 | SOUND-MC | Δ=49/4 一致（下記OCR注） |
| **Thm 4** | 根体 `Q[x₂]=Q[ω]` ⟺ Δ が平方（有理根前提が必須） | SOUND-MC | `x³−6x−6`(Δ=1平方だが有理根無)で必須性確認 |

**BM 2000 Theorem 4 = Schulz Theorem 3（再掲忠実性判定）**: **忠実（FAITHFUL）**。
AUDIT_BM2000.md 行69 の BM Thm 4 は「`x³+Px+Q` が3有理根 ⟺ 有理根1つ ∧
`−3((P/3)³+(Q/2)²)=□`」。`schulz.log` で
`−3((Q/2)²+(P/3)³)` ≡ `−3((P/3)³+(Q/2)²)`（項順のみ, **恒等的に同一**）を確認。さらに
`36·(−3Δ) = −4P³−27Q²`（標準判別式）を確認——`−3Δ=□ ⟺ 標準判別式=□`。よって BM の
再定式化は Schulz Thm 3 と**論理的に完全一致**（Lean `sch_bm_faithful` で `ring` 実証）。
**OCR注**: 貼付 l.342 の例III「X2=−1, x3=−ω−2」は崩れ（実際の非有理根は `(−3±i√3)/2`,
有理根は x=3）。数学的健全性に影響なし。

### 1.3 Graham–Roberts, *Math. Mag.* **62**(2) (Apr 1989) 97–101 — *A Diophantine Equation from Calculus*
書誌: 頁ヘッダ「VOL. 62, NO. 2, APRIL 1989 99, 101」で確定。G. Graham & C. Roberts, Indiana State U.
証明構造: box `V=x(a−2x)(b−2x)` の極大点有理性 → `a²+b²−ab=c²`(1) → 対称性
`(a,b,c)↦(b−a,b,c)` → 変換 `a=n−m,b=n+m` で `n²+3m²=c²`(3) → pure/mixed の
gcd 場合分けで `3m²=(c−n)(c+n)` を因数分解し (6)(7)(8) の径数化 → 対称性が2種を交換。

| 主張 | 内容 | 判定 | 根拠(`gr.log`) |
|---|---|---|---|
| 極大点 | `x=[(a+b)−√(a²+b²−ab)]/6` が V′=0 の根 | SOUND-MC | 代入=0；判別式`=16(a²−ab+b²)` |
| 対称性 (§4) | `(a,b,c)↦(b−a,b,c)` が (1) を保存 | SOUND-MC | 差=0 |
| 変換 (2)→(3) | `a=n−m,b=n+m ⇒ n²+3m²` | SOUND-MC | 差=0 |
| **Table 1**（9行） | first-kind 解, 径数 (u,v,d) | SOUND-MC | 全9行 `a²+b²−ab=c²`, `n²+3m²=(c*)²` |
| **Table 2**（9行） | Table1 の対称像 `(b−a,b,c)` | SOUND-MC | 全9行 一致 |
| 一般対称性(§5,(10)) | `(a,b,c)↦(qb−a,b,c)` が `a²+b²−qab=c²` を保存 | SOUND-MC | 差=0 |
| 一般変換(11)→(12) | `(4−q²)m²+n²=c²` | SOUND-MC | 差=0 |

**貼付テキスト注**: Table 1 第5行 (u,v,d)=(7,23,1) の (m,n) が貼付「191 161」だが
正しくは **m=161,n=191**（m=uvd=161, n=(v²−3u²)d/2=191）。転置は貼付側；補正値で全検算一致。

### 1.4 Guy, *Amer. Math. Monthly* **96**(10) (Dec 1989) 903–909 — Unsolved Problems 欄
書誌: 頁ヘッダ「903–909」「1989] UNSOLVED PROBLEMS」で確定。Edited by Richard K. Guy。
本欄は多数の未解決問題の年次更新。Carroll `P₄` 節（l.731–744, 頁908）が最重要。詳細は §5。

計算検証（`guy_carroll.log`）:
- Guy 曲線 `E: y²=x(x+6)(x+24)`, 基点 **(−8,−16)** は E 上・**無限位数**・**rank(E)=1**（Sage）。
- 反例根対 `(0,0,p,q)` の4例 `(p,q)=(308,360),(668668,1990440),(−277132848044,514660109040),
  (16695809521921862640,28041466545675190604)`: いずれも `P(x)=x²(x−p)(x−q)` の
  **P′,P″,P‴ が全て整数根**（= Carroll `P₄` 成員）。根の平均 (0+0+p+q)/4 も全て整数。
  第3例は根が異符号（Guy の注記どおり）。
- **coherence**: Guy 曲線は **BM 2000 Table-4 曲線 `z²=w(w−6)(w+18)` と Q 上同型**
  （同 j=35152/9, `x=w−6` で一致, 双方 rank 1）。Carroll の**整数**-derived `P₄`（Guy 1989）と
  BM の**有理**-derived 四次分類（Thm 7 / Table 4）が同一楕円曲線を共有することを確認。

### 1.5 Griffiths–Hirst, *Amer. Math. Monthly* **101**(2) (Feb 1994) 151–161
書誌: 頁ヘッダ「1994] CUBIC EQUATIONS 151–160」で確定。H. B. Griffiths & A. E. Hirst。
証明構造: 1910年試験問題（`x³−21x+35`, `α²+2α−14=β or γ`）の「逆設計」→ related pair
`(C,Q)` を `L=M=N=0`(2.3) に帰着 → 差分法で Type1(3.1)/Type2(3.2) 族発見 → 写像
`f_s:(a,σ)→(p,q)` の像＝判別式領域 D（Prop 4.1, 中間値定理）→ Oldknow の
`u(s)=0 ⟺ s=−1,−3` で `Δ=4p³−27q²` が平方 → 整数解の数論（Thm 1.2, `W`=6n+1 型素数）。

| 主張 | 内容 | 判定 | 根拠(`gh.log`,`gh_recheck`) |
|---|---|---|---|
| 試験関係 | 各根 α で `α²+2α−14` は別の根（Q が根を置換, s=−3） | **SOUND-MC** | 厳密: `C(Q(x))=C(x)·(x³+6x²−9x−69)`, 3根で `f(Q(α))=0` |
| 試験判別式 | `4·21³−27·35²=3969=63²` | SOUND-MC | 一致 |
| **Thm 1.1** | 全 related pair は (1.5) で得る | SOUND（構成） | 例 (21,35,1,2,−14),σ=5 で (2.3) 残差 0 |
| Type1 (3.1) | `√Δ=9b²+9b+2`(a=1) | SOUND-MC | `Δ−(9b²+9b+2)²=0`（記号的） |
| Type2 (3.2) | `√Δ=9(b²+b+1)`(a=1) | SOUND-MC | 記号的一致；(2.3)残差 0 |
| 一般 (3.3) | 分母 a 付き Type1/2 も Δ=平方 | SOUND-MC | 記号的一致 |
| 探索表(l.970) | a=1 の8行＋rogue a=3 行 | SOUND-MC | 全9行 (2.3)残差0・Δ=平方 |
| **Thm 1.2 / 7.8** | 整数解の a の形 (`\|a\|∈W∪3W∪{1,3}`) | SOUND（数論追跡）；`W`析出は SOUND-MC | Lem7.5 `3\|B⟺b≡1(3)`,`9∤B` を全数確認；rogue a=3,b=4 (B=21,27\|分子) 確認 |
| Oldknow | `v(x,−1)=(9x−1)²`,`v(x,−3)=81(x+1)²` | SOUND-MC | 平方形一致 |

### 1.6 Carroll, *Amer. Math. Monthly* **96**(2) (Feb 1989) 129–130（転記 p.129 のみ）
書誌: transcript 由来（DOI 10.2307/2323196）。**p.130 は MISSING（未取得）**。
証明構造(p.129): `Pₙ`＝`p,p',…,p^(n−1)` 全てが整数根の n 次多項式。性質(i)(ii)(iii) と
基本対称式から「全根の平均は整数」を示し、WLOG `Σλᵢ=0` へ簡約。`P₄` の二重根対
`(x+m)²(x−m)²`(3) で議論を始めるが、**続き（予想の本体と `P₄` 全分類）は p.130**。

| 主張 | 内容 | 判定 | 根拠 |
|---|---|---|---|
| `q_n(x)=x^{n−1}(x+mn)∈Pₙ`, `q_n'=n·q_{n−1}` | 生成子(1)(2) | SOUND-MC | Lean `carroll_qn_deriv`(n=4): `4x³+12mx²=4·x²(x+3m)` |
| 平均根整数性 | `p∈Pₙ ⇒ (Σλᵢ)/n∈ℤ` | SOUND（骨格） | Lean `carroll_third_deriv`: `P‴=24(x−(Σ根)/4)` |
| **Carroll の予想本体** | 「if the conjecture given below is correct…」 | **[ILLEGIBLE/MISSING]** | **p.130 未取得——逐語不能。推測で埋めない** |

### 1.7 Bruggeman–Gush, *Math. Mag.* **53**(4) (Sept 1980) 233–234（転記, 表末欠）
書誌: transcript 由来。**Table 1 第3行以降 MISSING**。
証明構造: 根 `0,a,b` の `f=x(x−a)(x−b)`, `f'=3(x−c)(x−d)` の係数比較 →
`2(a+b)=3(c+d), ab=3cd`(3) → 3 の可除性で `a=3A,b=3B,c=3C` → 判別式が平方の条件を
ピタゴラス方程式 `H²+(4C)²=(d−5C)²` に帰着 → 標準三つ組パラメータ (6) で `a,b,c,d` を明示。

| 主張 | 内容 | 判定 | 根拠(`lean_prep`, Lean) |
|---|---|---|---|
| 構成公式 | `a=3rt(2s+t), b=3rs(s+2t), c=3rst, d=r(2s+t)(s+2t)` | SOUND-MC | `ab−3cd=0`, `2(a+b)−3(c+d)=0` |
| f″ の根 | `(a+b)/3=r(s²+4st+t²)` | SOUND-MC | 恒等式一致 |
| Table 1 既知2行 | `x³−3x²+4=(x+1)(x−2)²`(−1,2,2); `x³−33x²+216x=x(x−9)(x−24)`(0,9,24) | SOUND-MC | 因数分解一致 |
| Table 1 第3行〜 | — | **[MISSING]** | 画面下端で切断・未取得 |

---

## 2. Carroll 予想の地位（特記節・最重要）

### 2.1 事実関係（Guy 1989 欄, 頁908, l.731–744 逐語）
> "…we are able to give **"all"** quartic polynomials which, with their derivatives, have
> integer roots, answering the question of Frank Schmidt (1986,1987) and Clark Carroll
> [1989,129]. This can be reduced to finding rational points generated by the point
> **(−8,−16)**, say, on the **rank one elliptic curve `y²=x(x+6)(x+24)`**. The first few
> examples have roots (0,0,p,q), where (p,q)=(308,360),(668668,1990440),
> (−277132848044,514660109040),(16695809521921862640,28041466545675190604). …
> Levin later exhumed a Fermat-type descent given by **Allen T. Goldberg** in 1976,
> which reduces any solution to a "smaller" one, culminating in the case of a triple root.
> **A counterexample to Carroll's original conjecture was also found by Michael J. Miller.**"

（"all" が引用符付きである点も逐語記録——著者自身が完全性に留保を付している。）

### 2.2 判定: **REFUTED-BY-LATER**（Carroll 1989 の *original conjecture*）
- **反証者**: Michael J. Miller。
- **出典**: R. K. Guy, "Unsolved Problems Come of Age", *Amer. Math. Monthly* **96**(10)
  (Dec 1989), 903–909; 当該記述は **p.908**（貼付 l.744）。
- **正直な限界（推測で埋めない）**:
  1. **Carroll の予想本体の逐語は入手不能**。予想は Carroll p.130（**MISSING**）に記載
     （p.129 に "the conjecture given below" とあり本文は次頁）。よって「何が反証されたか」の
     予想文そのものは **[ILLEGIBLE/MISSING]**。
  2. Guy 欄には **Miller の反例多項式は書かれておらず**、Miller の独立文献も
     **参考文献リストに無い**（欄末 REFERENCES を A–T まで確認、"Miller" エントリ不在）。
     したがって **Miller 反例を Sage で検証することは不可能**（多項式が materials に存在しない）。
     この点は正直に UNCHECKED として残す。
- **検証できたこと（machine-checked）**: Guy が「全て」を尽くすと述べる楕円曲線
  `y²=x(x+6)(x+24)` が rank 1・基点 (−8,−16) を持つこと、掲載4例が実際に `P₄` 成員である
  こと、根の平均が整数であること（`guy_carroll.log`）。**曲線と4例は健全**だが、これは
  「Carroll 予想が反証された」という Guy の陳述の**傍証**であって予想文の再現ではない。

### 2.3 BM 2000 との整合（この予想系の引き継ぎ）
- BM 2000（Buchholz–MacDougall)は Carroll の**整数**-derived `Pₙ` を**有理**-derived
  (`Q`-derived, さらに数体 `k`-derived）へ一般化した系譜の中核。
- **同一楕円曲線の共有**: Guy が Carroll `P₄`（整数根）に用いた曲線
  `y²=x(x+6)(x+24)` は、BM 2000 Table 4 の曲線 `z²=w(w−6)(w+18)` と **Q 上同型**
  （`x=w−6`, j=35152/9, 双方 rank 1; `guy_carroll.log`・Lean `guy_eq_bm_curve`）。
  BM Theorem 7 は「全有理-derived 四次 ≡ `x²(x−1)(x−a)`, `a=a(P), P∈E(Q)`」——
  Guy の整数版「根 `(0,0,p,q)` は E(Q) の点で生成」と**同じ曲線・同じ生成構造**。
- **整合の描像**: Carroll(整数)→Guy(整数, 楕円曲線化＋Miller が原予想を反証)→
  BM(有理へ一般化, 同曲線上で Theorem 7 として分類, ただし AUDIT_BM2000 のとおり Thm 7 の
  printed proof は「r,s 有理への橋」を欠き **GAP**、残点は Conjecture 1 と本質同一)。
  **矛盾なし**: Carroll の *original* 予想（完全分類の主張）は Miller に反証されたが、
  正しい完全記述は「楕円曲線 E(Q) 上の点で径数化」であり、これを整数(Guy)・有理(BM)で
  それぞれ具体化した——という一貫した系譜として整合する。
- BM Theorem 4（Schulz Thm 3 の再掲）はこの系譜の**立方段の判定基盤**（3有理根条件）を
  供給しており、§1.2 のとおり再掲は忠実。

---

## 3. 時間表（記録）

| 段階 | 時刻 (2026-07-18) |
|---|---|
| 開始・環境確認 | 13:22:47 |
| 主入力5本 通読・書誌確定 | 〜13:26 |
| BFM Sage 検算 (`bfm.log`,`bfm2.log`) | 13:27 |
| Schulz Sage 検算 (`schulz.log`) | 13:28 |
| Graham–Roberts Sage 検算 (`gr.log`) | 13:29 |
| Guy/Carroll Sage 検算 (`guy_carroll.log`) | 13:30 |
| Griffiths–Hirst Sage 検算 (`gh.log`+recheck) | 13:31 |
| Lean 事前恒等式計算 (`lean_prep`) | 13:33 |
| AuditTierB.lean 作成・初回コンパイル | 13:34 |
| 修正 (norm_num→ring 2件)・再コンパイル 成功 | 13:36 |
| RESULT.md 執筆 | 〜13:40 |

**総経過**: 約 75 分（単一スレッド逐次）。

---

## 4. Lean 宣言（`~/lean/humanities-lean/AuditTierB.lean`）

- **`lake env lean AuditTierB.lean` エラー 0**（exit 0, error 行なし, `sorryAx` 0 件）。
- 宣言数: **theorem 39 + def 1 = 40**。全 theorem の `#print axioms` が **一律**
  `[propext, Classical.choice, Quot.sound]`（= Lean/Mathlib 標準3公理のみ; **ユーザ axiom 0・sorry 0**）。
- 恒等式段は全て `ring`／数値段は `norm_num` で実証明。

**#print axioms 出力（verbatim, 抜粋——全39件同一署名, `lean_axioms.txt` に全文）**:
```
'AuditTierB.bfm_dickson' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditTierB.sch_bm_faithful' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditTierB.gr_general_transform' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditTierB.guy_eq_bm_curve' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditTierB.carroll_third_deriv' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditTierB.gh_exam_cofactor' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditTierB.bg_ab' depends on axioms: [propext, Classical.choice, Quot.sound]
… (全39件同一)
```

**主要 Lean 定理の対応**:
| Lean 名 | 論文・内容 |
|---|---|
| `bfm_dickson`,`bfm_reparam`,`bfm_nicecubic`,`bfm_box`,`bfm_rs_disc` | BFM パラメータ化恒等式 |
| `bfm_intro`,`bfm_intro_deriv` | BFM 導入例の因数分解 |
| `sch_bm_faithful` | **BM 2000 Thm4 = Schulz Thm3 の忠実性**（`36·(−3Δ)=−4P³−27Q²`） |
| `sch_ex2/ex3/ctrex_disc/…` | Schulz 例の判別式 |
| `gr_crit_disc`,`gr_symmetry`,`gr_transform`,`gr_general_*` | Graham–Roberts 帰着・対称性 |
| `guy_basepoint`,`guy_eq_bm_curve` | Guy 基点・**Guy曲線=BM曲線** |
| `carroll_third_deriv`,`carroll308_Pp/Ppp/avg`,`carroll_qn_deriv` | Carroll 平均根整数性・P₄例・生成子 |
| `gh_exam_cofactor`,`gh_type1_disc`,`gh_type2_disc`,`gh_oldknow_*` | GH 試験関係・判別式平方族 |
| `bg_ab`,`bg_sum`,`bg_fpp_root`,`bg_table_r*` | Bruggeman–Gush 構成・表 |

---

## 5. Sage ログ一覧（`/tmp/cc_tierB/`）

| ログ | スクリプト | 内容 |
|---|---|---|
| `bfm.log` | `bfm.sage` | BFM 恒等式・導入例・6/8本 cubic・(x²−r²)(x−s) |
| `bfm2.log` | `bfm2.sage` | BFM box表・三角形表・有理余弦表 |
| `schulz.log` | `schulz.sage` | Schulz Thm3 5例・BM Thm4 忠実性 |
| `gr.log` | `gr.sage` | GR 極大点・対称性・Table1/2 全18行・一般化 |
| `guy_carroll.log` | `guy_carroll.sage` | Guy 曲線 rank1・基点・P₄ 4例・Guy=BM曲線同型 |
| `gh.log` | `gh.sage` | GH 試験関係・(2.3)族・探索表・Lem7.5・Oldknow |
| `lean_prep` (stdout) | `lean_prep.sage` | Lean 用 cofactor/恒等式の事前確認 |
| `lean_axioms.txt` | (lake env lean 出力) | #print axioms 全文＋コンパイル結果 |

---

## 6. 未達成・保留（正直報告）

- **Carroll 予想本体 [ILLEGIBLE/MISSING]**: p.130 未取得のため予想文の逐語不能。
- **Miller 反例 [UNCHECKED]**: 反例多項式が Guy 欄本文・参考文献に存在せず、Sage 検証不能。
- **Guy「"all"」の完全性**: 著者が引用符で留保。反例(Miller)の存在と整合するが、
  掲載4例以降の網羅性は本ジョブでは未検証（曲線 rank1 上の生成という構造のみ確認）。
- **Griffiths–Hirst Thm 7.8 の数論的網羅（`W∪3W` 全域）**: 帰納・具体例は確認したが、
  全 `a` に対する存在の完全証明の再構成は代数核（Lem7.5）確認に留め、UNCHECKED を含む。
- **Bruggeman–Gush Table1 第3行以降 [MISSING]**: 転記が画面下端で切断。
- 上記以外の計算可能な代数的主張は全て Sage 独立再計算で一致（SOUND-MC）。


## POST-AUDIT ADDENDUM (claude.ai, 2026-07-20)
1. Carroll 1989 p.130: 本監査実行**後**に Dr. Fukui が全文を取得し、
   tierB_transcripts/carroll1989_transcript.md に逐語転記済み（CONJECTURE 本文
   (x-193m)(x-141m)(x+167m)^2 を含む、[MC] 検証つき）。本文書の
   「p.130 MISSING/[ILLEGIBLE]」判定は取得前の状態を指す。
2. Guy 欄 p.908 の (p,q) 列 = 正準軌道の同定（2026-07-20 確定）:
   (308,360) は Klamkin 四次式の平行移動（差分多重集合 {52,308,360} 一致）、
   (668668,1990440) = 4·(167167,497610) は n=3 軌道 fiber。Guy は 1989 年に
   軌道の初項を印字していた。当初の「失われた反例の再構成」という読みは誤りで、
   正しくは「印字済みの例の軌道としての同定 + 37 年後の独立再導出」。
   本追補は投稿前敵対レビュー（Opus, 2026-07-20）の指摘 [BLOCKER-1] に基づく。
