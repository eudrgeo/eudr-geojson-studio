# EUDR GeoJSON Studio

An offline Windows desktop tool for checking and editing EUDR plot-location GeoJSON files. It validates coordinates against the official EU rejection rules, links source code and map in both directions, and never uploads your data.

> **Website (Chinese) · Features · Download · FAQ**: [https://eudr-geojson-studio.pages.dev/](https://eudr-geojson-studio.pages.dev/)
>
> [Download (Baidu Netdisk, for mainland China)](https://pan.baidu.com/s/1ao0AxVSEVkP9ouioJtQkOg?pwd=91ta) (code `91ta`) · [GitHub Releases](https://github.com/eudrgeo/eudr-geojson-studio/releases/latest)
>
> Author's learning notes: [EUDR Learning Notes · eudrgeo.com](https://eudrgeo.com/) (EUDR regulations and GIS plot-data practice)

## The problem

When an operator submits a Due Diligence Statement (DDS) under the EU Deforestation Regulation (EU) 2023/1115, the GeoJSON file of plot locations must follow a strict format. A single coordinate error gets the whole DDS rejected, and these errors are nearly invisible to the eye:

- Latitude and longitude swapped
- Coordinates truncated to 6 decimals collapsing onto each other
- Polygons that are not closed, have holes, or self-intersect
- `Area` written as a string and read as 0
- Country code that is not ISO2, or a file over 25 MB

## Features

| Feature | Details |
|---|---|
| Official rules, checked one by one | The 16 common rejection reasons plus Validation Rules quotas and precision rules, each reported in plain language and graded red / yellow / blue |
| Two-way code and map link | Edit a coordinate in the editor and the map updates instantly; drag a vertex on the map and the source updates |
| Runs locally | No account, no usage analytics, no reporting of any kind. Viewing, editing, checking, importing and exporting all work offline |
| TXT / CSV import | Paste or import coordinate text to generate plots, with 6 templates |
| Imagery reachable from mainland China | Current imagery, historical imagery with selectable years, forest-loss layers |
| Customer copy / archive copy | One file for the EU customer (non-official fields stripped), one for your own records (all fields kept) |

![Main window](shots/main.jpg)

| Validation report | Layer panel |
|---|---|
| ![Validation report](shots/report.png) | ![Layer panel](shots/layers.jpg) |

## Further reading

The author writes up the plot-coordinate and DDS submission problems in a series of articles (in Chinese, continuously updated):

- **Understanding the file**: [GeoJSON basics (1)](https://mp.weixin.qq.com/s/a5BjWcjwG9d25UqfUHTFGQ) · [Points, polygons and the four required fields](https://mp.weixin.qq.com/s/DbhKkZ9xjhP1iQENuINgDg) · [WGS84 / GCJ-02 / BD-09](https://mp.weixin.qq.com/s/mcWUxFwwizwGo6sLr8vksw)
- **Why plots get rejected**: [four boundary errors](https://mp.weixin.qq.com/s/BpL4k3hmkrNvB80rvcRqog) · [three geometry types you cannot use](https://mp.weixin.qq.com/s/TaE0yL_ZpitLIYxS5ON_FQ) · [6 decimals squeezing a plot out of shape](https://mp.weixin.qq.com/s/eybWquMN2RwWNTFPdjxj6w) · [opens fine ≠ valid for EUDR](https://mp.weixin.qq.com/s/_tUqW7CEdj7uL3R2EUhN7w) · [password protection and the 25 MB limit](https://mp.weixin.qq.com/s/TGaQEXZiH_4RAzbFTS5zBQ)
- **Tools and compliance**: [editing tools compared](https://mp.weixin.qq.com/s/aYOA3NJpwRJE5x8exB8Ysg) · [what this tool does](https://mp.weixin.qq.com/s/aMWvd3uEp5k9tTEqnl83-Q) · [from data entry to validation](https://mp.weixin.qq.com/s/bn7sXbwendHNUvQI9517bQ) · [plot data and Chinese data law](https://mp.weixin.qq.com/s/1PEjJTGY6RxB33lTfXaNGw)

<img src="shots/wechat-qr.jpg" width="180" alt="WeChat QR code for EUDR GeoJSON Studio">

## Install

Download the archive, extract it, run the `EUDRGeoJSONStudio-x.x.x-setup.exe` installer and follow the wizard. Windows may show "Windows protected your PC" on first run because the installer is not code-signed. Click **More info → Run anyway**.

Unlicensed copies can view, edit and check without limit and export 5 times with a watermark. Licensing is per machine code, one purchase per device, no account required. Contact 1962847099@qq.com.

## Privacy

- Plot data is never stored, transmitted or analysed outside your computer.
- Opening the map requests base-map tiles from the map provider (Esri, Global Forest Watch). The requests contain tile coordinates only, never your plot data.
- Offline, everything works except the background imagery.

## FAQ

**Does this repository contain the source code?**
No. It holds only the website pages and the release downloads. The software is commercially licensed and the source is not published.

**Is there a Mac version?**
Not at the moment. Write to us if you need one.

**What does "EUDR" mean?**
EU Deforestation Regulation. This is an independent third-party tool, not affiliated with the European Commission or the EUDR Information System operator. Check results are for reference and do not replace the official system's decision.

## License

© 2026 EUDR GeoJSON Studio. All rights reserved. Reverse engineering, redistribution and resale of this software are not permitted without a licence.
