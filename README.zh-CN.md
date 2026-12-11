# Live2D VTuber Window（VTuber 浮窗）

给自己的 Live2D 角色用的桌面小浮窗：打开它，角色就浮在你的桌面上，
用摄像头跟着你的脸动，不用直播软件、不用 OBS、不用折腾。

**这个 fork 在 LangCore Live2D Studio 基础上新增的**：

- **VTuber 模式**：打开 `?vtuber=1`，整个 Studio 界面消失，只剩角色画布，背景透明，摄像头面捕自动开启。适合做桌面浮窗，也适合当 OBS 浏览器源。详见 [docs/VTUBER_MODE.md](docs/VTUBER_MODE.md)。
- **“难受”表情预设**：眉头内侧上扬、眼睛睁着、嘴角下撇的难受表情。
- **面捕微笑修复**：眯眼不再算成微笑，难受的表情不会再闭眼笑出来；撇嘴会主动抵消微笑值。详见 [docs/EXPRESSION_FIX.md](docs/EXPRESSION_FIX.md)。
- **脖子锚点修复**：渲染器以前把脖子位置写死成原来角色的 `412px`，现在改成读你自己 `rig.json` 里的 `neckPivot`，换角色脖子不会再拉伸。
- **不自带角色**：这个 fork 不带任何角色模型，只留一个空模型槽，自己放角色进去（见 [public/model/README.md](public/model/README.md)）。原仓库 CC BY-NC-ND 4.0 的美术资源不会在这里被二次分发。

## 来源

本项目是 [LangCore Live2D Studio](https://github.com/Misakago/langcore-live2d-studio)（Misakago）的 fork。原项目是零 SDK 的 WebGL2 Live2D Studio，自带渲染器、Physics3 风格物理、本地 MediaPipe 面捕（ARKit 52 个混合形状，全程本机运算，摄像头画面不会上传）。

## 快速开始

```bash
npm install
npm run dev
```

打开 http://localhost:5173，就是完整版 Studio。

浮窗模式：Windows 上双击 `start-vtuber-window.bat`，或者直接打开：

```
http://localhost:5173/?vtuber=1
```

再加 `&expr=happy` 可以指定开场表情，例如 `?vtuber=1&expr=happy`。可选表情：`default` 默认、`happy` 开心、`focused` 专注、`amused` 俏皮眨眼、`sleepy` 困倦、`shy` 害羞、`surprised` 惊喜、`smug` 得意、`sad` 难受。

想发给朋友玩，部署成公开链接即可，见 [docs/DEPLOY.md](docs/DEPLOY.md)（Cloudflare Workers 免费版）。

## 换成自己的角色

把自己的 `rig.json` 和 `parts/*.png` 图层放进 `public/model/`（见 [public/model/README.md](public/model/README.md)），重启 dev 服务即可。一次只能放一个角色，换角色就换文件夹。

## 开源协议

- **代码：GNU AGPL-3.0**（见 [LICENSE](LICENSE)）。如果你把改过的版本当成网络服务跑起来，AGPL-3.0 要求你向使用者提供对应的源码。
- **本 fork 不含任何角色美术。** 你自己加的美术还是你的，不受代码协议约束。如果你又把上游项目的角色美术加回来，那些美术适用另外的 CC BY-NC-ND 4.0 协议（见 [ASSETS_LICENSE.md](ASSETS_LICENSE.md)）：仅限非商业使用、不可改作、需要署名。
- `public/mediapipe/` 下的文件是 Google 的 MediaPipe，Apache-2.0 协议。
- LangCore / 语核的名称和 logo 属于原作者，本 fork 不拿它们当自己的品牌。
