# EUDR GeoJSON Studio

本地离线的 EUDR 地块坐标体检与编辑工具（Windows 桌面版）。按欧盟 EUDR Information System 的 GeoJSON 文件规范逐项检查地块坐标，源码与地图双向联动，数据不离开你的电脑。

> **官网 · 功能演示 · 下载说明 · 常见问题**：[https://eudr-geojson-studio.pages.dev/](https://eudr-geojson-studio.pages.dev/)
>
> 项目持续更新，建议以官网为准。
>
> [GitHub Releases](https://github.com/eudrgeo/eudr-geojson-studio/releases/latest) · [百度网盘下载](https://pan.baidu.com/s/1ao0AxVSEVkP9ouioJtQkOg?pwd=91ta)
>
> 作者的学习笔记站：[EUDR 学习笔记 · eudrgeo.com](https://eudrgeo.com/)（EUDR 法规与 GIS 地块数据实践）

---

EUDR GeoJSON Studio is an offline Windows desktop tool for checking and editing EUDR plot-location GeoJSON files against the official EU rejection rules. Source code and map are linked in both directions. No upload, no account, no telemetry.

## 解决什么问题

欧盟客户根据《欧盟零毁林条例》(EU) 2023/1115 提交尽职调查声明（DDS）时，必须附带地块坐标的 GeoJSON 文件。文件里任何一个坐标格式问题都会导致 DDS 被拒收，而这些问题肉眼几乎看不出来：

- 坐标写成「纬度在前」
- 小数位被截断成 6 位后两个点重合
- 多边形首尾没闭合、带洞、坐标自相交
- `Area` 写成字符串被当成 0
- 生产国代码不是 ISO2、文件超过 25 MB

## 功能

| 功能 | 说明 |
|---|---|
| 官方规则逐条核验 | 16 类常见拒收 + Validation Rules 配额与精度规则，每条给出定位到坐标的中文说明和红 / 黄 / 蓝分级 |
| 源码与地图双向联动 | 在编辑器里改坐标，地图立刻更新；在地图上拖顶点，源码同步改写 |
| 纯本地运行 | 没有账号、没有后台统计、没有任何上报组件。断网时查看、编辑、体检、导入导出照常可用 |
| TXT / CSV 导入 | 粘贴或导入坐标文本自动生成地块，提供 6 套模板 |
| 国内可达的影像底图 | 现在影像、历史影像（年份可选）、森林损失图层 |
| 外发版 / 留痕版 | 一份给欧盟客户（剥离非官方字段），一份自己留档（保留全部字段与原始精度） |

![主界面](shots/main.jpg)

| 体检报告 | 图层面板 |
|---|---|
| ![体检报告](shots/report.png) | ![图层面板](shots/layers.jpg) |

## 延伸阅读

地块坐标和 DDS 提交里踩过的问题，作者写成了系列文章，持续更新：

- **先把文件弄清楚**：[EUDR 地块 GeoJSON 文件知多少（1）](https://mp.weixin.qq.com/s/a5BjWcjwG9d25UqfUHTFGQ) · [文件知多少（2）：点与面、四个必填字段](https://mp.weixin.qq.com/s/DbhKkZ9xjhP1iQENuINgDg) · [坐标系知多少：WGS84 / GCJ-02 / BD-09](https://mp.weixin.qq.com/s/mcWUxFwwizwGo6sLr8vksw)
- **为什么会在地块坐标上被退回**：[先查这 4 种边界错误](https://mp.weixin.qq.com/s/BpL4k3hmkrNvB80rvcRqog) · [3 种几何不能用](https://mp.weixin.qq.com/s/TaE0yL_ZpitLIYxS5ON_FQ) · [6 位小数把地块「挤」变形](https://mp.weixin.qq.com/s/eybWquMN2RwWNTFPdjxj6w) · [GeoJSON 能打开 ≠ EUDR 能用](https://mp.weixin.qq.com/s/_tUqW7CEdj7uL3R2EUhN7w) · [文件加密与 25 MB](https://mp.weixin.qq.com/s/TGaQEXZiH_4RAzbFTS5zBQ)
- **选工具与合规边界**：[常用编辑工具盘点](https://mp.weixin.qq.com/s/aYOA3NJpwRJE5x8exB8Ysg) · [专用地块编辑工具能做什么](https://mp.weixin.qq.com/s/aMWvd3uEp5k9tTEqnl83-Q) · [从录入到体检的完整流程](https://mp.weixin.qq.com/s/bn7sXbwendHNUvQI9517bQ) · [地块数据也需要注意中国法](https://mp.weixin.qq.com/s/1PEjJTGY6RxB33lTfXaNGw)

<img src="shots/wechat-qr.jpg" width="180" alt="微信扫码关注 EUDR GeoJSON Studio">

## 下载与安装

安装包约 110 MB，支持 Windows 10 及以上（64 位）。

- **百度网盘（推荐国内用户）**：[点此打开](https://pan.baidu.com/s/1ao0AxVSEVkP9ouioJtQkOg?pwd=91ta)，提取码 `91ta`。下载得到的是压缩包，先解压
- **GitHub Releases**：[点此打开](https://github.com/eudrgeo/eudr-geojson-studio/releases/latest)，直接是安装程序

1. 双击 `EUDRGeoJSONStudio-x.x.x-setup.exe`，按向导安装。
2. 首次运行安装程序时，Windows 可能提示「已保护你的电脑」。这是因为安装包没有购买代码签名证书，并非检测到风险。点 **更多信息 → 仍要运行** 即可继续。

未授权版本：查看、编辑、体检不限次数，可带水印导出 5 次。授权采用机器码，一次购买绑定一台设备，无需注册账号。授权事宜请联系 1962847099@qq.com。

## 关于数据与隐私

- 工具不在你的电脑之外保存、传输或分析地块数据。
- 打开地图时，工具会向地图服务商请求底图瓦片。请求里只有瓦片编号，不包含你的地块数据。历史影像和森林图层是可选项。
- 断网时查看、编辑、体检、导入导出照常可用，只有影像底图需要联网。
- 地块坐标属于供应链核心数据，本工具建议你在断网环境下使用。

## 常见问题

完整说明见[官网常见问题](https://eudr-geojson-studio.pages.dev/#faq)。

**这个仓库包含源代码吗？**
不包含。本仓库只存放官网页面和安装包发行版。软件采用商业授权，源代码不公开。

**有 Mac 版吗？**
目前只有 Windows 版。有需求可以来信说明。

**「EUDR」是什么意思？**
EU Deforestation Regulation，欧盟零毁林条例。本工具是独立开发的第三方工具，与欧盟委员会及 EUDR 信息系统运营方无关联，「EUDR」仅用于说明适用场景。本工具的检查结果供参考，不能替代欧盟官方系统的判定。

## 许可

© 2026 EUDR GeoJSON Studio。保留所有权利。未经授权，不得对本软件进行反向工程、二次分发或销售。
