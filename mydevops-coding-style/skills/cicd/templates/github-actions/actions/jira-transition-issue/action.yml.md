# Template: github-actions/actions/jira-transition-issue/action.yml

Example file to imitate. It is reference text and the plugin does not run it.

```
name: jira-transition-issue
description: Best-effort transition of a Jira issue to a target status by name — GitHub Actions equivalent of utils.safeTransitionJiraIssue()
# Matches by the target status's name rather than the transition's own label,
# since transition labels drawn in the workflow diagram aren't guaranteed to
# be set to anything meaningful. Never fails the caller job — a Jira-side
# hiccup here must never fail an otherwise-successful (or already-failed) stage.
inputs:
  issue_key:
    required: true
  target_status:
    required: true
  jira_base_url:
    required: true
  jira_email:
    required: true
  jira_api_token:
    required: true
runs:
  using: composite
  steps:
    - shell: bash
      env:
        ISSUE_KEY: ${{ inputs.issue_key }}
        TARGET_STATUS: ${{ inputs.target_status }}
        JIRA_BASE_URL: ${{ inputs.jira_base_url }}
        JIRA_EMAIL: ${{ inputs.jira_email }}
        JIRA_API_TOKEN: ${{ inputs.jira_api_token }}
      run: |
        current=$(curl -sf -u "$JIRA_EMAIL:$JIRA_API_TOKEN" \
          -H "Accept: application/json" \
          "$JIRA_BASE_URL/rest/api/3/issue/${ISSUE_KEY}?fields=status" \
          | jq -r '.fields.status.name') || {
            echo "Warning: could not fetch ${ISSUE_KEY} to check its current status"
            exit 0
          }

        if [ "$current" == "$TARGET_STATUS" ]; then
          echo "${ISSUE_KEY} is already at '${TARGET_STATUS}' — nothing to do"
          exit 0
        fi

        transition_id=$(curl -sf -u "$JIRA_EMAIL:$JIRA_API_TOKEN" \
          -H "Accept: application/json" \
          "$JIRA_BASE_URL/rest/api/3/issue/${ISSUE_KEY}/transitions" \
          | jq -r --arg target "$TARGET_STATUS" '.transitions[] | select(.to.name == $target) | .id' | head -n1)

        if [ -z "$transition_id" ]; then
          echo "Warning: no available transition to status '${TARGET_STATUS}' for ${ISSUE_KEY}"
          exit 0
        fi

        curl -sf -u "$JIRA_EMAIL:$JIRA_API_TOKEN" \
          -X POST -H "Content-Type: application/json" \
          --data "$(jq -n --arg id "$transition_id" '{transition: {id: $id}}')" \
          "$JIRA_BASE_URL/rest/api/3/issue/${ISSUE_KEY}/transitions" \
          || echo "Warning: failed to transition ${ISSUE_KEY} to '${TARGET_STATUS}'"
```
