export GOWORK := off

.PHONY: test vet fmt generate vuln check

test:
	go test ./...

vet:
	go vet ./...

fmt:
	gofmt -w .

vuln:
	go run golang.org/x/vuln/cmd/govulncheck@v1.6.0 ./...

