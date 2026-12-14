# 影刃 · 只狼弹刀重做（长牙 + 9 套只狼弹刀动作 · v145 完整原生版）

<p align="center">
  <img src="icon.png" alt="影刃 · 只狼弹刀重做图标" width="320">
</p>

> **重要提示：创意工坊无法直装本扩展，请在本页下载一键补丁包！**  
> 本扩展需要写入 `scene-assets/chr/c0000*.anibnd.dcx`（9 套只狼方向弹刀动作）、`scene-assets/action/script/c0000.hks`（连弹与方向分支脚本）、`scene-assets/regulation.bin`（连弹特效 `SpEffectParam 9810024`）并替换主程序 `erdtree_tower_preview_v145.dll`。由于启动器创意工坊仅允许往 `plugins/` 目录写入单 DLL 插件，请直接下载下方一键补丁包安装。

> **适配版本**：黄金树爬塔 `2.6.0 正式版`（`v145` / 加载 `erdtree_tower_preview_v145.dll`）｜艾尔登法环本体 `2.6.x / 2.7.0 / 2.7.1 / 2.7.2.0`。  
> **职业基底**：纯原版 7 职业（保留原生死瞳 DeadEye），不捆绑额外职业与 Boss 包，可自由搭配工坊里的「赌徒」「调香师」「弱点侦测 & DPS」等轻量插件使用！

基于 tamikip 的黄金树爬塔（Erdtree Tower）：https://github.com/tamikip/erdtree-tower

---

## 下载完整一键补丁包

👉 [**点击下载 `ErdtreeTower-2.6.0-v145-Shadowblade-Sekiro.zip`**](https://github.com/tyh050828/erdtree-tower-shadowblade-sekiro/releases/download/full-patch-2.6.0-v145/ErdtreeTower-2.6.0-v145-Shadowblade-Sekiro.zip)

---

## 核心重做内容

1. **职业定位与开局配置（仅改原版「影刃」，不影响其他 6 职业）**
   - **开局武器**：改为**双手持长牙**（自动补足双持力量/灵巧需求，移除原有慈悲短剑、长弓与红棘木盾），开局即可打铁拼刀。
   - **武器倾向**：优先偏向刀、短剑、曲剑、钩爪、反手剑、大刀、轻大剑；移除了影刃的旧弓箭余烬池（保留旧存档兼容）。
2. **只狼式「剑势」战斗机制**
   - **精准弹刀 & 连弹**：常驻精准格挡窗口，弹刀成功自动衔接连弹窗口，可连续高频弹反多段连招。
   - **贴身识破**：贴身垫步闪避来袭攻击触发识破，与弹刀共同削减敌人韧性、回复精力并积攒「剑势」（带独立剑势 HUD 显示）。
   - **强化防反与处决**：剑势强化防御反击与处决伤害；处决成功回复生命、精力与专注，并获得 10 秒 +20% 增伤。
3. **9 套只狼方向弹刀动作（楔丸弹刀组）**
   - 完整集成只狼左/右/上方向弹刀及大弹刀动作（`19800..19831 / 19802`），根据来袭方向自动轮播对应弹刀动作，同时完整保留爬塔原有自定义动作（如 `a000_080720`）。

---

## 一键安装与卸载教程

1. **完全关闭《艾尔登法环》与爬塔启动器**，解压 `ErdtreeTower-2.6.0-v145-Shadowblade-Sekiro.zip`。
2. 打开解压后的 `shadowblade-sekiro-2.6.0-v145-patch` 文件夹（推荐整个放到你的爬塔 `2.6.0 正式版` 模组目录下），双击运行 **`一键安装.cmd`**：
   - 自动定位含 `erdtree_tower_preview_v145.dll` 的目录（未定位时按提示拖入路径即可）；
   - 自动将所有将被覆盖的原版文件备份到 `backup-shadowblade-sekiro-orig/`；
   - 自动同步写入 `erdtree_tower_preview_v145.dll`、`scene-assets/` 及无缝联机运行时 `seamless-entry/runtime/scene-assets/`（若存在）。
3. **卸载还原**：关闭游戏后双击 **`一键卸载.cmd`**，即可一键还原全部原版文件并清理新增资源。
4. **注意事项**：
   - 联机游玩时，**房主与全部队友都建议安装同一份补丁**。
   - 使用期间**请勿在启动器中点击「更新」**，否则修改后的主程序 DLL 与 `scene-assets/` 会被官方版本覆盖。

---

## 致谢与许可

- 黄金树爬塔（Erdtree Tower）：https://github.com/tamikip/erdtree-tower（GPL-3.0-or-later）
- 只狼弹刀动作素材参考 Nexus Mods `3027` 与 `RogueRing` 方向弹刀脚本思路。
