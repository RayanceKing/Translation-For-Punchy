# Translation-For-Punchy

Punchy 及其附属模组的中文翻译资源包。

## 图片展示

![PunchyTranslation](src/PunchyTranslation.png)

![PunchyMove](src/PunchyMove.png)

![PunchyLanterns](src/PunchyLanterns.png)

![faceEdit](src/faceEdit.png)

## 提取模组语言文件

提取器使用 [`mods-string-extractor`](https://pypi.org/project/mods-string-extractor/)，启动脚本会通过 `uv` 自动准备所需的 Python 环境和依赖。首次运行需要联网下载依赖。

1. 安装 [`uv`](https://docs.astral.sh/uv/getting-started/installation/)。
2. 在仓库根目录创建 `mods` 文件夹，将要提取的模组 `.jar` 文件直接放进去。
3. 双击对应系统的脚本运行：
   - Windows：`extractJSON.bat`
   - macOS：`extractJSON.command`
   - Linux：运行 `./extractJSON.sh`。如果系统未将脚本标记为可执行，可运行 `bash extractJSON.sh`。
4. 提取结果会写入 `extracted/`，按模组 ID 分类。提取出的语言文件可作为翻译参考；中文资源包文件位于 `TranslationsForPunchy/assets/<模组ID>/lang/zh_cn.json`。

脚本从自身所在目录定位 `mods/` 和 `extracted/`，因此不必先切换到仓库目录。`mods/` 和 `extracted/` 不包含在 Git 版本库中。

## 资源包

`TranslationsForPunchy/` 是可直接放入 Minecraft 的资源包目录。

推送格式为 `v*` 的标签（例如 `v1.0.0`）会自动打包资源包并创建 GitHub Release。Release 中的 ZIP 可直接作为资源包使用。

```sh
git tag v1.0.0
git push origin v1.0.0
```
