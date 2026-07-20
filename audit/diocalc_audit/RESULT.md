# verify_audit — 全主張監査 RESULT

**族 1 コーパス / rational-derived (nice) polynomials / 標準プロトコル**

## 書誌（PDF 冒頭から確定）

- **著者**: Ajai Choudhry (13/4 A Clay Square, Lucknow 226001, India)
- **表題**: *A diophantine problem from calculus*
- **出典**: Journal of Number Theory **153** (2015) 354–363
- **DOI**: 10.1016/j.jnt.2015.01.010 ; Communicated by David Goss
- **受理**: Received 10 May 2014; revised 12 Jan 2015; accepted 22 Jan 2015
- **MSC**: 11C08, 11D25
- **本文**: 10 ページ、番号付き数式 (1)–(52)。定理・補題ラベルは無し（構成的論文）。
  全体が本問題族（nice polynomials with distinct roots = f と f′ の全根が整数）に関する
  もので **OUT-OF-SCOPE の章は無し**。§5 は open problems（主張ではない）。

対象 PDF:
`/Users/hiroki/Library/CloudStorage/Dropbox/Scripts/Champagne/lean_formalization/qderived/bm_thm7_gap/bmcite_sweep_20260716/pdf/02_diophantine_calculus_2015.pdf`
(10 pages, 287107 bytes, PDF 1.7)

---

## 総合判定

- 論文の 3 つの主構成（quartic 族 / quintic 族 / sextic 族）とその全数値例、
  および全代数恒等式・両楕円曲線の rank と Mordell–Weil 基底は **完全に再計算で確認**。
- **1 箇所の誤植 GAP**: 式 (24) の `q` の値が誤り（下記 §GAP）。ただし下流の結果には影響せず、
  自明な訂正で全体が整合する。
- **Magma 必須の段は無し**（rank/MW 基底はすべて Sage が独立に確認 → PENDING-MAGMA 該当ゼロ）。

**主定理群 = SOUND**（quartic/quintic/sextic 族の存在と無限性、全数値例）。
**式 (24) の q 公式 = GAP（誤植、逐語引用は §GAP）**。

---

## 主張表

| ID | 箇所 (式) | 主張（要約） | 検証法 | 判定 |
|----|-----------|--------------|--------|------|
| Q0 | (1),(2) | `f=x(x-a)(x-b)(x-c)` の導関数 `f'=4x³-3(Σa)x²+2(Σab)x-abc` | Sage `ring` / Lean `deriv_quartic` | **SOUND** |
| Q1 | (7) | `abc=4pqr` の完全解 `a=pu,b=qv,c=4r/(uv)` | Sage 恒等式 | **SOUND** |
| Q2 | (8) | (4) を r について解く | Sage `solve` 一致 | **SOUND** |
| Q3 | (9) | (5) 代入で p,q の二次式に帰着 | Sage: 差が `-1/(uv-3)·(9)` | **SOUND** |
| Q4 | (10),(11) | v=4/3 分枝の quartic 族（φ₁,φ₂,φ₃, shift, f′分解） | Sage 全恒等式 True / Lean `quartic_family` | **SOUND** |
| Q5 | 178–181 | 数値例 u=−1: `x⁴-57350x²+5643000x-120743171=(x-31)(x-83)(x-167)(x+281)`, `f'=4(x-55)(x-135)(x+190)` | Sage + Lean `quartic_numeric*` | **SOUND** |
| Q6 | (12) | (9) の判別式（v の四次式） | Sage 恒等式一致 | **SOUND** |
| Q7 | (13),(14) | 重根条件 / 対称条件 `(a+b-c)(a-b-c)(a-b+c)=0` | Sage 因数分解 / Lean `quartic_symmetry_obstruction` | **SOUND** |
| Q8 | (15) | 第 2 quartic 族（判別式を完全平方に）— 判別式が QQ(u) で完全平方、(4)(5)(6) を満たす | Sage `is_square`=True, 系満足 | **SOUND** |
| Q9 | 231–234 | 数値例 u=−1: `x⁴-14886134x²-1131126696x+12096252681037=(x-887)(x+973)(x-3787)(x+3701)`, `f'=4(x-2747)(x+2709)(x+38)` | Sage + Lean `quartic_numeric2*` | **SOUND** |
| Q10 | 189–194 | Fermat の古典法で無限個の quartic 族 | 機構妥当（四次式・v⁴係数が完全平方 → 無限有理点） | **SOUND** |
| P0 | (16)–(20) | quintic 係数比較系 (17)–(20) | Sage 係数一致 / Lean `deriv_quintic` | **SOUND** |
| P1 | (21)–(23) | 補助条件 c=2r,d=2s → (22) 4ab=5pq, (23) 8a+8b=5p+5q | Sage 恒等式 | **SOUND** |
| **P2** | **(24)** | **`b=-a+3(r+s)/4` (正), `q=-p+5(r+s)/6`** | Sage: 正解は `q=-p+6(r+s)/5`; 印字値では (22) が破綻 | **GAP（誤植）** |
| P3 | (25)–(27) | (25) 導出, (26) 解, (18)→(27) 帰着 | Sage: 正しい q で `(18)/(27)=-1/(12(u-2)²)` | **SOUND**（訂正 q で） |
| P4 | (28) | 判別式 `16(u-2)²(112u⁴-…+175)` → 楕円曲線 quartic model | Sage 判別式一致 | **SOUND** |
| P5 | (29),(30) | (28) ↔ (31) 双有理変換 | Sage: 商環で分子 ≡ 0 | **SOUND** |
| P6 | (31) | `Y²=X³-X²-123496X+8087920` は **rank 2**, MW 基底 `(-92,4320),(-30,3430)` | Sage: rank=解析rank=2, 両点が基底 (regulator index²=1), torsion=4 | **SOUND** |
| P7 | (33),(34) | 数値 quintic 例 2 件（f′ 関係） | Sage + Lean `quintic_numeric*` | **SOUND** |
| P8 | 313–316 | rank≥1 より無限個の nice quintic（distinct roots） | Sage 確認済 rank 2 → 妥当 | **SOUND** |
| S0 | (35)–(37) | sextic 対称形の係数比較 (36),(37) | Sage 係数一致 / Lean `deriv_sextic` | **SOUND** |
| S1 | (38)–(45) | resultant (38), 分岐 (39)(40), 解 (41), g=1,h=-1 で (42)(43), 解 (44), (42)→(45) | Sage 全恒等式（比が定数） | **SOUND** |
| S2 | (46),(47) | (45) ↔ (48) 双有理変換 | Sage: 商環で分子 ≡ 0 | **SOUND** |
| S3 | (48) | `Y²=X³-5988X+121088` は **rank 1**, MW 基底 `P=(14,200)` | Sage: rank=解析rank=1, P が基底 (index²=1), torsion=4 | **SOUND** |
| S4 | 427–428 | P → 退化 `(x²-100)²(x²-4)`（重根） | Sage: P→a²=b²=100/9,c²=4/9 → ×3 で一致 | **SOUND** |
| S5 | (49),(50) | 2P → nice sextic `(x-3130)(x+3130)…(x+10322)`, `f'=6x…` | Sage: 2P→根 3130,3590,10322; f′一致 / Lean `sextic_numeric_2P_deriv` | **SOUND** |
| S6 | (51),(52) | 3P → nice sextic `(x²-1097909990²)(x²-5123446810²)(x²-1964335438²)`, `f'=6x…` | Sage: 3P→一致; f′一致 / Lean `sextic_numeric_3P_deriv` | **SOUND** |
| O1 | §5 | 次数>6 の nice poly / f″ も整数根の quartic は未知（open） | 主張ではない | **CONJ/OPEN** |

**判定分布**（表 28 行）: SOUND ×26, GAP ×1 (誤植 = P2), CONJ/OPEN ×1 (O1),
PENDING-MAGMA ×0, UNCHECKED ×0。

---

## GAP 逐語引用（式 (24)）

PDF 本文（pdftotext, line 269）:

> `b = −a + 3(r + s)/4,     q = −p + 5(r + s)/6.`                   (24)

**誤り**: (17)（c=2r,d=2s 代入で `4a+4b+3r+3s=5p+5q`）と (23)（`8a+8b=5p+5q`）の
線形連立の一意解は
- `b = -a + 3(r+s)/4`（正しい）
- **`q = -p + 6(r+s)/5`**（印字値 `5(r+s)/6` は誤り）

印字値 `q=-p+5(r+s)/6` を用いると基礎関係式 (22) `4ab=5pq` が破綻する
（Sage: `4ab-5pq = (11/18)(4p²u²-5p²)/(u-2) ≠ 0`）。
訂正値 `q=-p+6(r+s)/5` では `4ab-5pq=0`, `abcd-5pqrs=0`, かつ (18) が (27) に
定数倍 `-1/(12(u-2)²)` で正しく帰着する。よって **単なる誤植であり、楕円曲線 (28)/(31)
以降の結論および全数値例には影響しない**。Lean で両方向を機械証明:
`quintic_eq24_correct`（正しい線形解）、`quintic_eq22_holds`（訂正 q で (22) 成立）、
`quintic_eq24_typo_fails`（印字 q で (22) 破綻、具体点で反例）。

---

## 時間表（各段の date）

| 段 | 内容 | 時刻 (JST 2026-07-18) |
|----|------|----------------------|
| S1 | pdftotext 全文抽出（10p, 545/479 行） | 12:29:14 |
| S2 | Sage 10.8 起動確認 | 12:29:36 |
| S2a | quartic 恒等式 (2)(7)(8)(9) 検算 | ~12:30 |
| S2b | quartic 族 (10)(11)+shift+f′+数値 u=−1 | ~12:31 |
| S2c | 判別式 (12), 第2族 (15), 完全平方確認 | ~12:31 |
| S2d | quintic 係数系 (17)-(20), 帰着 (24)-(28), **(24) 誤植発見** | ~12:32 |
| S2e | 曲線 (31) rank2/MW 基底, 双有理 (29), 数値 (33)(34) | ~12:33 |
| S2f | sextic (36)-(45), 曲線 (48) rank1/MW, 双有理, 例 P/2P/3P (49)(51) | ~12:33 |
| S2g | 対称条件 (14), 数値例の distinct/nonsymmetric | ~12:34 |
| S3 | Lean 骨格 `Audit_diocalc.lean` 作成 | 12:35:37 |
| S3a | 初回 compile（8 lemma 修理要） | ~12:37 |
| S3b | 修理（導関数数値化 ×4, 対称 /4, eq22 再定式化, 族 congrArg ×2）+ 個別検証 | 12:37–13:00 |
| S3c | 全 compile **EXIT 0**, `#print axioms` 取得 | ~13:08 |

---

## Lean 宣言数と修理打数

- **ファイル**: `~/lean/humanities-lean/Audit_diocalc.lean`（280 行, `import Mathlib`）
- **lemma 総数**: 19（うち 16 に `#print axioms` を付与、3 は導関数バックボーン）
- **`lake env lean Audit_diocalc.lean` → エラー 0 / 警告 1**（`map_add` unused simp arg、無害）
- **axiom 禁止・sorry 禁止**: 遵守（実 `sorry`/`axiom` は 0。docstring 中の "no `sorry`" のみ）
- **修理打数**: 初回 compile で 8 lemma 不成立 → 1 ラウンドで全修理（根因は
  `derivative_pow` が `C(数値)` を残す点 → `Nat.cast_ofNat, map_ofNat` 追加;
  対称恒等式の係数 `/4`; 式(22)を `field_simp` 依存から自由変数+`linear_combination p·hs` へ再定式化;
  族補題を `congrArg C`+`linear_combination` へ）。個別テスト（t_sym/t_field2/t_fam）で
  各パターンを確認後、全 compile 成功。

### `#print axioms` 逐語転記（EXIT 0）

```
'AuditDiocalc.quartic_family' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quartic_family_system' depends on axioms: [propext, Quot.sound]
'AuditDiocalc.quartic_numeric_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quartic_numeric_deriv' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quartic_numeric2_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quartic_numeric2_deriv' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quartic_symmetry_obstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quintic_eq24_correct' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quintic_eq22_holds' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quintic_eq24_typo_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quintic_numeric1_deriv' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quintic_numeric2_deriv' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.quintic_family_from_point' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.sextic_family_from_point' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.sextic_numeric_2P_deriv' depends on axioms: [propext, Classical.choice, Quot.sound]
'AuditDiocalc.sextic_numeric_3P_deriv' depends on axioms: [propext, Classical.choice, Quot.sound]
```

（全て Mathlib 標準 3 公理のみ。`sorryAx` 無し。外部入力＝楕円曲線の有理点は
`*_from_point` 補題で束縛仮説として受け取り、多項式恒等式の帰結を `ring`/`linear_combination`
で実証明。）

---

## Sage ログ一覧（`/tmp/cc_diocalc/`）

| ファイル | 内容 | 主結果 |
|----------|------|--------|
| `v1_quartic.sage` | 恒等式 (2)(7)(8)(9) | 全 True; (9) 比 `-1/(uv-3)` |
| `v2_quartic.sage` | 族 (10)(11), shift, f′分解, u=−1 | 全 True; φ₁=−57350,φ₂=5643000,φ₃=−120743171 |
| `v3_quartic.sage` | 判別式 (12), 第2族 (15), u=−1 | 系 (4)(5)(6) 満足; shift diffs=887 |
| `v3b.sage` | (15) の v で判別式が完全平方か | `d.is_square()=True` |
| `v4_quintic.sage` | (17)-(20) 係数比較 | c2/e18=1, c1/e19=−1, c0/e20=1 |
| `v5_quintic.sage` | (21)-(28) 帰着（印字 q） | (27) 判別式一致; (18)→(27) 比が非定数 → 要調査 |
| `v5b.sage` | 正しい q の決定 | `q=6/5`: (22)(20)=0, (18)/(27)=−1/(12(u−2)²); `q=5/6`: 破綻 |
| `v6_curve.sage` | 曲線 (31) | rank=解析rank=2, 両点=MW基底(index²=1), torsion=4 |
| `v7_quintic.sage` | 双有理 (29)(30): (28)↔(31) | 商環で分子 ≡ 0 = True |
| `v8_quintic.sage` | 数値例 (33)(34) | f′ 一致, 全根整数 |
| `v9_sextic.sage` | (35)-(41) | (38) 比 1/4, (41) solves (39)=True |
| `v10_sextic.sage` | (42)-(45) | (42)比1,(43) 分岐,(44) solves,(45) 比 −4/(3(t²+8)²) |
| `v11_sextic.sage` | 曲線 (48), 双有理 (46)(47) | rank=解析rank=1, P=MW基底, 2P,3P, 分子≡0 |
| `v12_sextic.sage` | 例 P/2P/3P → (49)/(51), (36)(37) | P→退化, 2P→(49), 3P→(51); (36)(37)=0 |
| `v13_misc.sage` | 対称条件 (14), 例の distinct/nonsymmetric | (14) 比 −1/4; 両例 distinct かつ nonsymmetric |

Sage: SageMath 10.8 (Release 2025-12-18), `/var/tmp/sage-10.8-current/local/bin/sage`。

---

## 規律遵守

- 単一スレッド・オーケストレーション禁止: **遵守**（Agent/Task/subagent 不使用、逐次実行）。
- 書き込みは `/tmp/cc_diocalc/` と `Audit_diocalc.lean` のみ: **遵守**。
- 他の走行中ジョブ（`Audit_nicerational.lean`, `Audit_qnice.lean` 等）不可侵: **遵守**（未接触）。
- 数値は全て計算から。判定不能な段は無し（UNCHECKED ゼロ）。SOUND 過剰付与を回避し、
  式 (24) の誤植を GAP として逐語引用。
