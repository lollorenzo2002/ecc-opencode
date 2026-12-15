# ecc-opencode-ecc-mixin

Everything Claude Code (ECC) mixin for the Docker Sandboxes OpenCode workload
(`docker.io/sbx/opencode:1.18.31`), profile full, hooks enabled.

## Files

```
ecc-opencode-ecc-mixin/
├── ecc-opencode-ecc-mixin.yaml      # kit descriptor v3 (kind: mixin)
├── ecc-opencode-ecc-mixin.dockerfile# mixin content recipe (FROM scratch)
├── context.md                       # agent instructions (/usr/share/sandbox/kit/)
├── README.md                        # this file
└── files/
    ├── setup-ecc.sh                 # ECC install: clone, npm install, build:opencode, install.sh
    └── verify-ecc.sh                # final check of ECC files under ~/.config/opencode
```

## 1. Build / register the mixin on the opencode template

From the directory that contains `ecc-opencode-ecc-mixin/`:

```sh
docker buildx build \
  -f ecc-opencode-ecc-mixin/ecc-opencode-ecc-mixin.yaml \
  -t ecc/opencode-ecc-mixin:local \
  ecc-opencode-ecc-mixin/
```

The descriptor declares `com.docker.sandbox/network-policy@1` for
`github.com` and `registry.npmjs.org` (documentation; the build uses the
builder network). No credentials are required — ECC comes from public GitHub.

## 2. Start the sandbox with the mixin

```sh
sbx run opencode --name ecc-opencode-sandbox --kit ./ecc-opencode-ecc-mixin
```

Or using the built image:

```sh
sbx run opencode --name ecc-opencode-sandbox --kit ecc/opencode-ecc-mixin:local
```

The mixin does **not** replace the workload entrypoint, default (non-root)
user, home directory or workspace mount. ECC files land under
`~/.config/opencode` of the sandbox agent user (`/home/agent`), never `/root`.

## 3. Verify ECC is active inside the sandbox

```sh
sbx exec ecc-opencode-sandbox -- verify-ecc.sh
```

Expected output:

```
OK: /home/agent/.config/opencode exists
OK: /home/agent/.config/opencode/agents exists
OK: /home/agent/.config/opencode/hooks exists
OK: /home/agent/.config/opencode/plugins exists
ECC verification PASSED: profile full + hooks active under /home/agent/.config/opencode
```

You can also inspect the ECC directories directly:

```sh
sbx exec ecc-opencode-sandbox -- ls -la /home/agent/.config/opencode/agents /home/agent/.config/opencode/hooks /home/agent/.config/opencode/plugins
```

## Re-running setup

If you need to re-install ECC inside an existing sandbox:

```sh
sbx exec ecc-opencode-sandbox -- setup-ecc.sh
```
