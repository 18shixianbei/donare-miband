# DONARE 小米手环移植版

将 TyranoScript 制作的 galgame《DONARE》（原作：shino8504）移植到小米手环 Vela 快应用平台。

## 版权声明

已在原作者规定范围内对此作品进行移植，游戏版权要求参考：
https://note.com/shino8504/n/n0f76f35f7a63

**禁止将此移植游戏进行二次配布和售卖。**

## 技术说明

- 目标平台：小米手环 Pro（336×480），最低支持 8 Pro
- 引擎：Xiaomi Vela 快应用（基于 ATRI-miband 改版）
- 剧本：由原 TyranoScript `.ks` 脚本转换，共 7 个主线章节（b001–b005, b010, b011）+ 4 个结局（end1–end4）

### 核心设计

**伪横屏**：不依赖系统横屏，背景/立绘保持竖屏铺满，文字层用 `transform: rotate(90deg)` 旋转，用户侧握手腕时文字为正。

**结局跳转**：剧本中带 `ending` 字段的对话或选项会跳转到指定章节文件：

```json
{ "text": "...", "ending": "end1" }
{ "text": "...", "ending": "end1", "endingName": "END1「DONOR」" }
```

## 目录结构

```
src/
├── manifest.json              包名/版本/权限/路由
├── app.ux                     应用入口
├── pages/
│   ├── index/index.ux         主菜单、设置、实验室、关于、存档选择
│   └── detail/detail.ux       游玩界面（剧情引擎）
└── common/
    ├── b001–b005, b010, b011  主线章节
    ├── end1–end4              四个结局
    └── *.png                  背景、立绘
```

## 构建

需要 `aiot-toolkit`（小米官方 Vela 编译工具）：

```bash
npm i -g aiot-toolkit@2.0.5
sh build.sh           # 开发包
sh build.sh release   # 发布包（需 sign/ 下的证书）
```

注意：`/sdcard` 是 FUSE 文件系统，不支持软链接，编译需在 ext4 分区进行（`build.sh` 已处理）。

## 功能

- 剧情播放、选项分支、四结局
- 存档/读档（2×4 网格，长按删除）
- 侧滑菜单（跳过场景/章节、LOG 已读回顾）
- 实验室：沉浸式阅读、屏幕常亮、重置教程
- 开发者选项：章节跳转
