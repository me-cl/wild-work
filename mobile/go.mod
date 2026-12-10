// 独立模块：只为 gomobile bind 服务，不参与桌面构建（根 go.mod 保持 go 1.25）。
//
// 为什么必须独立：gomobile 要求 `golang.org/x/mobile/bind` 出现在**当前模块**的
// 依赖图里，而 x/mobile 的最新版要求 go 1.26 —— 直接把依赖加进根 go.mod 会把整个
// 项目的语言版本抬到 1.26（CI 仍是 Go 1.25），为一条构建链路拖累全部平台。
// 放这里则升级隔离在本模块，桌面端 `go build ./...` 完全不受影响。
module wild-work/mobile

go 1.26.0

require wild-work v0.0.0

require (
	github.com/BurntSushi/toml v1.6.0 // indirect
	github.com/andybalholm/brotli v1.2.0 // indirect
	github.com/bdandy/go-errors v1.2.2 // indirect
	github.com/bdandy/go-socks4 v1.2.3 // indirect
	github.com/bogdanfinn/fhttp v0.6.9 // indirect
	github.com/bogdanfinn/quic-go-utls v1.0.10-utls // indirect
	github.com/bogdanfinn/tls-client v1.16.0 // indirect
	github.com/bogdanfinn/utls v1.7.8-barnius // indirect
	github.com/bogdanfinn/websocket v1.5.6-barnius // indirect
	github.com/cloudflare/circl v1.6.2 // indirect
	github.com/energye/systray v1.0.3 // indirect
	github.com/godbus/dbus/v5 v5.1.0 // indirect
	github.com/klauspost/compress v1.18.2 // indirect
	github.com/quic-go/qpack v0.6.0 // indirect
	github.com/refraction-networking/utls v1.8.2 // indirect
	github.com/tam7t/hpkp v0.0.0-20160821193359-2b70b4024ed5 // indirect
	golang.org/x/crypto v0.58.0 // indirect
	golang.org/x/image v0.47.0 // indirect
	golang.org/x/mobile v0.0.0-20261011034528-197770444867 // indirect
	golang.org/x/mod v0.42.0 // indirect
	golang.org/x/net v0.61.0 // indirect
	golang.org/x/sync v0.24.0 // indirect
	golang.org/x/sys v0.49.0 // indirect
	golang.org/x/text v0.43.0 // indirect
	golang.org/x/tools v0.52.0 // indirect
)

replace wild-work => ../

tool golang.org/x/mobile/cmd/gobind
