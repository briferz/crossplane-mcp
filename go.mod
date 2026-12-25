module github.com/briferz/crossplane-mcp

go 1.27.0

// Build/CI toolchain floor, distinct from the `go` directive above: the `go`
// line is the minimum this module asks of consumers, while `toolchain` is what
// actually builds it here. CI and the release jobs resolve Go via setup-go's
// `go-version-file: go.mod`, which installs exactly what THIS line names.
//
// It is a FLOOR, not a pin: a newer local toolchain — or a newer `golang` image
// in the Dockerfile — is used as-is and never downgrades to it. That is why this
// line and the Dockerfile must move TOGETHER. Bumping the image alone ships a
// container built on a toolchain no CI gate ever exercised, while the release
// binaries (also setup-go, also this line) stay on the old one.
//
// Bump when govulncheck reports a stdlib advisory, or to stay current. The move
// to 1.27 was the latter: 1.26.6 was clean when it was made, verified with
// GOTOOLCHAIN=go1.26.6. Advisory-driven history: 1.26.5 (GO-2026-5856); 1.26.6
// (GO-2026-6218 net/url, GO-2026-6090 crypto/tls, GO-2026-5972 encoding/asn1,
// GO-2026-5026 net/http); 1.27.5 (GO-2026-7052
// net/http/internal/http2, GO-2026-7051 and GO-2026-7049 net/http, GO-2026-7038
// encoding/json; also GO-2026-6859 net/http, fixed in 1.27.4).
toolchain go1.27.5

require (
	github.com/modelcontextprotocol/go-sdk v1.9.1
	k8s.io/apimachinery v0.38.0
	k8s.io/client-go v0.38.0
)

require (
	github.com/davecgh/go-spew v1.1.2-0.20180830191138-d8f796af33cc // indirect
	github.com/fxamacker/cbor/v2 v2.9.4 // indirect
	github.com/go-logr/logr v1.4.4 // indirect
	github.com/go-openapi/jsonpointer v1.0.2 // indirect
	github.com/go-openapi/jsonreference v1.0.2 // indirect
	github.com/go-openapi/swag/conv v0.29.2 // indirect
	github.com/go-openapi/swag/jsonutils v0.29.2 // indirect
	github.com/go-openapi/swag/pools v0.29.2 // indirect
	github.com/go-openapi/swag/typeutils v0.29.2 // indirect
	github.com/google/gnostic-models v0.7.1 // indirect
	github.com/google/jsonschema-go v0.4.3 // indirect
	github.com/google/uuid v1.6.0 // indirect
	github.com/munnerz/goautoneg v0.0.0-20191010083416-a7dc8b61c822 // indirect
	github.com/segmentio/asm v1.1.3 // indirect
	github.com/segmentio/encoding v0.5.4 // indirect
	github.com/spf13/pflag v1.0.10 // indirect
	github.com/x448/float16 v0.8.4 // indirect
	github.com/yosida95/uritemplate/v3 v3.0.2 // indirect
	go.yaml.in/yaml/v2 v2.4.4 // indirect
	go.yaml.in/yaml/v3 v3.0.6 // indirect
	golang.org/x/net v0.65.0 // indirect
	golang.org/x/oauth2 v0.37.0 // indirect
	golang.org/x/sync v0.25.0 // indirect
	golang.org/x/sys v0.51.0 // indirect
	golang.org/x/term v0.49.0 // indirect
	golang.org/x/text v0.45.0 // indirect
	golang.org/x/time v0.16.0 // indirect
	google.golang.org/protobuf v1.36.12 // indirect
	gopkg.in/evanphx/json-patch.v4 v4.13.0 // indirect
	gopkg.in/inf.v0 v0.9.1 // indirect
	k8s.io/api v0.38.0 // indirect
	k8s.io/klog/v2 v2.140.0 // indirect
	k8s.io/kube-openapi v0.0.0-20261014044854-ca3452a79603 // indirect
	k8s.io/utils v0.0.0-20260626114624-be93311217bd // indirect
	sigs.k8s.io/json v0.0.0-20250730193827-2d320260d730 // indirect
	sigs.k8s.io/randfill v1.0.0 // indirect
	sigs.k8s.io/structured-merge-diff/v7 v7.0.1 // indirect
	sigs.k8s.io/yaml v1.6.0 // indirect
)
