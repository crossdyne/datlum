package main

import (
    "log"
    "datlum/agents/host"
)

func main() {
    agent, err := host.NewAgent(host.Config{
        CollectMetrics: true,
        CollectLogs:    true,
        CollectDocker:  true,
    })
    if err != nil {
        log.Fatal(err)
    }

    log.Println("Agent started...")
    agent.Run()
}