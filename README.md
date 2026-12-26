# mem0-api

Use this package when a program stores and searches an agent's memories through the Mem0 Platform API.

This package is independent of Mem0: it is not made, checked or endorsed by the company.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

The API description `Tests/Fixtures/openapi.json` keeps its vendor's licence, Apache 2.0 (`Tests/Fixtures/openapi.LICENSE`, with `Tests/Fixtures/NOTICE.md`). Our AGPL and commercial licence cover only what we add.

## Install

- `.package(url: "https://github.com/rule-interfaces/mem0-api", branch: "main")`
- `.product(name: "Mem0", package: "mem0-api")`
- `.product(name: "Mem0 HTTP Client", package: "mem0-api")`
- `.product(name: "Mem0 Test Support", package: "mem0-api")`

## Products

- `Mem0` (library)
- `Mem0 HTTP Client` (library)
- `Mem0 Test Support` (library)

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## The description

`Sources/Mem0/Generated` and `Sources/Mem0 Types/Generated` are written from Mem0's own OpenAPI description, 68 operations, kept at `Tests/Fixtures/openapi.json`: [docs/openapi.json of mem0ai/mem0](https://github.com/mem0ai/mem0/blob/01e71093f862b7a76d83384433f7be3a955da06e/docs/openapi.json), commit `01e71093f862`, read on 25 December 2026. It is Apache 2.0; the licence is kept beside it at `Tests/Fixtures/openapi.LICENSE`.

`swift run --traits Generator "Mem0 Generator" generate` writes it again, and `... coverage` lists what is missing.
