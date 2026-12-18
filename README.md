# greytechio_zh

Gregtorio Continued 与 ME Network 的简体中文汉化模组（Factorio 2.1）。
基于 GT 0.5.20 和 ME 0.7.11 版本制作

## 安装

下载发行版 zip，放入 `mods` 目录。需先安装：

- [Gregtorio Continued](https://mods.factorio.com/mod/gregtorio-continued) >= 0.5.20
- [ME Network](https://mods.factorio.com/mod/me-network) >= 0.7.11

游戏语言设为简体中文即可生效。

## 覆盖范围

14288 个键，三个文件：

| 文件 | 键数 | 内容 |
|---|---:|---|
| `fork.cfg` | 10298 | 实体/物品/配方/科技/设置/提示 |
| `locale.cfg` | 2553 | 配方/物品/流体/实体/科技 |
| `me-network.cfg` | 1437 | ME 网络 GUI/设置/终端 |

## 译法

- 术语与材料名对齐 [GTNH 汉化](https://github.com/Kiwi233/Translation-of-GTNH)，如 Ruridit=钌铱合金、Naquadria=超能硅岩。
- 电压等级用英文缩写（LV/MV/HV/EV/IV/LuV/ZPM/UV/UHV/UEV/UIV/UMV/UXV/MAX）。
- 材料各形态统一按锭名（无尽锭 → 无尽板/齿轮/环）。
- 占位符、颜色标记、换行符原样保留。


## 许可

本地化文件遵循原模组许可。Gregtorio Continued 与 ME Network 版权归 Damien Reave、rykon_ 所有。


## 本工作区构建说明

本目录为从 GitHub 恢复后核对上游 0.5.20 / 0.7.11 得到的构建。三份 locale 按最新英文源检查键完整，但仍有英文机器族标签和占位符值，以及部分复杂材料专名需要人工润色；覆盖统计不等同于全人工审校。
