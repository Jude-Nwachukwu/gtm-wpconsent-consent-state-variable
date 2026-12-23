# WPConsent Consent State - GTM Variable Template

A Google Tag Manager variable template for websites that use the [WPConsent](https://wpconsent.com/) cookie banner. It tells you what a visitor has agreed to, so you can use that answer in your triggers, tags and other variables.

Built by **Jude Nwachukwu Onyejekwe** and [DumbData](https://dumbdata.co/).

## When to use this template

Use it if your site runs WPConsent and you want to:

- fire a tag only when a visitor has accepted Statistics or Marketing cookies
- pass the visitor's consent choices to another tool
- check what WPConsent has recorded while debugging your setup

## Features

- Check all consent categories at once, or just one
- Covers Essential, Statistics (Analytics) and Marketing
- Picks up a returning visitor's saved choices
- Optionally shows results as `granted` / `denied` or `accept` / `deny`

## Before you start

- [WPConsent](https://wpconsent.com/) is installed and its banner is working on your website.
- You have permission to edit and publish your GTM web container.

## Setup

1. Download `template.tpl` from this repository.
2. In GTM, open **Templates**.
3. Under **Variable Templates**, click **New**.
4. Open the three-dot menu, choose **Import** and select the file.
5. Click **Save**.
6. Open **Variables**, then click **New** under **User-Defined Variables**.
7. Choose this template under the custom templates.
8. Configure the fields, give the variable a clear name and save it.

## Field guide

### Select Consent State Check Type

Choose what the variable should return.

- **All Consent State Check** returns all three categories together. This is useful for reporting, debugging or passing the full picture to another tool.
- **Specific Consent State** returns one category. Use this for trigger conditions.

An all-categories result looks like this:

```
{ essential: true, statistics: false, marketing: false }
```

### Select Consent Category

Used with **Specific Consent State**. Pick **Essential**, **Statistics (Analytics)** or **Marketing**. Always select one, otherwise the variable returns `undefined`.

### Enable Optional Output Transformation

Leave this unticked to get `true` or `false`. Tick it if your tags or triggers expect words instead. The settings below then apply, found under **WP Consent State Value Transformation**.

### Transform "True"

Choose `granted` or `accept` to replace `true`.

### Transform "False"

Choose `denied` or `deny` to replace `false`.

### Also transform "undefined" to "denied"

Tick this if you want a missing result to count as a refusal. The value is always `denied`, even if you picked `deny` above.

Leave it unticked if you need to tell "the visitor said no" apart from "no consent information was found".

## How the result is decided

The variable uses the first of these that applies:

1. The visitor's current choices in WPConsent.
2. The choices saved in the visitor's browser from an earlier visit.
3. If WPConsent is on the page but no choice is saved, Essential is `true` and the other categories are `false`.
4. If none of the above is found, the result is `undefined`.

## Using it in triggers

Create one variable per category you want to check, then add it as a trigger condition. For example:

- **Variable:** WPConsent - Marketing (transformation on, `granted`)
- **Condition:** equals `granted`

The variable only reports consent. It does not fire or block anything by itself, so add the condition to every trigger that needs it.

Tags that fire very early may run before WPConsent has loaded. They may also not fire again when the visitor makes a choice, so check how your triggers behave on a first visit.

## Testing

1. Click **Preview** in GTM and open your site in a private window.
2. Before touching the banner, select an event and check the value under **Variables**.
3. Accept some categories and reject others.
4. Reload the page and check the value again.
5. Change your choices and repeat.

The values should match what you selected in the banner after each reload.

## Troubleshooting

| Issue | Likely cause | What to try |
|---|---|---|
| Result is always `undefined` | WPConsent is not loaded, or has not loaded yet | Confirm the banner appears, then check a later event such as Window Loaded |
| Result is `undefined` in Specific mode | No category is selected | Pick one under **Select Consent Category** |
| Trigger never fires | The condition does not match the output | Compare the value in Preview mode with your condition, for example `true` versus `granted` |
| Only Essential is `true` | The visitor has not made a choice, or rejected the rest | Accept a category, reload and check again |

## Notes and limitations

- Web containers only.
- Custom categories added in WPConsent are not included.
- This template does not set or update Google Consent Mode.
- It does not make your site compliant on its own. Check your setup against the privacy rules that apply to you.

## Support

Found a bug or have a suggestion? Open an issue in this repository. Include your chosen settings, what you expected and what you saw in Preview mode.

This is an independent template and is not an official WPConsent product.

## More free resources from DumbData

- [GA4 Audit Tool](https://dumbdata.co/tools-and-templates/free-google-analytics-ga4-audit-tool/): find issues in your GA4 setup and data.
- [UTM Audit Tool](https://dumbdata.co/tools-and-templates/free-utm-audit-tool/): check your campaign tagging for errors and inconsistencies.
- [The Botler for GA4](https://dumbdata.co/tools-and-templates/google-analytics-ga4-bot-traffic-detector-analyzer/): detect and analyze bot traffic in your GA4 data.
- [Tools and Templates](https://dumbdata.co/tools-and-templates/): measurement tools and ready-made tracking templates.
- [GTM Custom Template Collection](https://dumbdata.co/gtm-custom-templates/): templates for web and server-side containers.
- [Event Listeners](https://dumbdata.co/listeners/): scripts for tracking forms, chat widgets, video players and more.
- [Worksheets](https://dumbdata.co/implementation-worksheet/): documents for planning and managing your tracking setup.

## Credits

Built by **Jude Nwachukwu Onyejekwe** and [DumbData](https://dumbdata.co/).
