# BU03 テストガイド

このリポジトリでは、Core Electronics の  
[Getting Started With Ultra-Wideband & Measuring Distances](https://core-electronics.com.au/guides/sensors/getting-started-with-ultra-wideband-and-measuring-distances-arduino-and-pico-guide/)  
を参考にしつつ、**BU03** モジュールを使った距離測定テストを行う手順をまとめています。

---

## 🔍 概要

BU03（Ultra-Wideband モジュール）を複数枚用意し、タグとベースステーションの構成で距離を計測します。  
AT コマンドによる設定 → データ取得 → 距離変換という流れを一通り動作させることが目標です。

## UWBってどんなもの？

主に、Anchor (base station)とTagによって構成されます。
Anchorは基地局、つまり、衛星の役割を果たします。
そして、Tagは普段使用するスマホなどの位置を知りたいデバイス側です。

- A1 - T1: 互いの距離がわかる。
- A1+2+3 - T1: x-y座標で、T1の距離がわかる。


## 📃 性能

- タグは最大8つのベースステーションと通信が可能
- C++とMicro Pythonに対応
- GND/5V/TX/RXの接続が必要

### 注意点
- 距離データは、IDが0のボードからのみ出力されます。

 
---

## 🧰 必要なもの

- BU03 モジュール（最低 2枚）  
- マイコン（Raspberry Pi Pico / Arduino / ESP32 等）  
- 電源供給（USB-C ケーブル、3.3V / 5V 供給可能な回路）  
- ブレッドボード、ジャンパ線  

参照: [core-electronics.com.au](https://core-electronics.com.au/guides/sensors/getting-started-with-ultra-wideband-and-measuring-distances-arduino-and-pico-guide/)

---

## ⚙️ 手順（サマリー）

### 1. モジュールの設定（AT コマンド）
- 各モジュールに一意の ID を割り当て（例: ID = 0 はタグ）  
- モード（タグ / ベースステーション）、チャネル、データレートを設定  
- 設定を保存して、設定内容を取得して確認  

### 2. 距離データの取得
- データ用 UART を使って出力を読み取る  
- 受信されたバイナリデータ（16 ビット little-endian 形式）を解析して、各ベースステーションとの距離を算出  

### 3. 補正およびキャリブレーション
- アンテナ遅延（antenna delay）の補正（またはソフトウェアでのオフセット補正）  
- 複数モジュールを配置し、動かしながら出力が妥当か確認  

---

## ⚠️ 注意点 / ヒント

- モジュールの向きや障害物によって精度に影響します  
- 測定可能距離は環境によりますが、見通しで約 10 m 程度が目安  
- 設定を間違えると通信できなくなる場合があるため、最初は控えめな設定でテスト  
- バイナリデータのフォーマットに慣れておくと後の処理が楽になります  

---

## 📎 参考リンク

- [Core Electronics UWB ガイド](https://core-electronics.com.au/guides/sensors/getting-started-with-ultra-wideband-and-measuring-distances-arduino-and-pico-guide/)
