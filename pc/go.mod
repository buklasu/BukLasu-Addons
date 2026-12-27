module buklasu-addons

go 1.26.0

require (
	github.com/jchv/go-webview2 v0.0.0
	golang.org/x/sys v0.0.0
)

require github.com/jchv/go-winloader v0.0.0 // indirect

replace (
	github.com/jchv/go-webview2 => ./third/go-webview2
	github.com/jchv/go-winloader => ./third/go-winloader
	golang.org/x/sys => ./third/sys
)
