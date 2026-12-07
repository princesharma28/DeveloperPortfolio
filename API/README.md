# API files

- `github_profile.json` — public GitHub profile response for `princesharma28`.
- `sample_posts.json` — public JSONPlaceholder posts response.
- `response_check.txt` — status codes and extracted values observed while preparing the files.
- `api_client.py` — Python standard-library client that fetches and saves both JSON responses.
- `api_summary.md` — REST API, HTTP status, and jq notes.

To refresh the saved data with Python, run `python3 API/api_client.py` from the repository root. For the live curl/jq demonstration required by the lab, install `curl` and `jq`, then run:

```bash
curl -sS https://api.github.com/users/princesharma28 > API/github_profile.json
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
curl -sS https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
jq length API/sample_posts.json
```

Capture the real terminal output in `Screenshots/api_demo.png`.
