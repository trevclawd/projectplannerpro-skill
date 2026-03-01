#!/bin/bash
# Project Planner Pro Skill Repository Setup
# Run this script on your host machine

REPO_NAME="projectplannerpro-skill"
ORG_NAME="clawdbot"

# Create GitHub repository using GitHub API
curl -X POST -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/orgs/$ORG_NAME/repos \
  -d '{
    "name": "'$REPO_NAME'",
    "description": "Project Planner Pro skill for Clawdbot - access credentials, API configuration, and daily report commands",
    "private": false,
    "has_issues": false,
    "has_projects": false,
    "has_wiki": false
  }'

echo "Repository created! Add your GitHub Personal Access Token to script and run:"
echo "git remote add origin https://github.com/$ORG_NAME/$REPO_NAME.git"
echo "git branch -M main"
echo "git push -u origin main"