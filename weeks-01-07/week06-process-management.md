Week 6: Stopping a Runaway Process

# Week 6: Stopping a Runaway Process

## The problem

A runaway process with PID 510 was consuming excessive CPU resources.

## The command and its output

```
ps aux --sort=-%cpu | head -6
Recorded result: PID 510 was using 85.2% CPU.

kill -TERM 510
ps aux | grep 510
Recorded result: PID 510 continued running at 97.5% CPU.

kill -KILL 510
ps aux | grep 510
Recorded result: PID 510 was no longer running.

ps aux | grep "sleep 3600"
Recorded result: PID 511 was still running at 0.0% CPU.
```

## How it works

SIGTERM was attempted first, but the process continued running, requiring the use of SIGKILL. The ps aux output confirmed that the runaway process was terminated and the unrelated background process remained running.

