---
date: 2026-11-26

title: Python環境について
---
- 作成日: 2026-11-26

## 2026-11-26の確認結果

### インストール状況

- Pythonコマンド: `C:\Program Files\Python311\python.exe`
- バージョン: Python 3.11.9
- Python Launcher: `py`
- Python Launcherから認識されるバージョン: 3.11（64-bit）
- インストール先: `C:\Program Files\Python311`
- パッケージの主な保存先:
  - `C:\Users\ash\AppData\Roaming\Python\Python311\site-packages`

現状では、`python`コマンドと`py`コマンドのどちらもPython 3.11.9を指している。

<!--more-->

### パッケージ管理

- pip: 26.1.2
- pipの実体: `C:\Users\ash\AppData\Roaming\Python\Python311\site-packages\pip`
- uv: 現在未検出
- pyenv-win: 現在未検出
- pipx: 現在未検出

現在はグローバル環境とユーザー環境のパッケージが混在している可能性があるため、新しい作業ではプロジェクトごとに仮想環境を作る。

### 基本方針

- バージョン切り替えには、まずWindows標準の`py`ランチャーを使う。
- 複数バージョンの固定が必要になった時点で、`pyenv-win`または`uv`の導入を検討する。
- 新しいプロジェクトでは`venv`または`uv`で仮想環境を分離する。
- 現在のPython 3.11は、機械学習、画像処理、3D処理の主要ライブラリと互換性が高い可能性があるため、急ぎはしない。

### 仮想環境とディスク容量

仮想環境そのものは、Windowsでは主に仮想環境用Pythonランタイムと設定、標準ライブラリ、パッケージのコピーで構成される。

- 空のvenv: おおむね数十MB
- NumPyやOpenCV程度を含む環境: 数百MBから1GB程度
- PyTorchやCUDA関連まで含む環境: 数GBになる場合がある
- 大規模な画像・機械学習ライブラリを同じ構成で複数環境に入れると、使用量は環境ごとにほぼ積み上がる

ただし、ディスク容量を最優先するなら、全環境を統合するより用途別に分離する方が依存関係の破損を防ぎやすい。現在の作業では、次の運用を推奨する。

- 普通の小規模プロジェクト: 1プロジェクト1環境
- 大きなPyTorch環境と用途が近い複数プロジェクト: 共通仮想環境でもよい
- 依存関係が異なる、再現性を重視する環境: プロジェクトごとに分離
- 終わった環境: 仮想環境フォルダを削除し、必要なら再作成
- パッケージの再ダウンロードを抑える: `uv`のグローバルキャッシュを利用

### Rembgと背景除去モデル

- 現在の環境には`rembg` 2.0.66がインストールされている。
- rembgは背景除去ライブラリで、実際の切り抜き品質は利用するモデルに依存する。
- BRIA RMBG系は汎用的な切り抜き、BiRefNet系は境界や髪、透明物など細部の精度を重視する傾向がある。
- rembg本体に加え、初回実行時にはモデルデータがダウンロードされるため、追加ディスク容量が必要になる。
- 必要性を見直してrembgを削除する場合は、本体だけでなく不要な依存パッケージとモデルキャッシュも確認する。

### 2026-11-26 追記: 背景除去の比較とrembg削除

- 背景除去では、rembgのような実行ライブラリと、BRIA RMBG・BiRefNetのような推論モデルを区別する。どのモデルを選べるかは、使うツールやバージョンに依存する。
- BRIA RMBGとBiRefNetは、切り抜き品質・速度・VRAM使用量がモデルの版や実行環境で変わるため、髪や毛先、透明物、商品など実際の用途の画像で比較する。
- 今回の会話では、汎用的な背景除去ならRMBG系、境界の細部を重視する場合はBiRefNet系を比較候補として整理した。実機での速度・品質比較はまだ行っていない。
- rembg 2.0.66とPyMatting 1.1.14をアンインストールした。`C:\Users\ash\.u2net`など確認したrembgのモデル保存先は見つからず、削除対象のモデルキャッシュはなかった。
- OpenCVは`opencv-python`、`opencv-contrib-python`、`opencv-python-headless`の各パッケージが同じファイル群を共有していることを確認した。rembg削除時に共有ファイルを消さないよう、これらは削除せず残した。
- 削除後も`cv2`をインポートでき、OpenCV 4.11.0が動作することを確認した。

### 2026-11-26 追記: OpenCVを残すか

- OpenCVは背景除去専用ではなく、画像の読み書き、サイズ変更、色空間変換、動画処理などにも使われる。
- 現在の環境では`ultralytics`が`opencv-python`に、`mediapipe`が`opencv-contrib-python`に依存している。これらのツールを使う間はOpenCVを残す必要がある。
- `opencv-python`、`opencv-contrib-python`、`opencv-python-headless`は`cv2`のファイル群が重複している。現環境から不用意に個別削除すると、残すつもりのOpenCVまで壊す可能性があるため注意する。
- 今後それらのツールを使わないと確認できたら、用途ごとの環境を作る際にOpenCV自体が不要か見直す。新しい環境では複数のOpenCV配布版を同時に入れず、必要なものを一つ選ぶ。

### 2026-11-26 追記: BMPから劣化なしで圧縮する

- BMPは一般に圧縮されていないため、画像によってはファイルサイズが大きくなる。
- 画素を劣化させず、透明部分も保つなら、互換性重視ではPNGが無難。可逆圧縮で、背景除去後のアルファ付き画像にも向く。
- 写真でさらに容量を抑えたい場合は、WebPのロスレス形式も候補。ただし使うアプリや処理ツールがWebPロスレスとアルファに対応しているか確認する。
- TIFF（LZW/ZIP圧縮）は編集・保管向けの選択肢だが、用途によってはPNGやWebPより大きくなる。
- BMPからPNGへ変換するだけなら画素の値は保たれる。JPEGや通常の（ロスレスでない）WebPは非可逆圧縮なので、厳密に劣化を避ける用途には使わない。

### Pythonで画像をPNGへ変換

Pillowを使い、入力画像1枚をPNGに変換する。出力先を省略すると、入力と同じフォルダ・ファイル名で拡張子を`.png`にする。Pillowが対応する静止画像を対象とし、複数フレーム画像やPNGでそのまま扱えない色モードは、意図しない変換を避けるためエラーにする。

```python
import argparse
import sys
from pathlib import Path

from PIL import Image


PNG_MODES = {"1", "L", "LA", "P", "RGB", "RGBA", "I", "I;16"}


def main() -> int:
    parser = argparse.ArgumentParser(description="Convert one image to lossless PNG.")
    parser.add_argument("input", type=Path, help="Input image path")
    parser.add_argument("output", nargs="?", type=Path, help="Output PNG path")
    args = parser.parse_args()

    source = args.input
    destination = args.output or source.with_suffix(".png")

    if not source.is_file():
        parser.error(f"Input file does not exist: {source}")
    if source.resolve() == destination.resolve():
        parser.error("Input and output paths must be different.")

    try:
        with Image.open(source) as image:
            if getattr(image, "n_frames", 1) > 1:
                raise ValueError("Animated or multi-frame images are not supported.")
            if image.mode not in PNG_MODES:
                raise ValueError(f"Unsupported image mode for lossless PNG output: {image.mode}")

            save_options = {}
            for key in ("icc_profile", "dpi", "exif"):
                if key in image.info:
                    save_options[key] = image.info[key]

            image.save(destination, format="PNG", **save_options)
    except (OSError, ValueError) as error:
        print(f"Conversion failed: {error}", file=sys.stderr)
        return 1

    print(f"Saved: {destination}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
```

使用例:

```powershell
py convert_to_png.py photo.bmp
py convert_to_png.py photo.bmp output.png
```

Pillowは現在のPython環境にインストール済み。PNG化は元画像の画素をロスレスで保存できるが、JPEGなど既に非可逆圧縮された画像の失われた情報は戻らない。

### PNGに変換した後の再保存

- JPEGなどの非可逆形式を一度PNGへ変換し、その後もPNGのまま保存すれば、保存のたびに発生する非可逆圧縮による追加劣化を抑えられる。
- 変換時点ですでに失われた画質は復元されない。また、画像の拡大縮小・編集による変化や、編集ソフトがJPEGなどへ再出力した場合の劣化は別に発生する。
- 元画像を残したままPNGを編集用コピーとして使い、以後の作業ファイルもPNGで保存するのが安全。

### 2026-11-26 追記: WebPロスレスとPNGの比較

- どちらもロスレスなら画素を劣化させず、アルファチャンネル（透明度）も保持できる。
- WebPロスレスはPNGより小さくなることが多いが、画像の内容によって差は変わり、必ず小さくなるとは限らない。
- PNGは対応ソフトや画像処理ツールが非常に多く、受け渡し用に扱いやすい。WebPは対応が広がっているものの、利用するツールが対応しているか確認が必要。
- 保存容量を優先する保管用にはWebPロスレス、ツールへ渡す中間形式にはPNG、という使い分けができる。WebPを原本として残し、利用時にPythonでPNGへ変換する運用も可能。
- Pillow 11.2.1でWebP機能が有効なことを確認した。WebP保存時は`lossless=True`を明示し、通常の非可逆WebPにしない。

```python
from PIL import Image

# 保管用にWebPロスレスで保存
with Image.open("input.bmp") as image:
    image.save("archive.webp", format="WEBP", lossless=True, method=6)

# ツールへ渡すときにPNGへ変換
with Image.open("archive.webp") as image:
    image.save("tool-input.png", format="PNG")
```

ロスレスなのは画素データの圧縮についてであり、JPEG等から変換した場合に元の劣化を戻すものではない。また、色プロファイルなどのメタデータは画素とは別に扱われ、変換ツールや設定によって引き継がれない場合がある。

#### 追記: 透明画素の厳密な一致について

- RGBA画像を使った確認では、PNGはアルファが0の画素も含めてRGBA値を保持した。一方、WebPロスレスではアルファ値は保たれたが、完全透明画素の見えないRGB値が0に変わる場合があった。
- 通常の表示上は同じに見えるが、完全透明部分のRGBまで含めて厳密に保持したい編集素材にはPNGを使う。容量優先でWebPロスレスを使う場合は、この違いを許容できるか確認する。

# 背景除去だとsam系とpubg系があるんだっけ？

「PUBG系」とは別ジャンルで、背景除去では主に次のような系統です。

- **SAM系**：MetaのSegment Anything。汎用的な物体分割が得意で、人物以外にも使える
- **Rembg系 / U2-Net系**：人物や画像全体の前景・背景分離に特化したモデル群
- **BRIA RMBG / BiRefNet / IS-Net系**：人物・商品などの切り抜き精度を重視
- **MODNet / Matting系**：髪の毛や半透明部分など、細部のアルファマット処理向け

`PUBG`はゲームです。恐らく「**RMBG**」「**rembg**」「**U2-Net**」のことでしょう。段階的に言えば、

- 手軽なローカル処理：rembg
- 高精度な人物・髪の毛：BiRefNetやRMBG
- 対話的に領域指定：SAM系

だと整理できます。

# BiRefNetやRMBGを比較すると？

ざっくりすると、次の使い分けです。

| 項目 | BRIA RMBG系 | BiRefNet |
|---|---|---|
| 得意分野 | 汎用的な人物・物体の背景除去 | 高精度な物体境界・細部 |
| 髪・毛先・透明物 | 良い | より高精度な傾向 |
| 色抜け・細い構造 | 標準的 | 有利 |
| 推論速度 | 比較的高速・軽量 | モデルによりやや重い |
| 用途 | 写真切り抜き、人物合成 | 商品画像、髪、半透明、厳密なマスク |
| 元データ種別 | 主に汎用背景除去向け | Dichotomous/Image Matting系を重視 |

どちらを使うべきかは用途次第です。

- 写真合成や人物の切り抜きが中心なら **BRIA RMBG**
- 髪の毛、透明物、細い輪郭まできれいにしたいなら **BiRefNet**
- rembgで手軽に試すなら、両方とも対応状況とモデル名はrembgのバージョンや拡張機能に依存する
- 品質優先なら試験画像で直接比較し、環境とライセンスも確認する

現状のrembg環境では、まずは既存のモデルで人物・髪・商品を比較するとよいです。GPUが使えれば精度だけでなく、推論速度とメモリ使用量も確認できます。

# なみにbmpはサイズデカいよね。圧縮はしたいけど、劣化は嫌な場合の画像フォーマットは何がいいですか？

劣化を避けるなら、まずは PNG が無難です。可逆圧縮で、背景除去画像の透明部分（アルファ）も保持でき、対応アプリも多いです。

写真でさらに小さくしたいなら WebPのロスレス形式も候補ですが、使うアプリが対応しているか確認してください。BMPからPNGへの変換は画素を保てますが、画像によっては期待ほど小さくならないこともあります。JPEGや通常のWebPは非可逆圧縮なので、厳密に劣化を避けたい用途には不向きです。

この内容もメモに追記しました。