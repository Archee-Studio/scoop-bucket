# scoop-bucket

What `scoop install archee/...` reads on Windows.

We build the agents that build the machines that build the world, so that more people get to build and more places get the pump. Its part: the tools come to the person, in one line and without an admin password.

| Path | Holds |
| --- | --- |
| `bucket` | one file for each tool, such as `archee-arc.json` |
| `.github/workflows/update.yml` | the tools it looks after, and when it looks |
| `.github/workflows/tool.yml` | takes one file from the newest release, installs it on a real Windows, and saves it only if the tool works |
| `.github/try` | what has to work before a tool is saved, one script for each |

- Releases write the files in `bucket`. To change one, change the release that writes it.
- A pull request from one of us runs nothing here. `gh workflow run update --ref BRANCH` tries it first, and saves to that branch.
- A file names one version, and the checksum of what it downloads.
- `update` runs every six hours. After a release, start it by hand: `gh workflow run update -R Archee-Studio/scoop-bucket`.
- GitHub stops the timer when nothing changes here for 60 days. Starting `update` by hand still works, and the Actions page turns the timer back on.
- Add a tool to the README only when its repository is public.
- Commits and pull request titles read `type(scope): what changed`.
- Commits, pull requests and issues credit people only.

## Around it

| Repository | How it connects |
| --- | --- |
| [arc](https://github.com/Archee-Studio/arc) | writes `archee-arc.json` in each release |
| [anticook](https://github.com/Archee-Studio/anticook) | writes `anticook.json` in each release |
| [cadaver](https://github.com/Archee-Studio/cadaver) | writes `cadaver.json` with its Windows ZIP |
| [homebrew-tap](https://github.com/Archee-Studio/homebrew-tap) | the same for Mac and Linux |
