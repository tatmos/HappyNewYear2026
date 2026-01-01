# HappyNewYear2026 文字乱舞シェーダー

ShaderToy向けの「HappyNewYear2026」という文字が乱舞するシェーダーです。

## 使用方法

1. [ShaderToy](https://www.shadertoy.com) にアクセスします
2. 「New」ボタンをクリックして新しいシェーダーを作成します
3. `shader.glsl` ファイルの内容をコピーします
4. ShaderToyのエディタに貼り付けます
5. 「Compile」ボタンをクリックして実行します

## 特徴

- 16文字の「HappyNewYear2026」が個別にアニメーション
- 各文字が独立して位置、回転、スケールが変化
- 虹色のカラフルなエフェクト
- グロー効果による視覚的な魅力
- 滑らかな3D的な動き

## ファイル構成

- `shader.glsl`: メインのシェーダーコード（ShaderToy用フラグメントシェーダー）
- `index.html`: 参考用のHTMLファイル（ShaderToyでは不要）
- `README.md`: このファイル

## 注意事項

- ShaderToyの標準的なuniform変数（`iTime`, `iResolution`）を使用しています
- WebGL 2.0対応のブラウザで実行してください
- パフォーマンスはデバイスによって異なります

## カスタマイズ

シェーダーコード内の以下のパラメータを調整できます：

- `baseCharSize`: 文字の基本サイズ
- `baseSpacing`: 文字間の基本間隔
- アニメーション速度（`iTime`の係数）
- 色の変化速度

