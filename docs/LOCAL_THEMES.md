# Choosing a theme

[The loader](https://github.com/jiuntian/al-folio-theme-loader) and
[Neubrutalism](https://github.com/jiuntian/al-folio-theme-neubrutalism) are Git dependencies in the
[site Gemfile](../Gemfile). Bundler uses the commits in [Gemfile.lock](../Gemfile.lock). A clean checkout can build either
theme without sibling repositories.

## Site and deployment

Choose one value in [the site configuration](../_config.yml) and keep `al_folio_core` and `al_folio_theme_loader` in the plugin list.

| Design       | Setting                              |
| ------------ | ------------------------------------ |
| Original     | `theme: al_folio_core`               |
| Neubrutalism | `theme: al_folio_theme_neubrutalism` |

Run `bundle install`, then `bundle exec jekyll serve` for [the normal preview](http://127.0.0.1:4000/).
Restart the server after changing configuration. GitHub Actions uses the main configuration and lockfile when the site is deployed.

Site files take priority over the selected theme, then missing files come from core.
The local About and CV layouts therefore continue to work with both designs.

## Comparing designs locally

Choose a theme in [the preview configuration](../gems/themes/_config.yml) and run `gems/themes/preview` from the site root.
Open [the second preview](http://127.0.0.1:4001/). Each preview uses its own output directory, Jekyll cache, lockfile and live reload port.

For theme development, clone either repository beside the site with its original name and check out `main`.
The preview command uses those local checkouts when present and otherwise uses the locked Git dependencies.
Restart it after editing an external gem or changing the preview configuration.

## Updating a theme

Push the gem changes to the respective GitHub repositories first. From the site root run the following commands.

```sh
bundle lock --update al_folio_theme_loader al_folio_theme_neubrutalism --conservative
bundle install
bash test/integration_theme_loader.sh
```

The test builds core and Neubrutalism with the deployment bundle, then switches back to core and checks for leftover assets.
Review and commit the updated site lockfile to deploy the new revisions.
