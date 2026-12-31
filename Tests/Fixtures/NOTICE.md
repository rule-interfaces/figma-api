# Notice

`openapi.yaml` in this folder is Figma's description of the Figma REST API, copied unchanged from
https://github.com/figma/rest-api-spec, where its path on `main` is `openapi/openapi.yaml`. The weekly update (`.github/workflows/update.yml`) copies it again,
from the address in `source.json`, so the history of the file says when each copy was made.
It is licensed under the MIT License, Copyright (c) 2023 Figma, the text of which is in `LICENSE`, unchanged from
`LICENSE` there; the update stops when that text changes.

The file was not changed by us.

## Profile

The generator reads the description with `profile.json`. It corrects nothing in the description: `x-lists` only names
the calls that give a list `list`, and the other entries choose names of calls, steps and types.
