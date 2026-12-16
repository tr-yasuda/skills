---
name: sre
description: サービスの信頼性目標（SLO）を定め、エラーバジェットを基に公開・停止・再開を判断する。本番設計・審査、当番を呼ぶ条件と対応手順、障害の緩和・復旧、トイル削減、運用移管に使う。
---

障害中は被害の拡大を止め、並行して証拠と破損前のデータを保全する。本番変更、対外連絡、負荷試験、復元は対象と権限を確かめる。

必要な資料を開く。

- [サービス設計・運用責任](references/service.md)
- [利用者に約束する水準と変更判断（SLI・SLO・SLA）](references/objectives.md)
- [トイルと自動化](references/automation.md)
- [当番を呼ぶ条件と通知の到達確認](references/monitoring.md)
- [当番・割り込み・育成](references/on-call.md)
- [障害の初動・指揮・交代・終結](references/incident.md)
- [緩和策を選び、原因を切り分ける](references/diagnosis.md)
- [事後検証と障害記録](references/learning.md)
- [ビルド・設定配布・切り戻し](references/release.md)
- [信頼性試験と災害演習](references/testing.md)
- [需要予測と容量計画](references/capacity.md)
- [負荷分散と接続管理](references/balancing.md)
- [過負荷・再試行・連鎖障害](references/overload.md)
- [分断・リーダー選出・分散合意](references/consensus.md)
- [定期ジョブとデータ処理](references/jobs.md)
- [データ保護と復元](references/recovery.md)
- [公開可否と外部依存](references/launch.md)
- [運用移管・チーム支援・共同開発](references/engagement.md)

退避前は移動先の容量とデータの鮮度、増設分の返却前は残る処理能力と流入を比べる。切替や返却は段階ごとに利用者の操作が最後まで成功するか確かめ、悪化時に戻す条件を示す。
