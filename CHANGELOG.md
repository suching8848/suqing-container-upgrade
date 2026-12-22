# 更新记录

## 1.1.0-rc.2+b42.23.0.catalog.20261222 · 2026-12-23

普通升级新增 36 个随身容器，共 270 个。支持少前 2 夏安偶像斜挎痛包等 3 款背包、15 款露营背包、16 款 TorontoCase 箱子、游牧保冷箱和 nan17 胸挂。夏安从强化Ⅲ开始。保留高于目标的原有属性。

Adds 36 portable containers for 270 ordinary upgrades. Includes three GFL2 bags, 15 camping packs, 16 TorontoCase cases, the Nomad cooler and the nan17 rig. The Cheyanne satchel starts at tier III. Existing higher stats are preserved.

## 1.1.0-rc.1 · 2026-11-24

猫猫的帆布背包与归来之地大背包恢复 EX 超级升级。已做的普通升级可从原配方还原并领取既有返料，之后再做 EX。归来之地前后腰包继续使用普通升级。

MaoMao's Canvas Backpack and HavenFall's large backpacks use EX upgrades. Restore any existing ordinary upgrade through its original recipe and collect the existing refund before applying EX. HavenFall waist packs still use ordinary upgrades.

## 1.1.0-rc.1 · 2026-11-17

新增普通路线覆盖本轮核实的非传奇随身容器，沿用已有物品 ID、五档记录和还原返料规则。高原生容量容器只提供有实际收益的减重档位。已有非传奇 EX 物品先在 EX 还原，传奇系列由 EX 1.0.0-rc.3 支持。B42.22.2 单人离线验证，游玩待验。

Adds the audited non-Legendary portable containers to the ordinary route while retaining existing item IDs, records, and restoration refunds. High-native-capacity containers receive only weight-reduction tiers that improve the item. Restore previously upgraded non-Legendary EX instances through EX first. Legendary containers use EX 1.0.0-rc.3. Offline checks target B42.22.2 single-player, with gameplay pending.

## 1.0.3 未发布候选 / Unpublished candidate — 2026-11-06

- 内置返鲜餐盒精确ID的普通五档及还原；173项支持、192项登记，无独立餐盒适配器。
- 保留此前172项及穿戴映射、原成本/技能/账本/实付50%返料、餐盒过滤/尺寸/返鲜状态和实例基线。来源模组仍可选。
- 旧WearableCompat普通门禁与独立HavenFall EX职责分别保留；旧补丁保持。个人普通1.0.3已于11月6日部署，配套餐盒当前rc.5。
- 本地已部署、公开未发布；本次修订过时状态与双语介绍，重建保留既有工坊ID的候选，不改玩法或个人环境。完整新增适配/保存重进仍待专项验收。

Adds built-in ordinary five-tier/restoration support for the exact freshness lunchbox ID, yielding 173 supported and 192 classified entries. Preserves prior scope, transaction/restoration rules, item restrictions and freshness state. Optional providers remain optional. The old WearableCompat ordinary gate and independent EX responsibilities remain separate. The ordinary 1.0.3 candidate is installed locally with lunchbox rc.5 but remains unpublished. This preparation corrects stale status, shortens bilingual copy and freezes the existing Workshop ID without changing gameplay or personal setup. Complete acceptance of additions and save/reload remains pending.


## 1.0.1 文案与发布资料更新 / Documentation and listing update — 2026-11-01

补充完整英文README，中英双语标题、工坊介绍与包内使用说明，以及测试、发布、素材的等价英语说明。
加入作者当前单人档合集及完整列表链接；作者确认该合集在自己的B42.21单人档游玩正常。
保留玩法版本1.0.1；本轮不改Lua、配方、registry、生成表、图片、Mod ID或依赖。
Added a complete English README, bilingual titles, Workshop and packaged instructions, and equivalent English testing, publishing and asset notes.
Linked the author's current collection and full mod list. The author reports normal play with this current collection in their own B42.21 single-player save.
Gameplay stays at v1.0.1. This round changes no Lua, recipes, registry, generated tables, artwork, Mod ID or dependencies.


## 1.0.1 · 2026-11-01

- 将既有独立兼容补丁的四项普通容器适配纳入公开包：针剂盒、生化胸挂、HavenFall 前后腰包。支持范围由 168 增至 172 个 ID（原版 84、模组 88），完整登记 191 项。
- 保留针剂盒原过滤及最大物品尺寸、腰包换位保护；新增物品沿用 `mod_container` profile，兼容已有有效强化记录。
- 保持原材料、裁缝需求、付款账本和 50% 还原返料；不包含独立 EX 超级升级。
- 同步生成白名单、六个配方、适配表、发布介绍和版本号；修正包内过时的未发布说明。
- 本次未启动游戏验收；新增项的离线验证与真实玩法验证分开。

## 1.0.0 · 2026-10-21

- 整理首次公开 GitHub 版本，新增专用头像、Ⅰ至Ⅴ配方图标、还原图标与封面。
- 延续 0.2.2 的强化、还原、真实付款账本及成功还原返还 50% 材料机制。
- 支持 168 个明确物品 ID，保留 1 项旧记录还原和 18 项明确排除。
- 保留适配的原生换位、尺寸转换、收纳限制、浣熊市沙盒容量与特性算法。
- 提供公开安装、测试范围、适配维护和素材权属说明。

维护者已确认 v1.0.0 在个人 Build 42.21 单人环境中使用正常。代表项实测与离线回归不等于全部 168 项逐件实测。多人和专服未验证，当前仅开放单人；本版不含 EX，尚未发布 Steam 创意工坊版本。
