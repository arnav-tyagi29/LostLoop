# LostLoop AI

LostLoop helps people report lost and found belongings, discover possible matches, and verify ownership before returning an item. The project uses Flutter, Serverpod 4.2, Dart and PostgreSQL. Redis can support shared caching and messaging.

**Live website:** [https://my-app.serverpod.space/](https://my-app.serverpod.space/)  
**Source:** [GitHub repository](https://github.com/arnav-tyagi29/LostLoop)

## Features

- Sign in with Serverpod email authentication.
- Create lost and found reports with optional photos.
- Browse reports and review suggested matches.
- Add private verification questions to found reports.
- Submit competing claims and let the finder review answers, request more information, approve or reject claims, and confirm handover.
- Track claim updates, review history and contact messages.

Item similarity and ownership evidence scores serve different purposes. A finder must manually approve a claim. Scores are not proof of ownership or fraud probabilities.

## Project layout

| Folder | Purpose |
| --- | --- |
| `my_app_flutter` | Flutter interface |
| `my_app_server` | Serverpod endpoints, services, database models and migrations |
| `my_app_client` | Generated Serverpod client |
| `.github/workflows` | Analysis, formatting, tests and deployment |

## Run locally

Install Flutter, Dart and the Serverpod CLI matching the project version. From the repository root run

```powershell
flutter pub get
cd my_app_server
serverpod start
```

Attach to the runner as prompted. The runner prints the Flutter web address. Development email verification codes appear in the server log. The development database uses the configured local data directory. Ensure the configured Redis service is available if Redis is enabled.

The Serverpod runner generates bindings when models change. Keep generated files and migrations in the repository. See `AGENTS.md` for the migration workflow.

## Try ownership verification on the website

1. Sign in and create a found report with a private question and expected answer.
2. Open a private browser window and sign in with another account.
3. Browse the report, select **Claim this item**, and submit an answer.
4. Repeat with another account to create a competing claim.
5. As the finder, open **Home → Review claims**. Start review, compare answers, and reject or approve manually.
6. After physical handover, select **Confirm returned**. Check **Updates → My claims** or the ownership notifications for history.

The development seed is disabled in production. For the local seeded scenario and scoring details, see [DEMO_GUIDE.md](DEMO_GUIDE.md).

## Checks

```powershell
cd my_app_server
dart analyze --fatal-infos
dart test
cd ../my_app_flutter
dart analyze
flutter test
flutter build web
```

## AI and privacy

The backend uses Gemini when `geminiApiKey` is configured as a Serverpod password or `GEMINI_API_KEY` is set on the server. Without a key it uses the development fallback. Never put API keys in Flutter or commit passwords. Private verification answers stay on the server. Optional evidence is a text description and requires manual review.

## Deploy to Serverpod Cloud

The linked project is configured in `my_app_server/scloud.yaml`. To deploy from an authenticated terminal run

```powershell
cd my_app_server
serverpod cloud auth login
serverpod cloud deploy
```

The deployment runs code generation and builds the Flutter web app before uploading. Wait for a successful rollout, then open the live website.

For GitHub Actions, add a repository secret named `SERVERPOD_CLOUD_TOKEN` using a token from `serverpod cloud auth create-token`. Run **Deploy to Serverpod Cloud** from the Actions tab on `main`, or push the latest main commit to the deploy branch from the repository root

```powershell
git push origin main:deploy
```

Configure production secrets and any external Redis connection in Serverpod Cloud before deploying. See the [Cloud deployment guide](https://docs.serverpod.dev/cloud/guides/deploy-from-ci-with-github-actions) and [Redis guide](https://docs.serverpod.dev/cloud/guides/redis).
