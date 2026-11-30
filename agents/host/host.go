package host

import (
    "fmt"
    "runtime"
    "time"
)

type Config struct {
    CollectMetrics bool
    CollectLogs    bool
    CollectDocker  bool
}

type Agent struct {
    config Config
    os     string
}

func NewAgent(cfg Config) (*Agent, error) {
    return &Agent{
        config: cfg,
        os:     runtime.GOOS,
    }, nil
}

func (a *Agent) Run() {
    fmt.Printf("Agent running on %s\n", a.os)

    for {
        a.collectMetrics()
        time.Sleep(5 * time.Second)
    }
}

func (a *Agent) collectMetrics() {
    fmt.Printf("[%s] Collecting metrics...\n", time.Now().Format("15:04:05"))
}