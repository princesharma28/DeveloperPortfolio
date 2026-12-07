#!/usr/bin/env python3
"""Fetch public GitHub and JSONPlaceholder API data for the capstone."""

from __future__ import annotations

import json
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

ROOT = Path(__file__).resolve().parent
HEADERS = {"User-Agent": "DeveloperPortfolio-Capstone"}


def fetch_json(url: str):
    request = Request(url, headers=HEADERS)
    with urlopen(request, timeout=20) as response:
        payload = json.loads(response.read().decode("utf-8"))
        print(f"GET {url}: HTTP {response.status}")
        return payload


def main() -> None:
    username = "princesharma28"
    try:
        profile = fetch_json(f"https://api.github.com/users/{username}")
        (ROOT / "github_profile.json").write_text(
            json.dumps(profile, indent=2) + "\n", encoding="utf-8"
        )
        fields = {
            "name": profile.get("name"),
            "repos": profile.get("public_repos"),
            "followers": profile.get("followers"),
            "joined": profile.get("created_at"),
        }
        print(json.dumps(fields, indent=2))

        posts = fetch_json("https://jsonplaceholder.typicode.com/posts")
        (ROOT / "sample_posts.json").write_text(
            json.dumps(posts, indent=2) + "\n", encoding="utf-8"
        )
        print(f"JSONPlaceholder post count: {len(posts)}")
    except (HTTPError, URLError, TimeoutError, json.JSONDecodeError) as error:
        print(f"API request failed: {error}")
        raise SystemExit(1) from error


if __name__ == "__main__":
    main()
