# 用語から判断を引く

出典は Martin Kleppmann, Designing Data-Intensive Applications, O’Reilly, First Edition, 2017。

## 保存と問い合わせ

- [信頼性](foundations/reliability.md) では fault-tolerant は想定故障中も必要な動作を守る性質、percentile は観測値を順に並べたときの分位点を指す。cache は再取得できる値を近くに置く。
- [データモデル](foundations/models.md) では schema が構造を定め、primary key が対象を識別する。normalized は重複する事実を分離し、denormalize は読み取りのために複写する。join は関係する行を合わせ、graph は頂点と辺で関係を表す。declarative な問い合わせは欲しい結果を指定する。
- [保存](foundations/storage.md) では index が検索用の追加構造、secondary index が主キー以外から引く構造。hash は値を一定範囲に写す。full-text search は文中の語などで探す。locality は一緒に使う値の近さを表す。
- [分析](foundations/storage.md) では OLTP は個々の取引、OLAP は大量データの集計を扱う。ETL は抽出・変換・格納で data warehouse に分析用データを集める。materialize は計算結果を保存する。
- [符号化](foundations/encoding.md) では同じスキーマでも書き手と読み手の版を区別する。後方互換性は過去の値を読めるか、前方互換性は新しい値を旧版が扱えるかを問う。

## 分散と並行処理

- [複製](distributed-data/replication.md) では distributed は複数の node が通信して動く構成。replication は同じ値を複数に置く。leader が変更を受け、follower が追随する。failover は担当の交代、split brain は複数が同時に正当な担当として動く状態。quorum は決定に必要な参加集合を指す。
- [分割](distributed-data/partitioning.md) では shared-nothing は各機が独自のメモリと記憶を持つ構成。partitioning はデータを分担し、rebalance は担当を再配置する。skew はここではデータ量や負荷の偏りを表す。読み書きのタイミングによる異常や時計のずれにも使う。
- [取引](distributed-data/transactions.md) では transaction はまとめて確定する単位。atomic は取引全体の一括確定・中止を指す。並行処理では操作の途中が他から見えない意味でも使う。durable は想定故障後も確定結果を保つ。isolation は並行操作の見え方を制限し、serializable は直列実行と同じ結果を要求する。stored procedure は DB 側で動く処理。lock は競合するアクセスを制限し、two-phase locking（2PL）は取得と解放を分ける。
- [障害モデル](distributed-data/faults.md) では synchronous は遅延に上限があり、asynchronous は上限を仮定しない。複製では応答を待つかどうかもこの語で表す。timeout は待ち切ったことを示す。Byzantine fault では誤った応答も許容するモデルを考える。
- [順序](distributed-data/consensus.md) では causality は一方が他方に影響し得る順序、total order はどの二つも比較できる順序。linearizable は実時間に沿った一時点で各操作が効く。CAP theorem は分断中の線形化可能性と可用性の両立を制限する。consensus は一つの値に合意し、two-phase commit（2PC）は参加者の準備と最終決定を分ける。

## 処理と復旧

- [バッチ](derived-data/batch.md) では bounded な入力は終端があり、batch process は有限のデータをまとめて扱う。deterministic な計算は同じ入力から同じ結果を出す。
- [ストリーム](derived-data/streams.md) では stream process が unbounded な入力を継続して扱う。log は順序のある追記記録。flow control は送信速度を調整し、backpressure は下流の混雑を上流に伝える。
- [統合](derived-data/integration.md) では system of record が食い違いを解決する正本、derived data が入力から計算した値を指す。[再試行](derived-data/correctness.md) で idempotent とは同じ操作を繰り返しても一回と同じ効果になる性質をいう。
