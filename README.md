# @capgo/capacitor-textinteraction

Turn text selection on or off in the WebView of your Capacitor iOS app, so it feels like a native app instead of a web page.

<a href="https://capgo.app/?ref=plugin_textinteraction"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-textinteraction" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_textinteraction">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_textinteraction) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-textinteraction` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-textinteraction to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_textinteraction) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_textinteraction)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-textinteraction/main/assets/github-social-preview.png" alt="@capgo/capacitor-textinteraction for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **One call**: `toggle()` enables or disables text interaction.
- **Native feel**: stops long-press text selection when disabled. Text inputs stop working too, so turn it back on before text entry.
- **WebKit based**: uses the WKWebView text interaction setting on iOS.
- **Reversible**: turn it back on for screens with editable or copyable text.
- **Platforms**: iOS. iOS only. Android and web are not supported.

## Documentation

The most complete doc is available here: https://capgo.app/docs/plugins/textinteraction/

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-textinteraction` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-textinteraction@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-textinteraction` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-textinteraction
npx cap sync
```

## Usage

```ts
import { TextInteraction } from '@capgo/capacitor-textinteraction';

const { enabled } = await TextInteraction.isEnabled();

if (enabled) {
  // Disable the iOS magnifier lens while the WebView is visible
  await TextInteraction.toggle({ enabled: false });
}

// Remember to re-enable before presenting any text inputs
await TextInteraction.toggle({ enabled: true });
```

### Configuration

Set defaults in `capacitor.config.ts`:

```ts
import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  plugins: {
    TextInteraction: {
      enabled: true,
      locked: false,
    },
  },
};

export default config;
```

- `enabled` (default `true`): when `false`, text interaction starts disabled on app launch.
- `locked` (default `false`): when `true`, `toggle()` rejects at runtime; use `isEnabled()` to read the current state.

## API

<docgen-index>

* [`toggle(...)`](#toggle)
* [`isEnabled()`](#isenabled)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### toggle(...)

```typescript
toggle(options: TextInteractionOptions) => Promise<TextInteractionResult>
```

Toggle text interaction (selection) on the Capacitor WebView.

⚠️ Disabling text interaction prevents all text input controls from working while disabled.
Use it sparingly and re-enable when text entry is required.

iOS only.

| Param         | Type                                                                      |
| ------------- | ------------------------------------------------------------------------- |
| **`options`** | <code><a href="#textinteractionoptions">TextInteractionOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#textinteractionresult">TextInteractionResult</a>&gt;</code>

--------------------


### isEnabled()

```typescript
isEnabled() => Promise<TextInteractionEnabledResult>
```

Returns whether text interaction is currently enabled.

On iOS this reflects the WebView preference. On Android and web, toggling text
interaction is not supported; the value reflects the plugin configuration state
(`plugins.TextInteraction.enabled` at startup) rather than a platform change.

**Returns:** <code>Promise&lt;<a href="#textinteractionenabledresult">TextInteractionEnabledResult</a>&gt;</code>

**Since:** 8.0.41

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

--------------------


### Interfaces


#### TextInteractionResult

| Prop          | Type                 | Description                                                                                      |
| ------------- | -------------------- | ------------------------------------------------------------------------------------------------ |
| **`success`** | <code>boolean</code> | `true` when the platform supports toggling text interaction (iOS &gt;= 14.5), otherwise `false`. |


#### TextInteractionOptions

| Prop          | Type                 | Description                                                                                                          |
| ------------- | -------------------- | -------------------------------------------------------------------------------------------------------------------- |
| **`enabled`** | <code>boolean</code> | Whether text interaction should be enabled or disabled. Disabling hides the magnifier lens reintroduced with iOS 15. |


#### TextInteractionEnabledResult

| Prop          | Type                 | Description                                    |
| ------------- | -------------------- | ---------------------------------------------- |
| **`enabled`** | <code>boolean</code> | Whether text interaction is currently enabled. |

</docgen-api>

### Credits 

This plugin was inspired by the work of https://github.com/astrocreep/capacitor-plugins/tree/main/packages/textinteraction
