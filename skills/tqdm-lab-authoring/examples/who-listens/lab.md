---
kind: Lab
slug: tqdm-find-who-listens
title: "Find who listens on a port"
description: "Find the process behind an open port with ss, then stop it."
topics: [linux, networking]
mode: lesson
ttl: 30m

network:
  egress: []

machines:
  - name: box
    image: base:6.1.167
    resources: {cpus: 1, mem: 512MiB}

tasks:
  find-pid:
    machine: box
    auto: 3s
    timeout: 4
    script: |
      pid=$(ss -ltnpH 'sport = :8080' | grep -o 'pid=[0-9]*' | cut -d= -f2)
      [ -n "$pid" ]
      [ "$(tr -d '[:space:]' < /home/student/pid.txt)" = "$pid" ]
  stop-it:
    machine: box
    auto: 3s
    timeout: 4
    script: |
      test -s /home/student/pid.txt
      if ss -ltnH 'sport = :8080' | grep -q .; then exit 1; fi
---

# Find who listens on a port

Something on **box** answers on port 8080. Find the process behind it, then
stop it.

::task{id="find-pid" title="Find the process on port 8080" passes_when="/home/student/pid.txt holds the PID listening on 8080"}
In the [box terminal](tab:box), list listening TCP sockets with their
processes and write the PID of the one on port 8080 to `pid.txt`:

```sh
# every listening TCP socket, with the process that owns it
sudo ss -ltnp
# write the PID you found
echo <pid> > /home/student/pid.txt
```

::hint
On [box](tab:box):

```sh
# the pid= field of the socket on :8080, written to the file
sudo ss -ltnpH 'sport = :8080' | grep -o 'pid=[0-9]*' | cut -d= -f2 > /home/student/pid.txt
```
::
::

::task{id="stop-it" title="Stop it" passes_when="nothing listens on port 8080"}
Stop the process whose PID you found:

```sh
# end the process by its PID
sudo kill $(cat /home/student/pid.txt)
```

::hint
On [box](tab:box):

```sh
# kill the PID from the file, then confirm the port is closed
sudo kill $(cat /home/student/pid.txt)
ss -ltn 'sport = :8080'
```
::
::
