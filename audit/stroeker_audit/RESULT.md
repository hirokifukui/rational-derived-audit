# verify_audit — R.J. Stroeker, "On Q-derived Polynomials"

全主張監査（族1コーパス, 標準プロトコル）。単一スレッド・オーケストレーション無し。
書き込みは `/tmp/cc_stroeker/` と `~/lean/humanities-lean/Audit_stroeker.lean` のみ。

## 書誌（PDF 冒頭より自分で確定）

- **著者**: R.J. Stroeker (Econometric Institute, Erasmus University Rotterdam, The Netherlands)
- **題**: *On Q-derived Polynomials*
- **出所**: Econometric Institute **Report EI 2002-30**（機関レポート。査読誌掲載ではない）
- **MSC 2000**: 11G30 / key words: Q-derived polynomial, elliptic curve
- **参照ファイル名**: `03_stroeker2006.pdf`
  — ※ ファイル名は "2006" だが、本文の報告番号は **EI 2002-30**（2002年）。本文内に
  2006 を示す記載は無い。以後、内容は EI 2002-30 として扱う。
- **参考文献**: [1] Buchholz–MacDougall, *When Newton met Diophantus*, J. Number Th. 81(2)(2000)
  210–233; [2] Connell, Apecs-6.1; [3] Cremona, mwrank; [4] Flynn, *On Q-Derived Polynomials*,
  Proc. Edinburgh Math. Soc. 44 (2001) 103–110; [5] Stoll, ratpoints v1.5.

## 論文の主張構造（逐語列挙 + 3–5行要約）

- **Conjecture 1.1**: 「型 p₁,₁,₁,₁ の Q-derived 多項式は存在しない。」
  本論文は反証も証明も与えず、構成的探索を試みる（未発見＝非存在の弱い証拠のみ）。**開予想**。
- **式(2)–(4)**: f=(x−1)(x−a)(x−b)(x−c), f′(0)=0 の下で
  (2) abc+ab+bc+ca=0; (3) 9(a+b+c+1)²−32(ab+bc+ca+a+b+c)=有理平方;
  (4) 同 −24(…)=有理平方（f′,f″ の有理根条件）。
- **Theorem 3.1**: 「E₁(t)/ℚ は t∉{0,1,−1,−3,−1/3} で楕円曲線。これらの t で捩れ群は
  位数2の部分群を持ち、rank ≥ 1。」— Weierstrass式(9)＋判別式、捩れ点(−18,0)、
  無限位数点(18,0)/P₁/P₂による下界。
- **Theorem 3.2**: 「E₂(t)/ℚ は t≠0 で楕円曲線。t≠0 で捩れ群は位数2の部分群を持ち、rank ≥ 1。」
  — Weierstrass式(10)＋判別式、捩れ点(−18,0)、無限位数点(18,0)。
- **P=(18,0) の無限位数**: 両曲線上。−P=(18,72(7T+3))≠P（位数2でない）、位数3,4,…,12 でもない
  （Maple/Apecs による場合分け）。ゆえ無限位数 → rank ≥ 1。
- **三個の位数2点のパラメタ化** (p.4): Y=(7T+3)X+18(7T+3) 代入で
  (X+18)(X²+(81T²+42T−23)X+306T²+756T+414)=0。第2因子の判別式
  (3T+1)(27T−23)(9T+7)²=平方 ⟺ (9t−7)²+32=平方、param (1+t)/(1−t)=u−2/u。
- **Table 1**: Q∩[−1,1] の高さ≤20 の 125 個の t について E₁,E₂ の捩れ群・rank の分布
  (Apecs 6 + mwrank)。E₁: Z₂=120, Z₂×Z₂=5; rank 1/2/3/4 = 3/80/38/4。
  E₂: Z₂=125; rank 1/2/3/4 = 39/63/18/5。t=−2/11,−5/8,4/5 の3曲線は rank 未確定(1,2,3)。
- **Example 4.1**: P=P₀+P₁+P₂, U=1/(t+2); F₁(t)=3(t⁴+4t³+4t²+3)=(3t(t+2)²/2(t+1))²W²。
  「曲線 Z²=F₁ は rank 2、しかし全有理点は二重根1をもつ Q-derived 多項式に対応」。
- **Example 4.2**: P=P₀+3P₁−P₂, U=(5t+4)/(2t²+2t−1); F₂(t)=3(67t⁸+…+12)=(…)²W²。
  ratpoints-1.5 で t=1,−1,−3,−4/5 のみ発見（全て inadmissible、最後は U=0）。
  t=−2 で K=ℚ(√3) 上の K-derived 多項式（根 [3/2,−1/2,3,1]）。
- **Example 5.1**: U=t で W²=(4/3)(t²+1)²、根(7)で ℚ(√3) 上 K-derived。
- **Example 5.2 + Table 2**: U=(2t²+2t−1)/(5t+4)。D=3:(1/7,2/3); D=3·31·37:(−7/17,1/4,1/2,4);
  D=37·103:(−2/7,3); D=9931:(−3/7,10) が各 K=ℚ(√D) 上の K-derived 多項式を与える。

## 主張表（判定）

| # | 主張 | 判定 | 根拠 |
|---|------|------|------|
| C1.1 | Conjecture 1.1（p₁,₁,₁,₁ 非存在） | **CONJ** | 開予想。論文は証明せず |
| Intro | f=4x³−4x²−15x が p₁,₁,₁（有理根の連鎖） | **SOUND** | s1: 因数分解・有理根一致 |
| (2) | f′(0)=0 ⟺ abc+ab+bc+ca=0 | **SOUND** | s1,s2: 記号展開一致 |
| (3) | disc(f′ の二次余因子)=9(…)²−32(…) | **SOUND** | s2: 厳密一致（Groebner簡約） |
| (4) | disc(f″)=4·[9(…)²−24(…)] | **SOUND** | s2: 厳密一致 |
| (9) | E₁ Weierstrass 式 + 判別式 2¹⁸3⁴(T−1)²(T+1)²(9T+7)²(3T+1)(27T−23) | **SOUND** | s3: 判別式厳密一致 |
| (10) | E₂ Weierstrass 式 | **SOUND** | s3: 曲線・捩れ点一致 |
| (10-Δ) | E₂ 判別式 2¹⁴3⁶(3T²−1)²(3T−1)(27T−1)·**(8T²+42T+25)** | **GAP（誤植）** | s3,s4: 正しくは **81T²+42T+25**。印字値では不一致、`81`で厳密一致 |
| Thm 3.1 | E₁ 楕円(除外集合)・捩れ⊇Z₂・rank≥1 | **SOUND** | s5(除外集合={0,1,−1,−3,−1/3}厳密), s3(捩れ点), s16(rank≥1) |
| Thm 3.2 | E₂ 楕円(t≠0)・捩れ⊇Z₂・rank≥1 | **SOUND** | s5(除外=0のみ), s3, s15(捩れ=Z₂), s16(rank≥1) |
| Pts | (−18,0),(18,0),P₁,P₂ 各曲線上・−P=(18,72(7T+3)) | **SOUND** | s3,s6,s10: 全て曲線上（厳密） |
| 2-tor | 位数2三点パラメタ化の因数分解 | **SOUND** | s6: 因数分解一致(符号−1) |
| param | (3T+1)(27T−23)(9T+7)²=平方 ⟺ (9t−7)²+32=平方; (1+t)/(1−t)=u−2/u | **SOUND** | s7,s8: 比が完全平方・conic param が平方 |
| ord | P=(18,0) 無限位数（位数2,3,…,12 でない） | **SOUND(結論)** | s9: x[2P]=x[P] で T=−2,−5/8; s16: 127曲線で無限位数。**印字 "x[2P]=−x[P]" は符号誤植**（−x[P]では解なし；正は x[P]） |
| Table 1 | 125 曲線の捩れ/rank 分布（正確な数） | **UNCHECKED** | 「125個のt」の集合が本文から一意復元不可（自然な解釈で 127 or 253）。構造は s15 で確認、rank≥1 は s16 で確認、未確定3曲線は s17 で解決（下記） |
| Ex4.1 | F₁ 恒等式 | **SOUND** | s8 |
| Ex4.1 | 「Z²=F₁ は rank 2」 | **GAP（誤り）** | s20,s21,s22: 実 rank=**1**（rank_bounds=(1,1), 解析rank1, Ша解析値1.0, 生成元1個; 2-descent で証明済） |
| Ex4.2 | F₂ 恒等式 | **SOUND** | s10 |
| Ex4.2 | ratpoints で t=1,−1,−3,−4/5 のみ | **UNCHECKED / 部分** | s19,s22: t=1,−3,−4/5 は真の有理点(F₂平方)、**t=−1 は非平方(F₂=300)＝W-対応の極（曲線点でない）**。網羅性(高さ100000)は ratpoints 要 |
| Ex4.2 | t=−2 の poly [3/2,−1/2,3,1] が ℚ(√3) 上 K-derived | **SOUND** | s11: f 有理根, f′ 有理根, disc(f″)=300=3·10² → ℚ(√3) |
| Ex5.1 | U=t で W²=(4/3)(t²+1)²・根(7) が ℚ(√3) K-derived | **SOUND** | s10,s11 |
| Ex5.2/Tab2 | 各 (D,t) が ℚ(√D) 上 K-derived | **SOUND** | s12,s13: 全10 (D,t) で disc(f″) の平方自由部＝主張D (3,3441,3811,9931) 一致 |

**未確定3曲線の追検証**（s17, Thm/Table 1 の誠実性確認）:
paper は E₁(t) の t=−2/11,−5/8,4/5 で rank を「1,2,3 のいずれか」としか言えないと明記。
現代の Sage 2-descent で: **t=−5/8 → rank 3**(bounds (3,3)), **t=4/5 → rank 2**(bounds (2,2)),
**t=−2/11 → 解析 rank 2**(代数 bounds (2,4))。いずれも paper の区間 {1,2,3} と矛盾せず、
paper の不確定性表明は誠実（過大主張なし）。

## SOUND 判定の要点（過剰付与回避）

- Thm 3.1/3.2 を SOUND とするのは、(i) 楕円性=判別式の零点集合が主張の除外集合と**厳密一致**
  (s5)、(ii) 捩れ⊇Z₂ が捩れ点(−18,0)の曲線上性(s3)＋実捩れ計算(s15: E₂全125相当がZ₂)、
  (iii) rank≥1 が **P=(18,0) の無限位数**を検証集合127曲線すべてで確認(s16)、による。
- E₂ 判別式は**式そのものは誤植**（`8`→`81`）だが、非特異性の結論（t≠0で判別式≠0）は
  誤植版・正版いずれでも成立（両二次因子とも有理根を持たない）。よって Thm 3.2 は SOUND、
  式(10)の判別式は GAP（誤植）と分離判定。
- Ex4.1 の「rank 2」は 2-descent で rank=1 が**証明**されるため GAP（誤り）。
  ただし主張の本旨「全有理点が二重根1に対応」は rank=1 でも無限点があり成立、
  主定理・予想への影響なし。

## 時間表（各段の date）

| 段 | 内容 | 時刻 (JST, 2026-07-18) |
|----|------|------|
| 1  | pdftotext 全文抽出 | 00:23:38 |
| 2a | s1 intro/eq2 | 00:24:33 |
| 2b | s2 eq3/eq4 | ~00:25 |
| 2c | s3 E1/E2 判別式・点（E₂誤植発見） | ~00:26 |
| 2d | s4 E₂誤植 8→81 確認 | ~00:27 |
| 2e | s5 特異性(t)解析 | ~00:28 |
| 2f | s6 P₂/−P/位数2因数分解 | ~00:29 |
| 2g | s7,s8 param・位数3・Ex4.1 | ~00:30 |
| 2h | s9 位数3条件修正(x[2P]=x[P]) | ~00:31 |
| 2i | s10,s11 quartic点/例/K-derived | ~00:31 |
| 2j | s12,s13 Table2 正U・D探索 | ~00:32 |
| 2k | s14 125集合カウント | ~00:32 |
| 2l | s15 捩れ分布 | 00:32:46–48 |
| 2m | s16 rank≥1 (18,0)無限位数 | 00:33:28–30 |
| 2n | s17 未確定3曲線 rank_bounds | 00:33:50–54 |
| 2o | s18 全rank分布(background, 30分後kill) | 00:34:19 開始 / 01:02 kill |
| 3  | Lean 執筆・ビルド(4回) | 00:47–00:58 |
| 2p | s19–s22 Ex4.1 rank=1確定・Ex4.2訂正 | 00:59–01:02 |
| 2q | s23 解析rank分布(cross-check) | 01:02– |

## Lean 化（`~/lean/humanities-lean/Audit_stroeker.lean`）

- **宣言数**: theorem 26 / def 6。`axiom` 0 個・`sorry` 0 個。
- **ビルド**: `lake env lean Audit_stroeker.lean` → **error 0 / warning 0**（Lean 4.31.0-rc1, Mathlib）。
- **修理打数**: 3 ラウンド
  1. `wDisc` の `let`連鎖が末尾式を吸収（parse error）→ 単一式にインライン化。
  2. `ex42_F2` の `field_simp` が (2t²+2t−1)⁴ を展開し非零判定失敗 → `set D` で原子化。
  3. wrapper の `True` プレースホルダ → 抽象 rank 命題を束縛仮説として結論に織込み。
- **恒等式段は ring 実証明**: 判別式(9)(10)、全点の曲線上性、位数2因数分解、(9t−7)²+32 param、
  例4.1/4.2/5.1 の F 恒等式、K-derived の disc(f″)=3·10² 等。
- **外部入力は束縛仮説**: `stroeker_thm31_32` で rank≥1（(18,0)無限位数, Sageで検証）を
  抽象命題 `rank1_E1/E2` として仮説化し結論へスレッド。
- **`#print axioms`（verbatim 転記）**:

```
'AuditStroeker.stroeker_thm31_32' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.disc_E1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.disc_E2_correct' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.eq3_disc' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.eq4_disc' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.P2_on_E1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.order2_disc_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.param_9t7' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.ex41_F1' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.ex42_F2' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.ex51' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditStroeker.f42_fpp_disc' depends on axioms: [propext, Classical.choice, Quot.sound]
```

（＝標準 3 公理のみ。`axiom`/`sorry` 不使用を確認。）

## Sage ログ一覧（`/tmp/cc_stroeker/`）

| script | 目的 | 結論 |
|--------|------|------|
| s1_identities.sage | intro例・式(2)・disc(f″) | 全一致 |
| s2_eq34.sage | 式(3)(4) 厳密検算 | disc(q)=eq3, disc(f″)=4·eq4 |
| s3_curves.sage | E₁/E₂ 判別式・点 | E₁一致; **E₂判別式 False**; 点全一致 |
| s4_e2disc.sage | E₂判別式 8 vs 81 | `81T²+42T+25` で厳密一致（誤植確定） |
| s5_tsub.sage | 特異性 t-解析 | E₁除外={0,1,−1,−3,−1/3}, E₂除外={0} |
| s6_points.sage | P₂/−P/位数2因数分解 | 全一致 |
| s7_param.sage | (9t−7)²+32 param | 比＝((t+1)/3t)² 平方 |
| s8_ord3_ex.sage | conic param・位数3・Ex4.1 | param平方; **x[2P]=−18は解なし**; F₁一致 |
| s9_ord3fix.sage | 位数3 正条件 | x[2P]=x[P]=18 → T=−2,−5/8（paper値一致） |
| s10_ex.sage | quartic点・Ex4.2/5.1 | P₁,P₂ on (5); F₂,Ex5.1 一致 |
| s11_kderived.sage | K-derived・Table2初回 | Ex4.2/5.1 OK; Table2 でU式取違い検出 |
| s12_table2fix.sage | Table2 正U | U↔1/U 対称でD不変を確認 |
| s13_search.sage | D=3811 の t 探索 | t∈{−2/7,3} が 3811（表の "−2/7,3"） |
| s14_count.sage | 125集合カウント | 一意復元不可（127/253） |
| s15_torsion.sage | 捩れ分布 | E₁: Z₂ 123 / Z₂×Z₂ 4 (0,1); E₂: 全 Z₂ |
| s16_rank1.sage | rank≥1 検証 | (18,0) が 127曲線すべてで無限位数 |
| s17_rankbounds.sage | 未確定3曲線 | −5/8→3, 4/5→2, −2/11→2（区間{1,2,3}内） |
| s18_fullrank.sage | 全rank分布(2-descent) | 30分未完 → self-kill（125集合曖昧のため必須でない） |
| s19_ex_ranks.sage | Ex4.1 rank / Ex4.2点 | Jacobian rank 1; t=−1 非平方 |
| s20_fix.sage | Ex4.1 I,J Jacobian | rank=1 |
| s21_ex41rank.sage | Ex4.1 rank 精査 | rank_bounds=(1,1), 解析rank1, 生成元1個 |
| s22_final.sage | Ex4.2訂正・Ex4.1確定 | t=1,−3,−4/5点; **rank=1 確定(Ша=1.0)** |
| s23_anrank.sage | 解析rank分布 cross-check | 未完（E₁の導手大で低速）→ self-kill。分布は UNCHECKED |

## 総合判定

- **主定理 Theorem 3.1 / 3.2: SOUND**（楕円性・捩れ⊇Z₂・rank≥1 を独立再計算で確認）。
- **式(2)–(4),(9)、全点、位数2パラメタ化、(9t−7)²+32、Table 2、例4.2(t=−2)/5.1 の恒等式: SOUND**。
- **誤植 2 件**:
  1. E₂ 判別式の末尾二次因子 `8T²+42T+25` → 正 `81T²+42T+25`（GAP・誤植、結論は不変）。
  2. 位数3 論の条件 `x[2P]=−x[P]` → 正 `x[2P]=x[P]`（GAP・誤植、T=−2,−5/8 と結論は正しい）。
- **誤り 1 件**: Example 4.1「Z²=F₁ は rank 2」→ 実 rank=**1**（2-descent 証明済）。主定理へ影響なし。
- **UNCHECKED**: Table 1 の正確な分布（125集合が本文から一意でない＋降下の重さ）、
  Example 4.2 の ratpoints 網羅性（t=−1 は曲線点でなく極）。
- **CONJ**: Conjecture 1.1（本論文は未解決のまま構成的探索に留まる）。
- **過大 SOUND 付与なし**: 検証不能・曖昧・誤りの各項目は SOUND を与えず分離明記した。
