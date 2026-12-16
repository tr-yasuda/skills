---
name: design-data-systems
description: データシステムの設計・実装・レビュー・障害調査に使う。データモデル、保存形式、移行、複製、分割、トランザクション、分散合意、バッチ・ストリーム処理、予測や追跡による利用者への影響の仕組みを説明し、負荷や障害時にも必要な保証を満たせるか検証する。
---

# Design Data Systems

利用者が成功と受け取った後、誰がいつ何を読めるべきかを確かめ、保証が破れる操作順を探す。既知の仕組みはそのまま使う。判断を左右する前提や例外が不明なときだけ、下の一覧の英単語を使って `references/英単語.md` を直接開く。まず一つ選び、別の判断が必要なら追加する。

- 負荷と検索では、平均に隠れる偏り、更新時の費用、集約で失う情報を見る。
- 新旧の混在では、読み取った値を書き戻す経路と切り戻しを追う。
- 複製・分割・並行処理では、複数の書き手が同じ前提で動いた場合と、交代後に届く処理を試す。
- 再送と復元では、確定済みの作用、再開位置の前後で欠ける履歴、派生先への再適用を調べる。
- 公開・削除・予測では、既に渡った情報や判断をどこまで取り消せるか、誰が不利益を受けるかを確かめる。

全体レビューでは各項目の該当性を点検する。製品の保証は対象版と設定で確認する。対処の代償と未確認の前提を伝える。検証は隔離環境で実施し、保存結果と利用者の見え方を照合する。破損を広げる操作は復元元と再開位置が分かるまで保留する。

## 判断別の参照先

- 故障 failures、負荷 load、保守 maintenance、用語 glossary
- モデル schema、問い合わせ queries、グラフ graph、保存 engines、索引 indexes、分析 analytics
- 形式 formats、新旧互換 compatibility、移行 migration、正本 sources、責務 boundaries、端末 clients
- 担当交代 failover、遅延 lag、競合 conflicts、クォーラムと削除の競合 quorum、分割 keys、副索引 distribution、再配置 routing
- 原子性 atomicity、分離 isolation、直列化 serial、時刻 clocks、リースと障害モデル lease、応答なし timeouts
- 線形化 linearization、因果 order、分散コミット commit、合意と選出 election
- 再計算 replay、結合 joins、公開 publish、反復 iteration、配信 delivery、変更履歴 changes、窓 windows、再開 restart
- 再送 retry、制約 constraints、監査 audit、予測 prediction、収集と削除 privacy
