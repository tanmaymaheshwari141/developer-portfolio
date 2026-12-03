
# API Interaction Summary

## 1. What is a REST API?

A REST API is a way for two applications to communicate with each other over the internet. It allows applications to send requests and receive data using HTTP methods.

## 2. HTTP Status Codes

- 200 OK: The request was successful and the server returned the requested data.
- 404 Not Found: The requested resource could not be found on the server.

## 3. jq Filter Used

Command:

cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

Explanation:

- name: Extracts the GitHub user's name.
- repos: Extracts the number of public repositories.
- followers: Extracts the number of followers.
- joined: Extracts the account creation date.

## 4. JSONPlaceholder API

JSONPlaceholder is a free testing API that provides sample data in JSON format.

The posts endpoint provides sample posts that can be used for API testing.
