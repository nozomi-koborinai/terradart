// Checks that a PR title is a Conventional Commit, syncs the type label it
// names, and clears `triage`. Shared by the `type` and `backfill` jobs in
// `.github/workflows/pr-labeler.yml`; only `type` fails on a bad title.

const TITLE_TYPES = [
  'feat',
  'fix',
  'docs',
  'chore',
  'test',
  'ci',
  'refactor',
  'perf',
  'regen',
];

const TITLE_FORMAT = new RegExp(
  `^(${TITLE_TYPES.join('|')})(\\([^()\\s][^()]*\\))?!?: \\S.*(?<![.\\s])$`,
);

/** Why `title` is not a Conventional Commit, or null when it is one. */
export function titleProblem(title) {
  if (TITLE_FORMAT.test(title)) return null;
  return (
    `PR title "${title}" is not a Conventional Commit. ` +
    'Write `type(scope)!: subject`: the scope and the `!` are optional, the ' +
    'subject has no trailing period, and the type is one of ' +
    `${TITLE_TYPES.join(', ')}. Editing the title runs this check again.`
  );
}

const MANAGED_LABELS = [
  'enhancement',
  'documentation',
  'bug',
  'test',
  'ci',
  'chore',
  'maintainer',
];

/** Returns the title the labels were synced to. */
export async function syncPrLabels(github, owner, repo, issue_number) {
  const { data: pr } = await github.rest.pulls.get({
    owner,
    repo,
    pull_number: issue_number,
  });
  const title = pr.title;
  const desired = [];
  if (/^feat(\(|!|:)/.test(title)) desired.push('enhancement');
  if (/^fix(\(|!|:)/.test(title)) desired.push('bug');
  if (/^docs(\(|!|:)/.test(title)) desired.push('documentation');
  if (/^test(\(|!|:)/.test(title)) desired.push('test');
  if (/^ci(\(|!|:)/.test(title)) desired.push('ci');
  if (/^chore(\(|!|:)/.test(title)) desired.push('chore');
  if (/^regen(\(|!|:)/.test(title) || /^chore\(schema\):/.test(title)) {
    desired.push('maintainer');
  }

  const { data: issue } = await github.rest.issues.get({
    owner,
    repo,
    issue_number,
  });
  const names = (issue.labels || []).map((l) =>
    typeof l === 'string' ? l : l.name,
  );

  if (names.includes('triage')) {
    await github.rest.issues.removeLabel({
      owner,
      repo,
      issue_number,
      name: 'triage',
    });
  }

  const current = names.filter((name) => MANAGED_LABELS.includes(name));
  const toRemove = current.filter((l) => !desired.includes(l));
  const toAdd = desired.filter((l) => !current.includes(l));

  for (const name of toRemove) {
    await github.rest.issues.removeLabel({
      owner,
      repo,
      issue_number,
      name,
    });
  }
  if (toAdd.length > 0) {
    await github.rest.issues.addLabels({
      owner,
      repo,
      issue_number,
      labels: toAdd,
    });
  }
  return title;
}
