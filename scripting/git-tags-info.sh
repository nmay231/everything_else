# List all tags with their TAG hash
git show-ref --tags
# List all tags AND a copy (followed by '^{}') to indicate their COMMIT hash that the tag points to
# NOTE: only matters for annotated tags (e.g. those created with `-a`)
git show-ref --tags -d

# List tags with date and commit message
git log --tags --no-walk --date=iso-local --pretty='%C(auto)%h %cd%d %s'

# Set the committer date of the tag object (as opposed to the author date, e.g. GIT_AUTHOR_DATE)
GIT_COMMITTER_DATE='2026-01-31T00:00:00' git tag -a my_tag_v1.0.0

# sources: 
# - https://stackoverflow.com/questions/8796522/git-tag-list-display-commit-sha1-hashes
# - `man git-tag`
