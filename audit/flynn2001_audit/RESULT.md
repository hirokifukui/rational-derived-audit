# RESULT — Flynn 2001 全主張監査（族1 第二の柱）

対象: E. V. Flynn, "On Q-Derived Polynomials", Proc. Edinb. Math. Soc. (2) 44 (2001) 103–110.
主張: BM 2000 の Conjecture 2（= 本論文 Conjecture 1.2, type p3,1,1 五次は Q-derived 不可）の証明。
監査者: 単一スレッド逐次実行。オーケストレーション不使用。数値は独立再計算（Sage 10.8）。判定不能は正直に明記。

## ⟦総合判定: SOUND⟧
Conjecture 1.2（Theorem 3.3）の証明は **健全**。検証可能な全計算主張が独立再計算と一致した。
唯一の瑕疵は変換 (1.2) の指数の**誤植**（数学的内容に影響なし）。数学的 gap は検出されず。
最も load-bearing な鍵（E^a,E^b の rank 1、C1 の Jacobian rank 2、**E5,2 の K 上 rank 1**、
h(X) 因数分解、µ 像、有理点リストの完全性）は Sage の厳密計算で確認済み。

---

## 時間表 (JST)
| 段 | 内容 | 時刻 |
|----|------|------|
| 段1 開始 | 環境確認・PDF 抽出 | 2026-07-18 00:12:49 |
| 段1 完了 | 全文抽出・精読メモ照合・依存グラフ | 2026-07-18 00:13:38 |
| 段2 完了 | 忠実性ゲート + Sage 計算検証（全11本） | 2026-07-18 00:25:47 |
| 段3 完了 | Lean 骨格化（AuditFlynn2001.lean, エラー0） | 2026-07-18 00:45:31 |
| 段4 完了 | 判定・RESULT.md | 2026-07-18 00:46:03 |

---

## 段1: 主張の逐語列挙と依存グラフ

### 番号付き主張
- **Conjecture 1.1** (§1): type p1,1,1,1 は Q-derived でない。〔本論文では証明せず・背景〕
- **Conjecture 1.2** (§1): type p3,1,1 は Q-derived でない。〔本論文の目標〕
- **Theorem 1.1** (§1): Conj 1.1 & 1.2 が真なら全 Q-derived 多項式は4族のいずれかに同値。
  〔[1]=BM から引用。E0: z²=w(w−6)(w+18) は rank 1。= BM の Theorem 2〕
- **式(1.1)**: q(x)=x³(x−1)(x−a) が p3,1,1 Q-derived ⟹ b1²=4a²−2a+4, b2²=9a²−12a+9, b3²=4a²−7a+4。
  〔q'''(x), q''(x)/x, q'(x)/x² の判別式が平方であることから。[1] で観察済み〕
- **式(1.2)**: 変換 a=(X−3)/(X+3), bi=Yi/(X+3)³ で genus 5 曲線 F1: Y1²=6(X²+15), Y2²=6(X²+45), Y3²=X²+135。
- **式(1.3)**: F1 は写像 (X,Y1,Y2,Y3)↦(X, Y1Y2Y3/6) で genus 2 曲線 C1: Y²=(X²+15)(X²+45)(X²+135) を覆う。
- **式(1.4)**: C1 の Jacobian J は Q 上 E^a×E^b と同種。両者 rank 1 ⟹ J(Q) rank 2。
- **§2 一般論 / Lemma 2.1**: C: Y²=(X²−k)(X²−rk)(X²−r²k)。第二の involution から新同種 φ:A→J（A は E(2.5) の Weil 制限）。
  単射準同型 µ (2.6)。恒等式 (2.9) に立脚し (X,Y)∈C(Q) は G,Ei,1,Ei,2 (2.10) を満たす。
- **Lemma 3.1**: C1 について J(Q)/φ(A(Q)) は D1..D8 の8元（Boolean 群）。µ 像 (3.1) を列挙。
  〔[1] の J(Q) torsion & rank、[6] の {∞+,∞+}∉2J(Q) 判定法（h(X) 因数分解）に立脚〕
- **Lemma 3.2**: F1 の affine 有理点は (±3,±12,±18,±12) のみ。
  〔i=1..4: e≠6 で消去。i=6,7: 5-adic。i=5,8: E5,2 rank 1 + 楕円 Chabauty(Flynn-Wetherell)+11-adic 冪級数〕
- **Theorem 3.3**: type p3,1,1 は Q-derived でない。〔Lemma 3.2 ⟹ X=±3,∞ ⟹ a=0,∞,1 は退化値〕

### 依存グラフ
```
Theorem 3.3 (Conj 1.2)
  ├─ 式(1.1)[BM] →(1.2)変換→ F1 point   ← 独立検算: 判別式・変換・covering  [SOUND]
  └─ Lemma 3.2  (F1(Q) 決定)
       ├─ Lemma 2.1 恒等式(2.9)→(2.10)   ← 独立検算: 3恒等式  [SOUND]
       ├─ Lemma 3.1 (J(Q)/φA(Q)=8元, µ像)
       │    ├─ [1] BM: J torsion=⟨D2,D3⟩, rank 2
       │    ├─ E^a,E^b rank 1 (1.4)        ← Sage 独立計算  [SOUND]
       │    └─ [6] h(X) 判定 {∞+,∞+}∉2J   ← Sage 因数分解  [SOUND]
       ├─ i=6,7: 5-adic norm 論法          ← 可検証部分確認  [SOUND-追跡]
       └─ i=5,8: E5,2 rank 1(over K)+[7] 11-adic
            └─ E5,2 rank 1                   ← Sage 2-descent (1,1)  [SOUND]
            └─ 11-adic 冪級数(3.5)           ← 結論を全探索で傍証  [SOUND-追跡]
```

---

## 段2: Sage 計算検証（独立再計算）

### 忠実性ゲート — 検出事項
**⚠ 誤植1件（数学的影響なし）**: 式(1.2)・Theorem 3.3 の変換で `bi = Yi/(X+3)³` とあるが、
正しい指数は **1**（`bi = Yi/(X+3)`）。検算: (4a²−2a+4)(X+3)² = 6(X²+15) 等が厳密に成立し、
F1 の実点 (3,12,18,12) は指数1で a=0（退化値）に正しく戻る（指数3では b1²=1/324≠4 と矛盾）。
F1 の方程式自体は正しく、証明の論理は不変。**benign typo**。

### 主張別検算表
| 主張 | 検算内容 | 結果 | 判定 |
|------|---------|------|------|
| (1.1) 判別式条件 | q'''=60x²−(24a+24)x+6a 等。disc = 144·(4a²−2a+4), 16·(9a²−12a+9), 4·(4a²−7a+4)。定数は平方 | 一致 | **SOUND** |
| (1.2) 変換→F1 | (quad)(X+3)²=F1右辺（3本）。実点(3,12,18,12)↦a=0 | 一致（指数は1が正、論文3は誤植） | **SOUND**(誤植注記) |
| (1.3) covering | (Y1Y2Y3/6)² = ∏(X²+…) | 差=0 | **SOUND** |
| (1.4) E^a rank | Y²=(z+15)(z+45)(z+135) | rank=analytic_rank=1, tors=4 | **SOUND** |
| (1.4) E^b rank | Y²=(15z+1)(45z+1)(135z+1) | rank=analytic_rank=1, tors=4 | **SOUND** |
| (1.4) J rank | C1 の Jacobian | rank(E^a)+rank(E^b)=2（同種） | **SOUND** |
| (2.4) 双有理変換 | V²=−2k(U²+1)((r+1)²U⁴−…) | V²−RHS=0 | **SOUND** |
| (2.9) 恒等式1 | rk(2X)²+(X²−rk)²=(X²+rk)² | =0 | **SOUND** |
| (2.9) 恒等式2 | (X²−rk)²−(r−1)²kX²=(X²−k)(X²−r²k) | =0 | **SOUND** |
| (2.9) 恒等式3 | (X²−rα²)+(r−1)αX=(X−α)(X+rα) | =0 (α²=k) | **SOUND** |
| L3.1 h(X) | H(X)=F(X+1) の10次 h(X)。5因子の積と一致・平方無・有理根無 | 差=0, squarefree, 有理根なし | **SOUND** |
| L3.1 µ像 d5,e5 | D5={(3,432),∞+}: (3−α)(3+3α)=54+6α, 3²+45=54≡6 | 一致 | **SOUND** |
| L3.1 µ像 d3 | D3={(√−45,0),…}: a(α)a(−3α)=−2700≡−3 | 一致 | **SOUND** |
| L3.1 µ像 e2,e4 | 退化でない第2成分: 900≡1, 8100≡1 | 一致 | **SOUND** |
| L3.1 µ像 d2,e3 | Weierstrass 点で素朴式が0。Schaefer[8]の修正評価が必要。群律で d2≡30,e3=1 と整合 | 整合（素朴式は退化） | **SOUND-MC** |
| L3.1 群律・相異 | d4/d2d3, d6/d5d2 等すべて平方; 8像すべて相異 | 全 True | **SOUND** |
| L3.2 i=1..4 消去 | e_i=1 vs F1 要件 e=6（6 は非平方） | 矛盾成立 | **SOUND** |
| L3.2 i=6,7 消去 | −3 は mod 5 非平方(2∉{0,1,4}); 5 は K で分岐(e=2, |α|5=5^−1/2) | 可検証部分すべて確認 | **SOUND-追跡** |
| L3.2 E5,2 rank | y²=6(54+6α)(−45x²+1)(αx+1) over K=Q(√−15) | 2-descent rank_bounds=(1,1), tors Z/2 | **SOUND** |
| L3.2 P1 | (1/6+α/30,24) が E5,2 上・無限位数 | RHS=576=24², order=∞ | **SOUND** |
| L3.2 2-torsion | (−1/α,0)=(α/15,0) | RHS=0 | **SOUND** |
| L3.2 x→X | x=−1/3→X=−3±6i; x=1/9→X=3,15; x=∞→±√−45 | 一致 | **SOUND** |
| L3.2 X=3,15 | X=3: Y²=186624=432²; X=15: Y²=23328000 非平方(=2⁸3⁶5³) | 一致 | **SOUND** |
| L3.2 F1 lift | X=±3: (±3,±12,±18,±12) | 一致 | **SOUND** |
| L3.2 Chabauty結論 | 有理x で K-点を持つのは {−1/3,1/9}(+∞) のみ（|p|≤625,q≤25 全探索） | リスト外なし | **SOUND-追跡** |
| 完全性(F1) | F1 上 affine 点を与える有理 X（|p|≤300,q≤30） | X∈{−3,3} のみ | **SOUND**(傍証) |
| 完全性(C1) | C1 上 affine 点（|p|≤600,q≤50） | (±3,432) のみ | **SOUND**(傍証) |

### 判定カテゴリ集計
- **SOUND**: 上表の大多数（全独立再計算一致）。
- **SOUND-MC** (modulo 標準規約): µ 像の退化成分 d2=30, e3=1 — Weierstrass 点で素朴 µ 式が消えるため
  Schaefer [8] の標準的修正評価に依存。群律整合・他成分の直接検証で強く裏付け。
- **SOUND-追跡** (計算は傍証・論法追跡で健全): i=6,7 の 5-adic 論法（鍵事実は全確認）、
  i=5,8 の 11-adic 冪級数 (3.5)（結論を全探索で傍証、rank 1<deg K=2 で手法適用可を確認）。
- **GAP**: **なし**。
- **CONJ**: なし（本論文は Conj 1.2 を証明。Conj 1.1 は範囲外・背景）。
- **UNCHECKED**: (3.5) の 11-adic 冪級数**係数そのもの**は Flynn-Wetherell [7] の形式群機構の再実装を要し逐一再導出せず。
  ただし①手法適用の前提(E5,2 rank 1 < [K:Q]=2)を Sage で厳密確認、②最終結論(x∈{∞,−1/3,1/9})を
  高さ限界つき全探索で独立に傍証。よって gap ではなく「内部 sketch の細部未再導出」に留まる。
- **PENDING-MAGMA**: **なし**。論文が [4,8,9,10] の descent で得た E5,2 rank 1 を含め、全 rank 主張を
  Sage の厳密 2-descent で独立確認済み（Magma 不要だった）。A9/Magma への SSH は規律通り一切行わず。

---

## 段3: Lean 骨格化 (~/lean/humanities-lean/AuditFlynn2001.lean)

- 方式: `starskel`。深い外部入力 2 本（BM 還元 [1] = `hBM`、Lemma 3.1–3.2 の楕円 Chabauty 結論 = `hChab`）を
  一枚の定理 `flynn2001_main` の**束縛仮説**とし、恒等式・変換・退化(X=3⟹a=0)は本文内で `ring`/`norm_num`/
  `linear_combination` で**実証明**。結論 = Theorem 3.3（∀a≠0,1, ¬Qderived_p311 a）。
- **コンパイル: `lake env lean AuditFlynn2001.lean` エラー 0**。
- **axiom 禁止・sorry 禁止 遵守**。
- 宣言数: **18**（def 2 + theorem 16）。
- 修理打数: 主ファイル3打（torsion2 の div 処理2回・C1_at_15 の rw 1回）＋ probe 段での係数同定
  （reduce_to_F1 の linear_combination 係数、E5,2 cofactor）数打。probe ファイルは規律遵守のため削除済み。

### #print axioms 逐語転記
```
'AuditFlynn2001.disc_qppp' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.disc_qpp_x' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.disc_qp_x2' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.reduce_to_F1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.covering_scalar' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.F1_covers_C1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.lem21_id1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.lem21_id2' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.lem21_id3' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.invol2_core' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.P1_on_E52' depends on axioms: [propext, Quot.sound]
'AuditFlynn2001.torsion2_on_E52' depends on axioms: [propext, Quot.sound]
'AuditFlynn2001.C1_at_3' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.F1_lift_pm3' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.C1_at_15_none' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditFlynn2001.flynn2001_main' depends on axioms: [propext, Classical.choice, Quot.sound]
```
（すべて Lean/Mathlib 標準3公理のみ。sorryAx なし・独自 axiom なし。）

---

## 段4: 判定

### 結論
**Flynn 2001 の Conjecture 1.2（Theorem 3.3, = BM Conjecture 2）の証明は SOUND。**
族の五次側は閉じており、BM Theorem 2 の条件の半分（Conj 2）は定理に昇格する。

### 根拠の要約
1. 前段の代数的還元 (1.1)→(1.2)→(1.3) はすべて厳密恒等式で成立（Sage・Lean 二重確認）。
2. 曲線論の鍵はすべて現代実装で独立再現:
   - E^a, E^b の rank 1（代数 rank = 解析 rank）、C1 Jacobian rank 2。
   - **E5,2 の K=Q(√−15) 上 rank 1** を Sage の 2-descent が rank_bounds=(1,1) で厳密確定
     — これは論文が [4,8,9,10] で主張した最も繊細な数論的事実。一致。
   - [6] の h(X) 判定（{∞+,∞+}∉2J）を10次多項式の因数分解で完全再現。
   - µ 像 (3.1) は無限位数生成元 D5 の像を含め直接確認、全8像の相異と群律整合を確認。
3. Lemma 3.2 の最終有理点決定は、局所論法の鍵事実（−3 mod 5 非平方、5 の分岐）と
   最終点計算（X=3→432、X=15 非平方、リフト）をすべて確認し、
   楕円 Chabauty の完全性結論を高さ限界つき全探索で傍証（リスト外の点なし）。
4. 主定理の論理骨格を Lean で sorry/axiom なしに閉じた。

### 留保（正直な限界）
- (3.5) の 11-adic 冪級数**係数**は [7] の形式群機構を逐一再実装せず（UNCHECKED-細部）。
  ただし前提(rank 1<deg 2)と結論(x の有限リスト)は独立に確認済みで、gap ではない。
- µ 像の退化成分 d2=30, e3=1 は Schaefer [8] の標準規約に依存（SOUND-MC）。
- 誤植1件（(1.2) の指数 3→1）は数学的内容に無影響。

### 最重要性への言及
本論文はコーパス中最も load-bearing。**SOUND の過剰付与も GAP の過剰検出も同罪**という基準の下、
証明追跡（Lean 骨格）と計算（Sage 11本）の両輪で検証した結果、
**健全性を支持する積極的証拠が揃い、健全性を損なう反証は一つも見つからなかった**。判定 = **SOUND**。

---

## Sage ログ一覧（/tmp/cc_flynn2001/）
- `s1_algebra.sage` — (1.1) 三判別式条件の導出と平方因子分離
- `s2_transf.sage` — (1.2)変換・(1.3)covering・(2.9)恒等式1,2、恒等式3の初期試行
- `s2b_transf.sage` — (1.2) 指数の精査（誤植同定）・恒等式3（k=s²）
- `s3_birational.sage` — (2.4) 双有理変換 V²−RHS=0
- `s4_ranks.sage` — E^a, E^b rank / C1 Jacobian rank
- `s5_hpoly.sage` — Lemma 3.1 の h(X) 因数分解
- `s6_mu.sage` — µ 像 (3.1) の直接検証・群律整合・相異性
- `s7_lemma32.sage` — i=1..4 消去・i=5 の点・x→X・最終点・5-adic 可検証部分
- `s8_rank_E52.sage` — E5,2 の K 上 rank（2-descent rank_bounds=(1,1)）
- `s9_chabauty_search.sage` — P1 無限位数・有理x点の全探索（{−1/3,1/9}）
- `s10_pointsearch.sage` — F1, C1 の高さ限界つき有理点探索（完全性傍証）
- 他: `flynn2001_layout.txt`, `flynn2001_raw.txt`（PDF 抽出全文）
