# UYDC Debate Kit

Practice the same debate in three languages. This starter kit from Youth Diplomacy Center (UYDC) includes **12 debate motions** and an offline Flutter app. Switch languages mid-round to check a translation without losing your place.

## Try a round

| Language | Motion |
| --- | --- |
| Oʻzbekcha | Bu palata tarixiy shaharlarni asrash uchun turistik soliq joriy qilgan boʻlardi. |
| Русский | Эта палата ввела бы туристический налог для защиты исторических городов. |
| English | This house would introduce a tourist tax to protect historic cities. |

Give each side two minutes to prepare. One team explains what the tax would pay for. The other explains who would bear the cost. After one minute per side, swap positions and respond to the strongest point you heard.

## Use the prompts

[Open the JSON deck](assets/debate_motions.json) in a text editor or import it into your own app. The deck contains four motions per level (starter, intermediate, advanced). Each item has a stable ID, a topic, a difficulty, a review status and a `motion` object keyed by `uz`, `ru` and `en`. Translations are drafts. The prompts are for practice and do not express UYDC positions.

## Run the demo

Install Flutter with Dart 3.8 or later and Chrome. From the project folder, run these commands.

```sh
flutter pub get
flutter run -d chrome
```

The demo bundles the prompts and needs no account or API key. To practice offline, start the app before disconnecting or use the JSON file directly.

## Contribute

Open an issue with a motion ID, the language and your suggested wording. For a new motion, add a unique ID and all three translations to the JSON file. Check that both teams can make a case and that each translation gives them the same question. Run `flutter analyze` and `flutter test` before submitting a pull request.

## Reuse

The [MIT license](LICENSE) covers the code, documentation and included debate prompts. Keep the license and copyright notice with copies or substantial portions of the kit.
