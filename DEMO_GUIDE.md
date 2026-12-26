# Ownership verification

Item matching compares report descriptions. Ownership verification compares private answers and manually reviewed evidence. Neither score establishes legal ownership. The finder must explicitly approve a claim and confirm physical handover.

## Local demonstration

1. Start the development stack from `my_app_server` with `serverpod start`. Sign in to the Flutter app. Development email codes appear in the server log.
2. Open Updates, then My claims, then Load development demo. This creates a private, repeatable demo report for your signed-in finder. Demo reports are excluded from public browsing and matching. Seeding is disabled outside development.
3. Open the three claims. Start review on each and compare their answers with the private expected answers. Reject claimant A and review claimant C. Claimant B can be left for further review.
4. Approve C manually. Other active claims become paused. Open the claim timeline to see the recorded actions.
5. After physical handover, select Confirm returned. The report becomes returned and disappears from active browsing.

To create a real report, choose Found on Home and optionally enter up to three private questions and expected answers. Another signed-in user can select Claim this item on the board, answer the questions and track progress under Updates and My claims. The finder opens Review claims on their report. A request for additional information lets the claimant revise their submission.

## Privacy and scoring

Expected answers are stored in a server-only report field and returned only to the authenticated finder. Claimants receive question prompts and their own answers. Other claimants cannot read a claim or timeline. Finder notes and evidence descriptions are private to the finder and submitting claimant respectively. Evidence descriptions are text only. Avoid government IDs and sensitive documents.

The server compares answers after removing punctuation and whitespace and folding case. Verification carries 60 weight units, distinguishing characteristics 20 and supporting evidence 20. Available categories are normalized to 100. Characteristics and evidence receive points only after the finder checks that they were verified. Pending evidence remains uncredited. The displayed score is a demonstration aid, not a fraud probability or an automatic decision. Thresholds of 40 and 70 are illustrative.

Claim mutations lock the report row in a transaction. A unique index prevents repeat claims from the same user on the same report. Approval reserves one claim and pauses competing claims. Only the finder can approve, reject, flag or confirm handover. Claimants can dispute eligible decisions. Claim submissions are limited to ten per hour per account, with concurrent submissions on different reports potentially exceeding that limit. There are no automatic bans.

## Checks

From the server directory run `dart analyze` and `dart test`. From the Flutter directory run `dart analyze`, `flutter test` and `flutter build web`. Apply pending migrations before starting the deployed server using Serverpod's `--apply-migrations` option. Configure PostgreSQL, Redis, authentication email delivery and storage for the deployment environment.
