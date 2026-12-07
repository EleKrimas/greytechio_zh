# greytechio_zh

Gregtorio Continued 与 ME Network 的简体中文汉化模组（Factorio 2.1）。

## 安装

下载发行版 zip，放入 `mods` 目录。需先安装：

- [Gregtorio Continued](https://mods.factorio.com/mod/gregtorio-continued) >= 0.5.17
- [ME Network](https://mods.factorio.com/mod/me-network) >= 0.7.8

游戏语言设为简体中文即可生效。

## 覆盖范围

14140 个键，三个文件：

| 文件 | 键数 | 内容 |
|---|---:|---|
| `fork.cfg` | 10169 | 实体/物品/配方/科技/设置/提示 |
| `locale.cfg` | 2553 | 配方/物品/流体/实体/科技 |
| `me-network.cfg` | 1418 | ME 网络 GUI/设置/终端 |

## 译法

- 术语与材料名对齐 [GTNH 汉化](https://github.com/Kiwi233/Translation-of-GTNH)，如 Ruridit=钌铱合金、Naquadria=超能硅岩。
- 电压等级用英文缩写（LV/MV/HV/EV/IV/LuV/ZPM/UV/UHV/UEV/UIV/UMV/UXV/MAX）。
- 材料各形态统一按锭名（无尽锭 → 无尽板/齿轮/环）。
- 占位符、颜色标记、换行符原样保留。

## 已知限制

以下文本硬编码在原模组 Lua 中，纯汉化模组无法覆盖，需上游改用 locale key：

- Gregtorio `data-final-fixes.lua`：删除配方的原因说明
- ME Network：2 处 `game.print` 消息

## 许可

本地化文件遵循原模组许可。Gregtorio Continued 与 ME Network 版权归 Damien Reave、rykon_ 所有。
