---
name: design-data-systems
description: データシステムの設計・実装・レビュー・障害調査に使う。データモデル、保存形式、移行、複製、分割、トランザクション、分散合意、バッチ・ストリーム処理、予測や追跡による利用者への影響の仕組みを説明し、負荷や障害時にも必要な保証を満たせるか検証する。
---

# Design Data Systems

利用者の操作を一つ選び、何をもって成功とするか、成功後に誰がどの値をいつ読める必要があるかを確かめる。仕組みの質問では、同じ入力で方式ごとの結果が分かれる例を示す。

## 相談から資料を選ぶ

全体レビューでは全行を点検し、対象外とした根拠を確認する。

| 相談                                             | 参照先                                                                                                                                                                                                                             |
| ------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 負荷が偏る、遅い、変更しにくい                   | [負荷と運用](references/foundations/reliability.md)、[索引と分析](references/foundations/storage.md)、[分割と経路](references/distributed-data/partitioning.md)                                                                    |
| 関係を表現する、問い合わせを組み立てる           | [モデルと言語](references/foundations/models.md)、[保存と検索](references/foundations/storage.md)                                                                                                                                  |
| 新旧のコードが混在する、データを移行・再構築する | [符号化と互換性](references/foundations/encoding.md)、[一括処理](references/derived-data/batch.md)、[変更の取り込み](references/derived-data/streams.md)、[切替と照合](references/derived-data/integration.md)                     |
| 更新が消える、読み値が戻る、切替後も旧担当が動く | [複製と競合](references/distributed-data/replication.md)、[部分障害と時計](references/distributed-data/faults.md)、[順序と合意](references/distributed-data/consensus.md)                                                          |
| 同時操作や再試行で制約が破れる、応答がない       | [分離と競合](references/distributed-data/transactions.md)、[通信と停止](references/distributed-data/faults.md)、[合意とコミット](references/distributed-data/consensus.md)、[再送と監査](references/derived-data/correctness.md)   |
| 集計が合わない、通知が重複する、再生したい       | [バッチと結合](references/derived-data/batch.md)、[時間・配信・外部出力](references/derived-data/streams.md)、[正本から端末まで](references/derived-data/integration.md)、[操作全体の保証](references/derived-data/correctness.md) |
| 履歴を残す、予測や追跡に使う、削除する           | [不変ログの制約](references/derived-data/streams.md)、[派生先](references/derived-data/integration.md)、[本人への影響](references/derived-data/responsibility.md)                                                                  |

[用語と出典](references/glossary.md) からも引ける。製品の保証を判断するときは、対象版の設定・仕様・実装で前提を確かめる。

## 設計と実装を確かめる

- 同じ負荷・故障条件で現状と代案を比べる。得られる保証、増える待ち時間・保存量・運用作業、選択が変わる条件を示す。
- 実装や検証では隔離した環境で、利用者からの見え方と保存結果を独立に照合する。破損を広げる再実行や切替は、復元元と再開位置が分かるまで保留する。観測済みの結果と未検証の仮説を区別する。
