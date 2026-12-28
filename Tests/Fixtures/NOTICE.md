# Notice

`openapi.yaml` in this folder is Figma's description of the Figma REST API, copied from
https://github.com/figma/rest-api-spec at commit `af027cd20aca8326a41115e4d15bbdf875158e81` (committed 30 October 2026),
where it stands as `openapi/openapi.yaml`. It was copied on 28 December 2026; it was then still the newest version there.
It is licensed under the MIT License, Copyright (c) 2023 Figma, the text of which is in `LICENSE`, unchanged from that commit.

The file was not changed: it is byte-identical to the one at that commit.

## Profile

The generator reads the description with `profile.json`. It corrects nothing in the description: `x-lists` only names
the calls that give a list `list`, and the other entries choose names of calls, steps and types.
