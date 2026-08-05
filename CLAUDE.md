# DriftBottle iOS — CLAUDE.md

## 项目概述

漂流瓶：匿名社交 + 故事接力 iOS App。用户写信扔进大海，陌生人捡到后可以收藏或接力续写。

## Tech Constraints（必须遵守）

- **SwiftUI only** — 禁止 UIKit，除非 SwiftUI 无法完成
- **@Observable** — 禁止 ObservableObject/Published，使用 iOS 17+ Observation framework
- **NavigationStack** — 禁止 NavigationView
- **SwiftData** — 禁止 CoreData，本地持久化用 SwiftData
- **async/await** — 禁止 completion handler，禁止 Combine（除框架内部使用）
- **iOS 17.0+** deployment target，禁止 #available 守卫用于 17 以下系统

## Architecture

```
DriftBottle/
├── DriftBottleApp.swift     # @main, modelContainer
├── Models/
│   ├── Bottle.swift         # @Model, 主实体
│   └── BottleEntry.swift    # @Model, 接力记录
├── ViewModels/
│   ├── OceanViewModel.swift # @Observable
│   └── ComposeViewModel.swift
└── Views/
    ├── MainTabView.swift
    ├── Ocean/               # 大海（主页）
    ├── Bottle/              # 瓶子详情 + 接力
    ├── Compose/             # 写新瓶子
    ├── Collection/          # 私人收藏
    └── Shared/              # Theme 等共享组件
```

## Core Concepts

- **Bottle** — 用户写的消息/故事，匿名
- **BottleEntry** — 接力链中的一条，每个 Bottle 可以有多条接力
- **isInCollection** — 收藏到私人收藏（记忆胶囊功能）
- **anonymousAuthorID** — 格式：`traveler_xxxxxxxx`，每次写新内容随机生成

## Bundle ID

`com.driftbottle.app`，Development Team: NP6K7Y4286（同 shipship）

## 后端（Phase 2）

V1 纯本地（SwiftData）。V2 接 CloudKit 同步，使 iCloud 容器 `iCloud.com.driftbottle.app`。
entitlements 已配置好，只需在 Xcode 中开启 iCloud capability。
