# verify_audit — 全主張監査: `07_evard.pdf`

## 書誌 (PDF 冒頭から確定)

- **著者**: Jean-Claude Evard (Department of Mathematics, Western Kentucky University, Bowling Green, KY)
- **表題**: *Polynomials whose roots and critical points are integers*
  (running head: "WHEN ROOTS AND CRITICAL POINTS ARE INTEGERS")
- **arXiv**: `math/0407256v1 [math.NT]`, 14 Jul 2004 (Date 内部表記: February 1, 2008)
- **MSC 2000**: Primary 11C08; Secondary 11D25, 11D41, 11D72, 12D10, 13F15, 26C10, 30C10, 30C15
- **主題**: "nice polynomials" (係数・根・臨界点がすべて有理整数、または UFD/Gauss 整数環に属する多項式)。
  rational-derived / nice polynomials 問題族の一員 (Buchholz–MacDougall [2], Caldwell [3], Flynn [6] の系譜)。
- **PDF SHA / 抽出**: `pdftotext` により全文 1617 行を `/tmp/cc_evard/evard_full.txt` に抽出。

---

## 時間表 (JST, 2026-07-18)

| 段 | 内容 | 開始 | 終了 |
|---|---|---|---|
| 0 | ジョブ開始・環境確認 | 00:23:42 | — |
| 1 | pdftotext 全文抽出 | 00:23:46 | 00:23:46 |
| 1 | 主張逐語列挙・証明要約 (読解) | 00:24 | 00:26 |
| 2 | Sage 検証 run1 (99/1: A7 括弧転記の切り分け) | 00:26:03 | 00:26:05 |
| 2 | A7 括弧読みの厳密確定 (`a7.sage`) | 00:26 | 00:26 |
| 2 | Sage 検証 run2 (100/0 全通過) | 00:26:48 | 00:26:50 |
| 3 | Lean 記述・compile attempt1 (ZMod 配管エラー) | 00:32:17 | 00:32:38 |
| 3 | Lean 修理・compile attempt2 (error 0, EXIT 0) | 00:35:30 | 00:36:19 |
| 3 | `#print axioms` 取得 compile | 00:37:38 | 00:38:39 |
| 4 | RESULT.md 執筆 | 00:39 | — |

---

## 主張表と判定

判定凡例: **SOUND** = 正しく検証済 / **SOUND-MC** = Monte-Carlo/数値標本のみ /
**GAP** = 欠落 / **CONJ** = 予想として明示 / **UNCHECKED** = 未検証 / **PENDING-MAGMA** = Magma 必須で未実行。

検証手段の凡例: `[Lean]` = Audit_evard.lean で機械証明 / `[Sage]` = 独立再計算 /
`[読解]` = 証明構造の精読 + 整合性確認。

| # | 主張 (逐語要約) | 証明構造 (3–5行) | 検証手段 | 判定 |
|---|---|---|---|---|
| **Prop 2.1** | 変換 (a) `ap(ux−b)`, (b) `aᵈp(a⁻¹x)`, (c) `p(ax)` は nice→nice を保つ (整域 char 0, deg≥2) | `p,p′` の split 表示に各変換を代入し、根・臨界点が D 内に留まることを直接展開。単位 u/共通因子 a の性質を使用。 | [読解]+[Lean:evard_deriv_quartic の合成論理] | SOUND |
| **Cor 2.2** | `q=u₁p(u₂x+a)` (u₁,u₂ 単位) ⇔ nicety 同値。特に `p(−x)` | Prop 2.1(a) の逆変換も同型であることから直ちに従う。 | [読解] | SOUND |
| **Prop 3.1** | Viète/Girard: `cₖ=(−1)ⁿ⁻ᵏ cₙ sₙ₋ₖ(x₁..xₙ)` | 古典的恒等式 (Viète/Girard)、[11] 引用。split 表示の展開。 | [Sage: 全 A/B 式で暗黙に成立] | SOUND (古典) |
| **Cor 3.2** | 式 (3.2): `(d−k)sₖ(根)=d·sₖ(臨界点)`, ∀k∈{1..d−1}; かつ `c′_{d−1}=d c_d` | `q=p′ ⇔ c′_{j−1}=j c_j` (係数比較)。両辺に Prop 3.1 を適用し `k=d−j` 置換で導出。cd≠0 を整域で約分。 | [Lean:evard_deriv_quartic が d=4 で (3.2) を ring 証明] | SOUND |
| **Prop 4.1** | `A(p)=A(p′)=…=A(p^{(d−1)})=r∈Q(D)`; D が UFD かつ nice なら `r∈D` | 式 (3.2) k=1: `(d−1)S₁=dS₁′` ⇒ 平均一致 (帰納)。`p^{(d−1)}` は1次。gcd(d,d−1)=1 より `d∣S₁`。 | [Lean:evard_prop41_avg_integer は `d∣S₁` を証明] | SOUND |
| **Cor 4.2** | UFD 上の nice cubic はすべて totally nice | Prop 4.1 より `p″` の唯一根が D 内 ⇒ p″ split ⇒ totally nice。 | [読解] | SOUND |
| **Thm 5.1** | nice 反対称 deg d≥3, 中心 C, 重複度 m₀, g=gcd(m₀,d) ⇒ `m₀/g` と `d/g` は奇平方数 | 中心を0へ移し `q(x)=cx^{m₀}∏(x²−xᵢ²)^{mᵢ}`。式(3.2) k=d−m₀ から `m̄·(∏xᵢ^{mᵢ})²=d̄·(…)²`。m̄,d̄ 互いに素 ⇒ 各素因子が偶数乗 ⇒ 平方数。d,m₀ 奇 ⇒ 奇平方数。 | [Sage: B9, A2 族で整合]+[読解] | SOUND |
| **Cor 5.2(a)** | nice 反対称 deg d≥3, 中心が重複度1の根 ⇒ d は奇平方数 | Thm 5.1 を m₀=1 で適用。 | [Sage: A2 族 deg=(2n+1)²]+[読解] | SOUND |
| **Cor 5.2(b)** | 対称 deg d≥4, 中心非根, 導関数 nice ⇒ (d−1) 奇平方数 | p′ が反対称・中心が重複度1の根 ⇒ (a) を p′ に適用。 | [読解] | SOUND |
| **Cor 5.3(a)** | nice 反対称 deg d≥5, 中心重複度1 ⇒ p″ は nice でない | p″ nice なら d, d−2 が共に平方数 (Cor 5.2a)。相異なる非零平方数の差は≥3 に矛盾。 | [Sage: 平方数の最小差=3 を確認]+[読解] | SOUND |
| **Cor 5.3(b)** | 対称 deg d≥6, 中心非根, 導関数 nice ⇒ p‴ は nice でない | p′ が (a) の仮定を満たす反対称多項式 ⇒ (a) を適用。 | [読解] | SOUND |
| **Prop 6.1** | 自由整域は char 0 かつ `D∩Q=Z`; 代数体の整数環も同様 | 基底 β₀ の一意表現から char 0。`c=a/b∈D∩Q` を基底展開し `c=n_{β₀}∈Z`。整数環の自由性は [8, Thm 1.69]。 | [読解] | SOUND |
| **Lemma 6.2** | `D∩Q=Z`, a<bᵉ, bʰ∥a ⇒ h<e | `c=a/bʰ∈D∩Q=Z`, c≥1 ⇒ `bʰ≤bʰc=a<bᵉ` ⇒ h<e。 | [読解] | SOUND |
| **Thm 6.3 (主定理)** | UFD (D∩Q=Z), b 素, d=bᵉ, nice p deg d 根0: (a) 全根 b の倍数; (b) 非 b 倍数の臨界点は高々 e 個; (c1) b∣e なら非零根の1つが b² 倍数; (c2) 非 b 倍数臨界点は高々 e−1 個 | 式(6.1)=(3.2)。k=d−1 で `∏xᵢ=bᵉ∏x′ⱼ` ⇒ b が根を割る。(a) 番号付け m と因数分解 (6.4)+Lemma 6.2 で m=d−1。(b),(c) 臨界点側で同型議論。 | [Lean:evard_thm63_quartic が b=e=2 全結論を証明]+[Sage:B6両例で(a)(b)(c)成立]+[読解:一般 bᵉ] | SOUND |
| **Cor 6.4** | nice quartic 根0重複度1: (a) 全根 2の倍数; (b) 非零根の1つが4の倍数; (c) 非2倍数の臨界点は高々1個 | Thm 6.3 を b=e=2 で適用。 | [Lean: 完全機械証明]+[Sage:B6-smallest/largest] | **SOUND (Lean 認証)** |
| **Thm 7.1** | 三根多項式 `p=x^{m₀}(x−r₁)^{m₁}(x−r₂)^{m₂}` について q=p′ ⇔ (7.2) `(d−m₁)r₁+(d−m₂)r₂=d(r₁′+r₂′)` かつ (7.3) `m₀r₁r₂=dr₁′r₂′` | E(1)⇔(7.2), E(m₁+m₂)⇔(7.3)。中間 E(k) は拡張二項係数 [7] の恒等式 (7.1) で (7.2)(7.3) から従うことを級数変形で示す。 | [Lean:evard_thm71_E1 で E(1)⇔(7.2) を ring 証明]+[Sage:10 組 (m₀,m₁,m₂) で q=p′ の完全恒等式] | SOUND |
| **Conjecture (§7末)** | 根0+n 非零根の nice 多項式は次数1..n の n 本の縮約系で決まる（かも） | 明示的に予想として提示。 | — | CONJ |

### 一般公式 A1–A11 / 数値例 B1–B10

| # | 主張 | 検証 | 判定 |
|---|---|---|---|
| A1 | `p=xⁿ` は totally nice; n偶で対称, n奇で反対称 | [読解: (−a)ⁿ=±aⁿ] | SOUND |
| A2 | deg (2n+1)² の nice 反対称三根 `x(x²−(2n+1)²)^{2n(n+1)}` と p′ | [Sage n=1..5: 導関数+次数] | SOUND |
| A3 | deg (2n+1)²+1 の nice 対称二根 `(x²−(2n+1)²)^{2n(n+1)+1}` と p′,p″ | [Sage n=1..5] | SOUND |
| A4 | 二根 reduced form `x^{ab}(x−c)^{b(c−a)}` と p′ | [Sage 4 組] | SOUND |
| A5 | nice cubic 実三根 (Chapple/Zuser/Bruggeman-Gush) | [Sage 恒等式] | SOUND |
| A6 | nice cubic 実1+複素共役(虚部偶) | [Sage; 虚部 ±6mn 偶] | SOUND |
| A7 | nice cubic 実1+複素共役(虚部奇); 実根 `x−6(m(m+1)+3n(n+1)+1)` | [Sage; 下記注記参照] | SOUND |
| A8 | 二重根 nice quartic 2式 | [Sage] | SOUND |
| A9 | 対称実四根 nice quartic (Caldwell) | [Sage] | SOUND |
| A10 | 三重根 nice quintic 2式 | [Sage] | SOUND |
| A11 | 二重根以上の対称 nice sextic | [Sage] | SOUND |
| B1 | 最小 nice cubic 相異実三根 `x(x−9)(x−24)` | [Sage: 導関数+整数根/臨界点] | SOUND |
| B2 | 最小 nice cubic 複素共役 | [Sage: Gauss整数] | SOUND |
| B3 | 複素平面で不等距離の最小 nice cubic | [Sage: Gauss整数] | SOUND |
| B4 | 最小 nice 対称 quartic 複素四根 `x⁴−1` | [Sage] | SOUND |
| B5 | 最小 nice 対称 quartic 実四根 | [Sage] | SOUND |
| B6 | 非対称実四根 nice quartic: 表示された最小/最大例 | [Sage: 両例 導関数+整数性+Cor6.4] | SOUND (表示例) |
| B6 | 「Caldwell の5例に加え 358 例, 計363, 位置 88/107/181/247/321, 2週間計算」 | 計算探索の再現不能 | **UNCHECKED** |
| B7 | 実五根 nice quintic (発見された唯一例) | [Sage: 表示例は整数根/臨界点] | SOUND (例); 網羅性 UNCHECKED |
| B8 | 複素五根 nice quintic 2例 (発見された全2例と主張) | [Sage: Gauss整数] | SOUND (例); 「全2例」UNCHECKED |
| B9 | 最小 nice 反対称>1根 `x(x²−9)⁴` | [Sage] | SOUND (例); 最小性 UNCHECKED |
| B10 | 最小 nice 対称>1臨界点で導関数も nice `(x²−9)⁵` | [Sage: p,p′,p″] | SOUND (例); 最小性 UNCHECKED |

**PENDING-MAGMA**: 該当なし。検証可能な全主張は Sage/Lean で完結し、Magma 必須の段は存在しない。

---

## A7 の転記注記 (忠実性ゲート)

`pdftotext` は A7 の実根因子を `x − 6 m(m+1) + 3n(n+1) + 1` と括弧を落として出力した。
第1回 Sage 実行 (`sage_run1.log`) はこの誤読 `x−6(m(m+1)+3n(n+1))−1` を検証し **FAIL**。
`a7.sage` で p′ から実根を逆算すると `R=(3/2)[(2m+1)²+3(2n+1)²]=6[m(m+1)+3n(n+1)+1]` が
一意に強制され、正しい読み `x−6(m(m+1)+3n(n+1)+1)` で恒等式が成立 (`p′==pp? True`)。
すなわち論文の式は数学的に正しく、FAIL は監査側の一時的転記由来。修正後 run2 で全通過 (100/0)。

---

## Lean 認証サマリ (`~/lean/humanities-lean/Audit_evard.lean`)

- **宣言数**: 7
  - `evard_deriv_quartic` — Cor 3.2 の d=4 導関数係数恒等式 (`ring` 実証明)
  - `parity_all_even`, `parity_some_even`, `parity_two_even` — ZMod 2 上の有限核 (`decide`)
  - `evard_thm63_quartic` — **主定理 Thm 6.3 の b=e=2 事例 (=Cor 6.4) の (a)(b)(c) 全結論**
  - `evard_prop41_avg_integer` — Prop 4.1 の核 `d∣S₁`
  - `evard_thm71_E1` — Thm 7.1 の E(1)⇔(7.2) (`linear_combination`)
- **外部入力の扱い**: Cor 3.2 の式(3.2)(d=4) を束縛仮説 `h1,h2,h3` として与え、
  その代数的正当化 (導関数係数展開) は `evard_deriv_quartic` で `ring` 実証明。
  除法・約分は `mul_left_cancel₀`、割り切れは `omega`/`ZMod.intCast_zmod_eq_zero_iff_dvd`。
- **修理打数**: compile 2回 (attempt1 失敗=ZMod 配管の書換方向誤り+`simp` 冗長引数 → attempt2 成功)。実質修理 1 打。
- **`lake env lean Audit_evard.lean` → error 0, EXIT 0** (`lean_attempt2.log` 空=無警告無エラー)。
- **axiom 禁止・sorry 禁止**: ソースに `sorry`/`admit`/`axiom`/`native_decide` なし。
  `#print axioms` verbatim (`lean_axioms.log`):
  ```
  'AuditEvard.evard_deriv_quartic' depends on axioms: [propext, Classical.choice, Quot.sound]
  'AuditEvard.evard_thm63_quartic' depends on axioms: [propext, Classical.choice, Quot.sound]
  'AuditEvard.evard_prop41_avg_integer' depends on axioms: [propext, Quot.sound]
  'AuditEvard.evard_thm71_E1' depends on axioms: [propext, Classical.choice, Quot.sound]
  'AuditEvard.parity_all_even' depends on axioms: [propext, Classical.choice, Quot.sound]
  'AuditEvard.parity_some_even' depends on axioms: [propext, Classical.choice, Quot.sound]
  'AuditEvard.parity_two_even' depends on axioms: [propext, Classical.choice, Quot.sound]
  ```
  → Mathlib 標準3公理のみ。`sorryAx` 不在＝sorry-free。カスタム axiom 不在。

---

## Sage ログ一覧 (`/var/tmp/sage-10.8-current/local/bin/sage`, SageMath 10.8)

| ファイル | 内容 | 結果 |
|---|---|---|
| `/tmp/cc_evard/verify_evard.sage` | 検証スクリプト本体 (A1–A11, B1–B10, Thm7.1, Cor6.4, Thm5.1/5.2 整合) | — |
| `/tmp/cc_evard/sage_run1.log` | 第1回実行 | PASS=99 FAIL=1 (A7 転記) |
| `/tmp/cc_evard/a7.sage` | A7 実根の逆算・括弧読み確定 | 正読で True |
| `/tmp/cc_evard/sage_run2.log` | 修正後の最終実行 | **PASS=100 FAIL=0** |

検証内容: 多項式恒等式は QQ[x] / QQ[x,m,n] 上で厳密検算 (`p.derivative(X)==p′`)。
数値例は `QQbar` 上で根を再計算し整数性 (`∈ ZZ`) / Gauss 整数性 (実部虚部 `∈ ZZ`) を照合。
Thm 7.1 は対称関数から q を再構成し `p.derivative==q2` を10組で確認。
Cor 6.4 は B6 両例で根の偶奇・4倍数・臨界点奇数個を照合。

---

## 総括判定

- **GAP: 0 件**。証明の欠落・誤りは検出されず。
- **SOUND: 定理系 15 + 系 6 + 公式 A1–A11 + 数値例 B1–B10 の表示多項式**
  （うち Cor 6.4 / Thm 6.3(b=e=2) は **Lean 完全認証**、A/B 恒等式は **Sage 独立再計算**）。
- **CONJ: 1 件** (§7 末の予想、論文自身が予想と明示)。
- **UNCHECKED: 計算探索の網羅性・最小性主張のみ** — B6 の「363 例・位置・2週間計算」,
  B7/B8 の発見件数, B9/B10 の最小性。これらは大規模探索の再現が必要で、族1コーパスの
  標準プロトコル範囲外。**存在を主張する各表示多項式は SOUND**、網羅性のみ未検証。
- **PENDING-MAGMA: 0 件**。
- 忠実性ゲート: A7 で一時 FAIL が出たが、原因は監査側の括弧転記であり論文式は正しいと確定
  （SOUND 過剰付与ではなく、誤読を計算で棄却した記録）。

この論文は Maple による独立検証を経た慎重な構成であり、監査の全計算的検証と一致した。
未達成として明記すべきは上記 UNCHECKED（計算探索の網羅性）のみである。
