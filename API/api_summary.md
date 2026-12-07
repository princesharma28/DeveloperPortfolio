# Q3 — API Interaction Summary

## What is a REST API?

A REST API lets one program request or change resources on another service using standard HTTP methods and URLs. The service returns a response—often JSON—which a client can parse and use.

## HTTP status codes

- **200 OK** means the request succeeded. The GitHub profile and JSONPlaceholder posts endpoints returned successful responses when these files were fetched.
- **404 Not Found** means the server could not find the requested resource at that URL. A deliberately nonexistent GitHub username returned 404 during the check.

## jq filter

```jq
{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}
```

The outer braces build a new JSON object. Each label before `:` is an output key, and each dotted field selects the corresponding value from the GitHub profile response.

The saved responses were fetched on 7 December 2026. `API/response_check.txt` records the successful status codes and the JSONPlaceholder post count.

## Reproduce the terminal demo

Run the commands in `API/README.md` on Linux with `curl` and `jq` installed. Save the extracted field output and post count in the terminal screenshot before the live presentation.
