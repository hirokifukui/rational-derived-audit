# verify_audit — 全主張監査: MacLeod, "'Nice' Rational Functions"

## 書誌 (PDF 冒頭より確定)

- **著者**: Allan J. MacLeod (Statistics, O.R. and Mathematics Group, School of
  Science, University of the West of Scotland, High St., Paisley, Scotland PA1 2BE;
  allan.macleod@uws.ac.uk)
- **表題**: "'Nice' Rational Functions"
- **識別子**: arXiv:1312.1793v1 [math.NT], 6 Dec 2013
- **体裁**: 18 ページの解説的論文（expository）。**番号付き定理・補題・命題は一切存在しない。**
  数学的内容は (i) 導関数/判別式の恒等式、(ii) 具体的パラメトリック例（根・極・臨界点・
  変曲点の主張）、(iii) 第4節 R32 における Rusin 流楕円曲線構成、(iv) 明示的予想
  （"Holy Grail"）から成る。式番号 (1.1)–(4.12) と Table 3.1 が唯一の番号付き対象。
- **問題族**: rational-derived / nice polynomials（族 1 コーパス）。全編が本族に属し、
  OUT-OF-SCOPE 章は無い。

対象 PDF:
`/Users/hiroki/Library/CloudStorage/Dropbox/Scripts/Champagne/lean_formalization/qderived/bm_thm7_gap/bmcite_sweep_20260716/pdf/11_nicerational.pdf`

---

## 時間表 (各段の記録日時, JST)

| 段 | 内容 | 日時 |
|----|------|------|
| 抽出 | pdftotext 全文抽出 (797/880 行) | 2026-07-18 12:29:01 |
| Sage 1 | verify1_symbolic (§2/§3 導関数・判別式恒等式) | 2026-07-18 12:30:38 |
| Sage 2 | verify2_examples (§2/§3 R22 例) | 2026-07-18 12:31:18 |
| Sage 3 | verify3_more (Table 3.1・families・R31) | 2026-07-18 12:32:01 |
| Sage 4 | verify4_r32 (§4 R32・楕円曲線) | 2026-07-18 12:33:12 |
| Sage 5 | verify5_tail (4.11/4.12 変曲点・R23 sextic) | 2026-07-18 12:33:43 |
| Lean | 起票〜修理〜クリーンビルド (5 回コンパイル) | 2026-07-18 12:35:41 – 13:06:16 |
| Sage 6 | verify6_curve (楕円曲線 torsion/rank) | 2026-07-18 13:06:51 |

---

## 主張表（式番号順・逐語要約と判定）

判定凡例: **SOUND**=独立再計算で厳密一致 / **SOUND(Lean)**=加えて Lean `ring` 実証明
/ **CONJ**=著者が予想/経験則として提示（証明なし）/ **ERRATUM**=印刷上の誤植だが数学的内容は健全
/ **UNCHECKED**=判定不能。

### §1 序論・Cardano 準備
| # | 主張 | 判定 | 根拠 |
|---|------|------|------|
| Cardano | `z³+Qz+R=0`, `u=(−R/2 ± √D)^{1/3}`, `D=(R/2)²+(Q/3)³`; D>0で実根1, D<0で3 | SOUND | 標準恒等式・§以降で全面的に整合利用 |

### §2 (m+n=3)
| # | 主張（逐語要約） | 判定 | 根拠 |
|---|------|------|------|
| (2.1) | R21=(x−a)(x−b)/x: R'=(x²−ab)/x², R''=2ab/x³, 変曲点なし | SOUND(Lean) | verify1 [OK]; Lean `R21a_deriv_num` |
| ex(2.1) | a=1,b=4: 分子=(z−(n+1))(z−(n+4)), 極 z=n, 臨界点 z=n±2 | SOUND(Lean) | verify2; Lean `ex_2_1_factor` |
| (2.2) | R21=(x²+cx+d)/x: R'=(x²−d)/x², R''=2d/x³, d=□ 必要 | SOUND(Lean) | verify1 [OK]; Lean `R21b_deriv_num` |
| ex(2.2) | c=2,d=4: 複素根 z=n−1±√3 i, 臨界点 z=n±2 | SOUND | verify2 |
| (2.3)-(2.5) | R12=x/((x−a)(x−b)): R''分子=2(x³−3abx+ab(a+b)), D=a²b²(a−b)²/4; ex a=1,b=64: 極 n+1,n+64, 臨界 n±8, 変曲 n−20 | SOUND | verify1 [OK], verify2 |
| (2.6)-(2.8) | R12=x/(x²+cx+d): R'=(d−x²)/(·)², R''=2(x³−3dx−cd)/(·)³, D=d²(c²−4d)/4; ex c=9,d=64: 臨界 n±8, 変曲 n−12（実極なし: disc=−175<0） | SOUND | verify1 [OK], verify2 |
| (2.6) 経験則 | 「d=e²=k⁶ のみが解、c の公式は不明」 | CONJ | 著者が "Numerical tests … show" と明記; 未証明の経験則 |
| ex(2.8b) | c=286,d=7⁶ で **3 個の整数**変曲点 | SOUND(Lean) | verify2: x=−98,637,−539（全整数）; Lean `ex_2_8b_inflexion` |

### §3 (m+n=4)
| # | 主張 | 判定 | 根拠 |
|---|------|------|------|
| (3.2) | R22 臨界点判別式 = (p−r)(p−s)(q−r)(q−s) | SOUND※ | verify1: 実際は 4·(その式)。**正の係数4の脱落**だが符号のみ使用のため結論不変 |
| (3.3) | R22 変曲点3次の D = (p−r)²(p−s)²(q−r)²(q−s)²(r−s)²/(4(p+q−r−s)⁴) | SOUND | verify1: D−claim=0（厳密一致） |
| (3.4)-(3.6) | R22=(x−a)(x−b)/(x(x−c)): 条件 ab(c−a)(c−b)=□, a²b²(c−a)(c−b)=f³; ex(1,5,21): 零点 n+1,n+5, 極 n,n+21, 臨界 n−3,n+7/3, 変曲 n−7 | SOUND | verify1,2（(3.5) D 含む） |
| (3.7)-(3.8) | R22=x(x−a)/(x²+cx+d): 臨界 d(a²+ac+d)=e², 変曲3実; ex(3,2,5): 零点 n,n+3, 臨界 n−3,n+1, 変曲 n−1 | SOUND | verify2 |
| Table 3.1 | 6 組 (a,c,d) が3有理変曲点 | SOUND | verify3: 6 組すべて 3 有理変曲点＋2 有理臨界点を確認 |
| (3.9)-(3.10) | R22=(x²+cx+d)/(x(x−a)): 臨界同条件, 変曲 d²(a²+ac+d)=f³ で1実; ex(21,3,8): 極 n,n+21, 臨界 n−3,n+7/3, 変曲 n−7 | SOUND | verify2 |
| (3.11)-(3.12) | R22=(x²+ax+b)/(x²+cx+d): 臨界 (a−c)(ad−bc)+(b−d)²=□, 変曲3実(D<0); ex(−1,2,2,5): 臨界 n−3,n+1, 変曲 n−1 | SOUND | verify2 |
| 3families | 3有理変曲点の3系列（m,n,p 族）「無限に存在すると予想」 | 系列 SOUND / 無限性 CONJ | verify3: 3系列とも 3 有理変曲点＋2 有理臨界点。無限性主張は未証明 |
| (3.13)-(3.15) | R31=(x−a)(x−b)(x−c)/x: R''=2(x³−abc)/x³, 臨界D=abc(27abc−(a+b+c)³)/(2⁴3³); ex(10,15,24)→3臨界, ex(3,18,−32)→1臨界+1変曲 | SOUND(Lean) | verify3（D 厳密一致, 因数分解一致）; Lean `ex_3_14_factor` |
| (3.16)-(3.17) | R31=(x−a)(x²+cx+d)/x: 臨界2x³+(c−a)x²+ad=0, 変曲x³−ad=0; ex→零点 n+12, 3臨界 n+2,n+6,n−3/2 | SOUND | verify3 |

### §4 (m+n=5), R32 楕円曲線構成（本論文の中核）
| # | 主張 | 判定 | 根拠 |
|---|------|------|------|
| (4.1) | R32=(x³+ax²+bx+c)/((x−d)(x−e)): 変曲点3次 D（式(4.1)）→ d,e 実なら1実変曲 | SOUND | verify4: D−claim=0 |
| (4.2)-(4.5) | R32=(x−a)(x−b)(x−c)/(x(x−d)): 臨界4次(4.3), 変曲3次(4.4); ex→根 n+2,n+3,n+8, 極 n,n+18, **2整数臨界** n−2,n+6 | SOUND(Lean) | verify4（(4.3)比1,(4.4)比−2＝同根）; Lean `ex_4_5_factor` |
| (4.7) | 正規化 y=(x³+bx+c)/(x²−1): 臨界 x⁴−(b+3)x²−2cx−b=0 | SOUND(Lean) | verify4（比1）; Lean `R32_crit_quartic` |
| (4.8) | W² 有理条件 → X の4次 T²=… | SOUND | verify4（因子化連鎖で検証） |
| **(4.9)** | 楕円曲線 `V²=U(U+3(Y−Z)³)(U+(3Y+Z)(Y+3Z))` | **ERRATUM** | 印刷の指数 **³ は誤植**。自明2捻れ点 U=−3(Y−Z)² および無限位数点は指数 **²** でのみ整合。verify4: k=2 で 2捻れ V=0＋P1,P2,P3 全て曲線上; k=3 は全滅。訂正版を Lean `curveRHS`/`curve_*` で実証明 |
| 2-torsion | U=0, −3(Y−Z)², −(3Y+Z)(Y+3Z) で位数2 | SOUND(Lean) | verify4, verify6; Lean `curve_two_torsion_0/1/2` |
| torsion 全体 | 「これらが唯一の捻れ点（特殊例を除く）」 | SOUND | verify6: (41,13),(2,1),(5,3) で torsion=(ℤ/2)²・rank≥1・P1 無限位数。特殊例 Y+Z=0 (例(1,−1)) は (ℤ/2×ℤ/4)・rank0 で著者の但し書きと合致 |
| ∞点1,2,3 | ((Y−Z)²,±4(Y+Z)(Y−Z)²), (−3(Y+Z)²,±12YZ(Y+Z)), (3(Y+3Z)(3Y+Z),±12(Y+Z)(Y+3Z)(3Y+Z)) | SOUND(Lean) | verify4; Lean `curve_pt1/2/3` |
| param | (p,q) 媒介変数化 X,Y,Z,W と W²=Y²+3YZ+Z² | SOUND(Lean) | verify4（p=4,q=3 で4有理臨界点＋整合 e2+(b+3)=0）; Lean `param_conic` |
| (4.11) | p=4,q=3: R32=(x³+165x²+10566x+476280)/(x²+110x): 零点 −108, 極 0,−110, 4臨界 −126,−90,−70,66, 変曲 ≈−81.461 | SOUND | verify4,5 |
| (4.12) | Y=41,Z=13: R32=(x³+77x²+292018x−3891096)/(x²+154x): 根 ≈13.27, 極 0,−154, 4臨界 −714,−34,66,374, 変曲 2618/23 | SOUND | verify4,5 |
| Holy Grail | 「3有理零点+2有理極+4有理臨界+1有理変曲の R32 は存在しないと予想（証明法不明）」 | CONJ | 著者が明示的に "We conjecture … but have no idea how to prove it" |
| R23 | y=(x²−1)/(x³+bx+c): 変曲 sextic x⁶−3(b+2)x⁴−7cx³−3bx²+3cx+c²−b²=0; 「4有理臨界+1有理変曲の R23 は発見できず」 | 恒等式 SOUND / 存在性 UNCHECKED | verify5（sextic 比2＝同根）。存在否定は narrative（未主張） |

**PENDING-MAGMA**: 無し（Magma 必須の段は存在しない。全主張が Sage/Lean で完結）。

---

## 総合判定

- **SOUND**: 全ての検証可能な代数的恒等式・判別式・具体例（根・極・臨界点・変曲点）を
  Sage で独立再計算し**厳密一致**。うち中核 14 命題を Lean `ring` で公理・sorry なしに実証明。
- **ERRATUM（1件）**: 楕円曲線 (4.9) の印刷指数 `3(Y−Z)³` は `3(Y−Z)²` の誤植。
  著者自身の記す 2 捻れ点・無限位数点と指数 2 でのみ整合し、訂正版で構成は完全に健全。
  数学的 GAP ではなく組版上の誤り。
- **CONJ（4件）**: (2.6) の「d=k⁶ のみ」経験則、3系列の無限性、Holy Grail 非存在予想、
  は著者が予想/経験則として提示し証明なし（監査でも未反証）。
- **注意 1件**: 判別式 (3.2) は正係数 4 が脱落。符号判定のみに使用のため結論に影響なし。
- **SOUND 過剰付与の回避**: 予想・経験則は SOUND とせず CONJ に留めた。存在否定の narrative は
  主張化せず。

---

## Lean 化サマリ (`~/lean/humanities-lean/Audit_nicerational.lean`)

- **宣言数**: 定理 14（`ring` 実証明）+ 定義 6 = **計 20 宣言**。
- **`axiom` 0 / `sorry` 0 / `sorryAx` 0**。最終ビルド: `lake env lean` → **error 0, warning 0**。
- **#print axioms（verbatim 転記）**:
```
'AuditNiceRational.R21a_deriv_num' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditNiceRational.R21b_deriv_num' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditNiceRational.R32_crit_quartic' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditNiceRational.curve_two_torsion_0' depends on axioms: [propext, Quot.sound]
'AuditNiceRational.curve_two_torsion_1' depends on axioms: [propext, Quot.sound]
'AuditNiceRational.curve_two_torsion_2' depends on axioms: [propext, Quot.sound]
'AuditNiceRational.curve_pt1' depends on axioms: [propext, Quot.sound]
'AuditNiceRational.curve_pt2' depends on axioms: [propext, Quot.sound]
'AuditNiceRational.curve_pt3' depends on axioms: [propext, Quot.sound]
'AuditNiceRational.param_conic' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditNiceRational.ex_4_5_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditNiceRational.ex_3_14_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditNiceRational.ex_2_1_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditNiceRational.ex_2_8b_inflexion' depends on axioms: [propext, Classical.choice, Quot.sound]
```
  → いずれも Lean 標準公理のみ（追加 axiom なし）。
- **修理打数**: コンパイル 5 回。実質修理 3 件 —
  (1) `derivative_pow` 由来の `C ↑2/↑3` 数値化に `map_ofNat` を追加（不発）、
  (2) `Nat.cast_ofNat` を併せて追加し `ring` 成立（コア修理）、
  (3) クリーンアップで `C_1` を除去して `ex_2_1_factor` が破損 → 当該補題のみ `C_1` を復帰。
  lake の他ジョブ競合は発生せず（再試行 0 回）。

---

## Sage ログ一覧（`/tmp/cc_nicerational/`）

| ファイル | 内容 | 結果 |
|----------|------|------|
| `log_verify1.txt` | §2/§3 導関数・判別式恒等式 | 全 [OK]、(3.3) 厳密一致、(3.2) は係数4差 |
| `log_verify2.txt` | §2/§3 R22 具体例（根・極・臨界・変曲） | 全一致（ex2.8b で3整数変曲確認） |
| `log_verify3.txt` | Table 3.1・3系列・R31（因数分解・臨界D） | 全一致 |
| `log_verify4.txt` | §4 R32・楕円曲線（2捻れ・∞点・媒介変数） | 指数 k=2 で全整合、k=3 全滅 |
| `log_verify5.txt` | (4.11)/(4.12) 変曲点・R23 sextic | 全一致（変曲 ≈−81.461, 2618/23） |
| `log_verify6.txt` | 楕円曲線 torsion/rank（4 標本） | 汎用 (ℤ/2)²・rank≥1、特殊例 Y+Z=0 で例外 |
| `log_verify1..5` 対応 .sage | 再現用スクリプト | 同梱 |

Sage 実行系: `/var/tmp/sage-10.8-current/local/bin/sage`（SageMath 10.8, 2025-12-18）。

---

## 規律遵守の言明

- 単一スレッドで逐次実行。Agent/Task/subagent・claude 入れ子起動は**不使用**。
- 書き込みは `/tmp/cc_nicerational/` と `~/lean/humanities-lean/Audit_nicerational.lean` のみ。
- 他の走行中プロセスへの kill/再起動/設定変更は**なし**。A9 への SSH なし。Magma **未実行**。
- 未達成事項: なし（全段完了）。SOUND は計算・実証明の裏付けあるものにのみ付与。
