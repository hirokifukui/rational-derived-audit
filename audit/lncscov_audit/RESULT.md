# verify_audit — 05_lncs_coverings.pdf

## 書誌 (PDF 冒頭から確定)

- **著者**: E. V. Flynn (Mathematical Institute, University of Oxford; flynn@maths.ox.ac.uk)
- **表題**: *Coverings of Curves of Genus 2*
- **媒体**: Lecture Notes in Computer Science 系サーベイ（本文引用 [16],[17] は 2001 年刊 ⇒ 執筆 ≈ 2001–2002。ANTS 型 proceedings survey）
- **ページ**: PDF 20 ページ。全文抽出済 (`lncscov_layout.txt` 992 行)。
- **種別**: サーベイ論文。番号付主張 Theorem 1–10, Lemma 1–3, Conjecture 1–2, Example 1–9。

## 問題族スコープ

ジョブ指定の問題族 = **rational-derived / nice polynomials = Q-derived 多項式**。
本文の Q-derived スレッド（Conjecture 1,2 / Theorem 1 / Lemma 3 / Example 6 / Theorem 8 /
曲線 C4）を **IN-SCOPE** として重点監査。他の結果（周期5サイクル、Plato 婚姻数、
Diophantus 曲線 C3、Serre 曲線、x²+y⁸=z³、x⁸+y³=z²）は **OUT-OF-SCOPE**：主張列挙 +
恒等式・数値の忠実性スポットチェックのみ。

---

## 時間表 (JST)

| 段 | 内容 | 時刻 |
|----|------|------|
| 0 | 開始・パス確認 | 2026-07-18 12:29:24 |
| 1 | pdftotext 全文抽出 (layout+raw) | 12:29 |
| 1 | 全主張逐語列挙・証明構造要約 | 12:30–12:34 |
| 2 | Sage 代数恒等式（判別式積・C4 変換） | 12:32–12:35 |
| 2 | Sage 楕円曲線 rank（Q 上：E0, C4 proof 4本, twist） | 12:33–12:36 |
| 2 | Sage 数体上 rank（E1/E2 over Q(α), E3/E4 over Q(√−15)） | 12:38–12:41 |
| 2 | Sage 点検証・有界探索・J1/J2/J3/J4 | 12:39–12:44 |
| 2 | PDF ページ画像レンダで式・数値目視確認 | 12:35–12:42 |
| 3 | Lean 骨格 Audit_lncscov.lean 作成 | 12:44 |
| 3 | lake env lean コンパイル（修理4打→エラー0） | 12:46–13:10 |
| 3 | #print axioms 確認（標準公理のみ） | 13:12 |
| 4 | RESULT.md 出力 | 13:14 |

---

## 主張表

凡例: SOUND=独立再計算で確認 / SOUND-MC=中核は健全だが完全性が引用計算依存
/ GAP=誤り(逐語引用) / CONJ=著者自身が予想と明示 / UNCHECKED=独立再検証不能(外部引用)
/ PENDING-MAGMA=genus-2 の genuine 2-descent が必要で Sage 不可。

### IN-SCOPE（Q-derived 族）

| # | 主張(要約) | 判定 | 根拠 |
|---|-----------|------|------|
| Conjecture 1 | 型 p₁,₁,₁,₁ の Q-derived は存在しない | **CONJ** | 著者が未解決予想と明示（曲面、未解決）|
| Conjecture 2 | 型 p₃,₁,₁ の Q-derived は存在しない | **CONJ→SOUND-MC** | 予想として提示、Theorem 8 で（Chabauty で）証明 |
| Theorem 1 | Conj1,2 成立なら全 Q-derived は4形に同値 | **SOUND-MC** | 判別式簡約→C4 は ring 確認; E0 rank1=SOUND; 第3形 x(x−1)(x−v(v−2)/(v²−1))・第4形 x²(x−1)(x−s(w,z)) は複数標本で真に Q-derived と確認。分類の**網羅性**は [5] 引用=UNCHECKED |
| Lemma 3 | C4(Q)={∞±,(±3,±432)} ⟹ Conjecture 2 | **SOUND** | 判別式積恒等式・a=(X−3)/(X+3),b=6Y/(X+3)³ 変換とも Lean ring 実証明 |
| Example 6 | J4: tor 位数4, rank 2, 生成元記載 | **SOUND** | rank(Eᵃ)+rank(Eᵇ)=1+1=2; 2-torsion は3個の {(αᵢ,0),(βᵢ,0)} で (Z/2)² 位数4 |
| Theorem 8 | 型 p₃,₁,₁ の Q-derived は存在しない | **SOUND-MC** | 代数簡約 SOUND; C4(Q) 完全性は Q(√−15) 上 elliptic Chabauty [16]（E3,E4 rank1・Example8 の x∈Q 点は確認、Strassmann 段は p-進未再現）|

補助 (IN-SCOPE 計算):

| 主張 | 判定 | 根拠 |
|------|------|------|
| E0: z²=w(w−6)(w+18) rank 1 | **SOUND** | Sage rank=1, tors 位数4 |
| Example 2: E3,E4 rank 1 over Q(√−15) | **SOUND** | rank_bounds=(1,1) 両曲線 |
| Example 8: E3,E4 の x∈Q 点 | **SOUND**(点は曲線上) / 完全性 SOUND-MC | 全点 on-curve 確認 |
| 判別式恒等式 disc積=96²·(4a²−7a+4)(9a²−12a+9)(4a²−2a+4) | **SOUND** | Lean ring (`conj2_disc_product`) |
| C4 変換恒等式 N₁N₂N₃=36(X²+15)(X²+45)(X²+135) | **SOUND** | Lean ring (`C4_transform`); N₁=X²+135,N₂=6(X²+45),N₃=6(X²+15) |
| C4 proof 楕円 x(x+45)(x+135) rank 0 | **SOUND** | Sage rank=0 |
| C4 proof 24x(x+45)(x+135) rank 2 | **SOUND** | Sage rank=2 |
| C4 proof 54x(x+15)(x+135) rank 1 | **SOUND** | Sage rank=1 |
| C4 proof 144x(x+15)(x+45) rank 1 | **SOUND** | Sage rank=1 |
| C4 点 (±3,±432): F(3)=432²=186624 | **SOUND** | norm_num / Sage |
| C4 X=±15 → 23328000 非平方 | **SOUND** | Sage is_square=False |

### OUT-OF-SCOPE（列挙 + スポットチェック）

| # | 主張(要約) | 判定 | 根拠 |
|---|-----------|------|------|
| Lemma 1 | C1(Q)=6点 ⟹ 周期5有理二次多項式なし | 列挙(簡約文) | 前提は Example 9 |
| Lemma 2 | C2(Q)=4点 ⟹ Nuptial 解が4個 | 列挙(簡約文) | 前提は Theorem 4 |
| Theorem 2 (Strassmann) | Zₚ[[X]] の零点数 ≤ ℓ | **UNCHECKED** | 標準定理 (Cassels 教科書) |
| Theorem 3 | 周期5の有理二次多項式なし | **SOUND-MC** | C1: disc=2¹²·3701 確認, 6点確認, J1 rank≥1 確認; 完全性=[14] Strassmann(未再現), rank上界=PENDING-MAGMA |
| Theorem 4 | a²+b²=c²,a³+b³+c³=d³ の整数解4個 | **SOUND-MC** | 4解の数値 SOUND; 完全性 via C2 (rank≥1 確認, 上界 PENDING-MAGMA) |
| Theorem 5 (Chabauty) | rank≤g−1 ⟹ 有理点有限 | **UNCHECKED** | 古典定理 (Chabauty 1941) |
| Theorem 6 | x²+y⁸=z³ の解 | **SOUND**(数値) / 完全性 UNCHECKED | 1549034²+33⁸=15613³ 確認; 完全性=[2] |
| Theorem 7 | C3(Q)=Diophantus 曲線6点 | **SOUND-MC** | J3 rank2=SOUND, 6点確認, Example7 点(1/4,…)確認; 完全性=Chabauty([28],[15]) |
| Theorem 9 | x⁴+y⁴=17 の解4組(±) | **SOUND**(数値・恒等式(55)) / 完全性 UNCHECKED | 解確認, 式(55) nlinarith 確認; 完全性=Q(√2,√17) elliptic Chabauty [17] |
| **Theorem 10** | x⁸+y³=z² の解に z=**3004207** | **GAP（誤植）** | 下記参照。正しくは z=**30042907** |
| Example 1 | E1 rank1(生成元記載), E2 rank0 | **SOUND** | E1 short-model rank_bounds=(1,1); E2 rank=0; 両生成元 on-curve |
| Example 3 | J1 rank1 tor={O} | rank≥1 **SOUND** / 上界 **PENDING-MAGMA** | D=2D1={(0,1),(−3,1)} は位数≤24 に非零(=∞位数); genuine genus2 2-descent 要 |
| Example 4 | J2 rank1 tor 位数3 | rank≥1 **SOUND** / 上界 **PENDING-MAGMA** | D2={(1,1),∞} ∞位数; C2 は Q(2^⅓) 上でしか bielliptic 化せず |
| Example 5 | J3 rank2 tor={O} | **SOUND** | rank(Eᵃ)+rank(Eᵇ)=1+1=2 (C3=G(X²) bielliptic) |
| Example 7 | E1(Q(α)) の x∈Q 点 | 点 **SOUND** / 完全性 UNCHECKED | (1/4,1/8−α/2+α²/4) on-curve 確認 |
| Example 9 | C1(Q)=6点 (Table 1 + Strassmann) | **SOUND-MC** | 上記 Theorem 3 と同 |
| §6 / C6 | C6(Q)=6点 (初等 resultant) | **SOUND** | y²=x⁴+1, y²=2(x⁴+1) 共に rank0; gcd 論法初等・再現可; 6点確認 |
| Theorem 10(本体) | 10本の genus2 曲線 … | **UNCHECKED** | 完全性=[3] |

---

## GAP 逐語引用 (Theorem 10 — OUT-OF-SCOPE の誤植)

PDF 19ページ、Theorem 10（画像 `t10num.png` で目視確認、pdftotext raw/layout 双方も一致）:

> Theorem 10 The only x, y, z ∈ Z with (x, y, z) = 1 and xyz ≠ 0, satisfying
> x⁸ + y³ = z² are (x, y, z) = (±1, 2, ±3), (±43, 96222, **±3004207**).

**誤り**: 43⁸ + 96222³ = 902576261010649 = **30042907²**（8桁）。
印字 `3004207`（7桁）は `3004207² = 9025259698849` で 43⁸ 未満、解たり得ない。
正しい z は **30042907**（Bruin [3] の既知解）。数字「9」1桁と「0」の脱落による誤植。
（Lean: `thm10_correct_z`, `thm10_printed_z_wrong` で機械確認。本問題族外のため
最終判定に影響せず、忠実性メモとして記録。）

---

## 忠実性メモ（OCR ではなく紙面の実体）

- Theorem 1 第3形は **x(x−1)(x − v(v−2)/(v²−1))**（末尾に平方なし。"²" は分母 v²−1 のもの）。
  高解像レンダ (`t1crop2.png`) で確定。この形は v=3,4,5,1/2,7,5/3 の全標本で真に Q-derived
  （c²−c+1 が平方）。第4形は **x²(x−1)(x − 9(2w+z−12)(w+2)/((z−w−18)(8w+z)))**、
  E0 上の点で全標本 Q-derived。両形とも忠実。

---

## Lean 形式化 (~/lean/humanities-lean/Audit_lncscov.lean)

**コンパイル結果**: `lake env lean Audit_lncscov.lean` → **EXITCODE=0（エラー0・warning0）**。
Lean 4 (v4.31.0-rc1) + Mathlib rev d568c8c。宣言数 **24**、axiom **0**、sorry **0**、修理打数 **4**。

`#print axioms`（verbatim 転記）:
```
'AuditLncscov.conj2_disc_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditLncscov.C4_transform' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditLncscov.prod_a_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditLncscov.discriminants' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditLncscov.C4_point' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditLncscov.C1_points' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditLncscov.thm8_conditional' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditLncscov.serre_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditLncscov.thm10_correct_z' depends on axioms: [propext]
'AuditLncscov.thm10_printed_z_wrong' depends on axioms: [propext]
```
標準 Mathlib 公理のみ（`sorryAx` 不在、独自 `axiom` 不在）。

宣言一覧（主定理 transcript 骨格）:
- `q_expand` — q=x³(x−1)(x−a) 展開（ring）
- `discriminants` — 3つの二次の判別式 c₁²−4c₀c₂（ring）※導関数展開は sage_alg.sage で確認
- `conj2_disc_product` — disc積 = 9216·(4a²−7a+4)(9a²−12a+9)(4a²−2a+4) （ring）… **Conjecture 2 の方程式化**
- `num_factor1/2/3` — N₁=X²+135, N₂=6(X²+45), N₃=6(X²+15) （ring）
- `C4_transform` — N₁N₂N₃=36(X²+15)(X²+45)(X²+135) （ring）… **C4 への変換**
- `prod_a_eq` — a=(X−3)/(X+3) で積=36·target/(X+3)⁶ （field_simp+ring）… b=6Y/(X+3)³ で b²=(…)⟺Y²=target
- `C4_point`, `C4_X15_value`, `C1_points`, `C2_point`, `C3_points`, `C6_points` — 点検証 (norm_num)
- `nuptial_solutions`, `serre_solutions`, `serre_identity`, `thm6_solution` — 忠実性 (norm_num/nlinarith)
- `thm10_correct_z`, `thm10_printed_z_wrong` — Theorem 10 誤植の機械確認
- `OnC4`, `thm8_conditional`, `X3_gives_a0` — Chabauty 完全性を束縛仮説とした Theorem 8 条件付

外部入力は全て束縛仮説（rank、Chabauty 完全性 = `chabauty` 仮説）。恒等式段は全て ring/norm_num。
修理打数内訳: (1) 導関数 simp の numeral 変換, (2) 二相 simp, (3) 導関数補題除去+prod_a_eq化+thm8修正, (4) doc-comment 構文。

---

## Sage ログ一覧 (/tmp/cc_lncscov/)

- `sage_alg.sage` / `sage_alg2.sage` — 判別式恒等式・C4 変換（disc積/claimed=9216=96²; rhs·(X+3)⁶/36=target 差=0）
- `sage_ranks.sage` — 点検証・disc(C1)=2¹²·3701・E0 rank1・x(x+45)(x+135) rank0
- `sage_ranks2.sage` — twist rank 2,1,1（全 MATCH）
- `sage_j4.sage`/`sage_j4b.sage` — Eᵃ,Eᵇ rank 1+1=2, (Z/2)² torsion
- `sage_misc.sage` — 例 f=x(x−1)(x−8/3) Q-derived・Nuptial・Serre 恒等式(55)=0・Thm6/10 数値
- `sage_inv.sage` — Theorem1 形の解釈探索・E0 第4形・Thm10 正 z=30042907
- `sage_t1fix.sage` — 第3形 x(x−1)(x−v(v−2)/(v²−1)) Q-derived 全標本 True
- `sage_nf.sage`/`sage_nf2.sage`/`sage_pts.sage` — E1/E2 over Q(α), E3/E4 over Q(√−15) rank, Example7/8 点
- `sage_jac.sage` — J3 rank2, C1/C2/C3/C6 有界点探索（余分な小点なし）
- `sage_j1j2.sage` — J1(D=2D1)/J2(D2) ∞位数 ⇒ rank≥1
- `sage_c4pts.sage` — C4 点探索（(±3,±432) は直接評価で確認）

---

## 総括

- **IN-SCOPE（Q-derived 族）の中核は全て SOUND**：Conjecture 2 の判別式簡約と C4 への
  変数変換は Lean `ring` で厳密実証明。E0 rank1、C4 証明中の全楕円曲線 rank(0,2,1,1)、
  E3/E4 rank1、J4 rank2・torsion、Theorem 1 の両パラメータ族の Q-derived 性、全て独立再計算で一致。
- **Theorem 8 / Example 9 / Theorem 3,4,7 の「完全性」**（C(Q) が記載点で尽きる）は
  Chabauty/Strassmann 計算依存 ⇒ **SOUND-MC**。genus-2 の genuine rank 上界（J1,J2）は
  **PENDING-MAGMA**（Sage に genus-2 2-descent なし; A9 SSH 禁止のため未実行）。rank 下界は確認済。
- **唯一の実誤り**は OUT-OF-SCOPE の **Theorem 10 の z の誤植**（3004207 → 正 30042907）。
  本問題族に影響なし。SOUND 過剰付与を避け、完全性主張は SOUND-MC に留めた。
