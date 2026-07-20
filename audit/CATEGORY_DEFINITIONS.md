# CATEGORY_DEFINITIONS v1.0 — verify_audit 分類法の凍結定義（census → prevalence 継承用）
凍結日: 2026-07-18 / 出典: verify_audit/CORPUS.md 族台帳 v2（md5 54cfdef7）および
全監査ジョブプロンプトの判定基準。本書が census 側の正典。変更は v1.1 として別紙。

## A. 主張レベル判定（各番号付き主張に一意に付与）
- **SOUND** — 証明を追跡し、飛躍・欠落がないことを確認した場合のみ。計算裏付けだけでは付与しない。
- **SOUND-MC** — 主張の真であることが機械検算（CAS 独立再計算）で裏付けられた。証明の追跡は完了していないか、主張自体が計算的。
- **GAP** — 証明に欠落または誤りがある。欠落箇所の逐語引用を必須とする。
- **CITES-GAP** — 他の GAP 判定主張に依存する。依存鎖を明記。
- **CONJ** — 予想として提示されている（証明なしが正しい状態。誤りに数えない）。
- **REFUTED-BY-LATER** — 後年の文献により反証された。反証者と出典を明記。CONJ として正直に提示されていた場合、これは誤りではなく健全な科学の一回転として扱う。
- **UNCHECKED** — 本監査では判定不能。理由を明記（例: 証明追跡が資源内で完了しない）。
- **PENDING-MAGMA** — 検証に Magma 級の計算資源が必要で、実行待ち。判定は保留。
- **UNOBTAINABLE** — 文書自体が入手不能。書誌情報・アクセス試行経路・確認日付を記録。全数性の定義（公刊全文献＋入手可能な未公刊物）の例外欄。
- **OUT-OF-SCOPE** — 監査対象範囲（問題族）の外。主張列挙のみ行い判定しない。
- **[ILLEGIBLE]** — 底本テキストの当該箇所が復元不能（転記・OCR 起因）。推測で埋めず明示。

## B. 誤り重篤度分類（GAP 系判定の下位分類、直交軸）
1. **真の数学的誤り (genuine mathematical error)** — 主張が述べられた通りに偽、または証明に無効化する欠落がある。下位型: (a) 証明 GAP（例: BM 2000 Thm 7）(b) 数値誤り（例: BM Table 5 m=33 rank 1→2、Stroeker Ex4.1 rank 2→1）(c) 偽の同値主張（例: qnice 2018 Thm 2.1 の iff）。
2. **statement-level erratum** — 印字された文は誤りだが、正しい版が文脈または他の公刊物に存在し、下流に伝播していない（例: Carrillo 博士論文 Thm 0.2.1 の p/3 ↔ 3/p、diocalc 式(24)）。
3. **推移的誤り (transitive error)** — 引用先の外部文献の誤りを、引用検証の過程で検出したもの（例: Rabinowitz ±22400 → ±22440）。族の誤り数には数えず別掲。
4. **誤植・微細 (misprint)** — 数学的帰結のないもの（符号・桁・記法。例: BK1995 表 y-符号、Stroeker 8T²→81T²）。
5. （参考）REFUTED-BY-LATER は A 軸の地位であり誤りに数えない（B 軸対象外）。

## C. 検証水準の定義
- **独立検証済 (independently verified)** — CC の判定を claude.ai が別実行の計算で再確認したもの。GAP・誤り判定は全件必須、SOUND-MC は乱択追試。
- **kernel 証明書 (kernel certificate)** — `lake env lean` エラー 0、`#print axioms` の全宣言が std-3 `[propext, Classical.choice, Quot.sound]` またはその部分集合、sorryAx・Lean.ofReduceBool（native_decide）不在。判定主体は claude.ai の直接実行のみ（CC 自己申告不採用）。
- **忠実性ゲート (fidelity gate)** — ステートメントの CAS 独立再実装との照合（既知例・境界例の判定一致）。kernel の保証範囲外である「形式命題と原問題の対応」を担う層。

## D. 全数性の定義（census の母集団規約）
公刊された全文献 ＋ 入手可能な未公刊物。入手不能は UNOBTAINABLE として書誌つきで台帳に残す。母集団境界は機械的基準（本族: BM 2000 参考文献 ∪ arXiv:1312.1793 参考文献のうち、導関数の根の有理性に関する番号付き主張を持つ全文献）で凍結。

## E. prevalence 側への継承規約
- 本書 A〜D の語彙・定義を同一綴りで使用すること（census → prevalence の一方向依存）。
- 拡張が必要な場合は新カテゴリを追加し、本書のカテゴリの意味変更は行わない（v1.1 として追記、md5 更新を census 側から再発行）。
- 層化枠・UNREACHABLE 等 prevalence 固有の概念は、本書 A の UNCHECKED / PENDING-MAGMA / UNOBTAINABLE との対応表を prevalence 側で定義し、census 側定義には遡及しない。
