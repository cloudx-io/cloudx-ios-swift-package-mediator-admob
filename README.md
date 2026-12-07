# CloudX AdMob mediator Swift package

This repository distributes the AdMob mediator for CloudX Orchestrator on iOS.
Orchestrator is available on request: contact your CloudX account manager.

## Requirements

- iOS 13 or later
- Xcode 16 or later
- CloudX Core 3.14.0 or later

## Installation

Add this package in Xcode:

```text
https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-admob.git
```

Select an exact package version from the compatibility table. Add the
`CloudXAdMobMediator` product to the app target.

Add `-ObjC` to the app target's **Other Linker Flags**. The package uses this
flag to retain the CloudX registration code.

| Package version | CloudX AdMob mediator | Google Mobile Ads SDK |
| --- | --- | --- |
| `13130000.0.0` | `13.13.0.0` | `13.13.0` |

The package installs CloudX Core and Google Mobile Ads SDK `13.13.0`. Initialize CloudX as the CloudX iOS documentation describes. The mediator registers when the application loads.

## Versioning

CloudX AdMob mediator versions have 4 components. Swift package versions use three. The package tag joins the mediator components into the major number. For example, mediator `13.13.0.0` uses package version `13130000.0.0`.

## License

The CloudX AdMob mediator uses the Business Source License 1.1. See [LICENSE](LICENSE).
