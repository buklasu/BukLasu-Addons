package main

// Talking to GitHub without ever getting stuck: a question that is not answered
// in a few seconds is asked once more, over IPv4, because some connections have
// an IPv6 road that opens and then stays silent. Downloads may take long, but
// not stand still.

import (
	"context"
	"errors"
	"io"
	"log"
	"net"
	"net/http"
	"strings"
	"sync/atomic"
	"time"
)

var (
	errOffline = errors.New("GitHub nie odpowiada. Sprawdź internet, za minutę spróbuję sam jeszcze raz")

	firstWait  = 6 * time.Second
	secondWait = 12 * time.Second
	stallWait  = 20 * time.Second

	anyRoad  = road("tcp")
	ipv4     = road("tcp4")
	onlyIPv4 atomic.Bool // the first road was silent and this one was not
)

func road(network string) *http.Client {
	d := &net.Dialer{Timeout: 5 * time.Second, KeepAlive: 15 * time.Second}
	return &http.Client{Transport: &http.Transport{
		Proxy:                 http.ProxyFromEnvironment,
		DialContext:           func(ctx context.Context, _, addr string) (net.Conn, error) { return d.DialContext(ctx, network, addr) },
		TLSHandshakeTimeout:   5 * time.Second,
		ResponseHeaderTimeout: 12 * time.Second,
		IdleConnTimeout:       30 * time.Second,
		ForceAttemptHTTP2:     true,
	}}
}

// alive cancels the request when nothing has come for the given time.
type alive struct {
	io.ReadCloser
	timer *time.Timer
	wait  time.Duration
	stop  context.CancelFunc
}

func (b *alive) Read(p []byte) (int, error) {
	n, err := b.ReadCloser.Read(p)
	if n > 0 {
		b.timer.Reset(b.wait)
	}
	return n, err
}

func (b *alive) Close() error {
	b.timer.Stop()
	defer b.stop()
	return b.ReadCloser.Close()
}

func send(c *http.Client, req *http.Request, first, stall time.Duration) (*http.Response, error) {
	ctx, stop := context.WithCancel(req.Context())
	timer := time.AfterFunc(first, stop)
	res, err := c.Do(req.Clone(ctx))
	if err != nil {
		timer.Stop()
		stop()
		return nil, err
	}
	timer.Reset(stall)
	res.Body = &alive{res.Body, timer, stall, stop}
	return res, nil
}

// ask sends the request, and once more over IPv4 when there is no answer.
func ask(req *http.Request) (*http.Response, error) {
	where := strings.SplitN(req.URL.String(), "?", 2)[0]
	if !onlyIPv4.Load() {
		res, err := send(anyRoad, req, firstWait, stallWait)
		if err == nil {
			return res, nil
		}
		log.Println("no answer:", where, err)
		anyRoad.CloseIdleConnections()
	}
	res, err := send(ipv4, req, secondWait, stallWait)
	if err != nil {
		log.Println("no answer over IPv4:", where, err)
		ipv4.CloseIdleConnections()
		onlyIPv4.Store(false)
		return nil, errOffline
	}
	onlyIPv4.Store(true)
	return res, nil
}
