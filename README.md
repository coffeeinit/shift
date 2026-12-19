# shift

Self-healing large-file transfer for local and remote hosts.
Parallel streams, integrity hashes, throttling, and restart
recovery over ssh-based transports.

## Parts

- `bin/shiftc` — client. Main user command.
- `bin/shift-mgr` — manager. Tracks transfer state.
- `bin/shift-aux` — helper. Find, sum, fish, escape commands.
- `etc/shiftrc.example` — manager config sample.

## Install

Target runtime: Perl 5.44.
Code uses the Perl 5.36 feature bundle.
It also runs on Perl 5.38 for tests.

```bash
cpanm --installdeps .
install -m 755 bin/shiftc bin/shift-mgr bin/shift-aux /usr/local/bin/
mkdir -p ~/.shift
cp etc/shiftrc.example ~/.shiftrc
```

Edit `~/.shiftrc` before first use.
Set `user_dir` to a real path.

## Use

```bash
shiftc -h
shiftc --wait /data/big.tar host:/data/
shiftc -r --wait /data/dir/ host:/data/dir/
shiftc --status
```

## Test

```bash
prove -l t/
```

## Origin

Fork of Shift by NASA (United States Government).
License: NASA Open Source Agreement 1.3. See `LICENSE`.
CoffeeInit changes sit in `NOTICE.md`.
