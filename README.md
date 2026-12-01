# Typify

Typify is a Typst starter for technical reports. It comes with an editable report, a complete project example, and two themes. The Default theme takes cues from the [HES-SO Typst exam template](https://github.com/HES-SO/typst-exam). Set `heia: true` to use the HEIA-FR theme.

## Get started

- **GitHub.** Open [Typify](https://github.com/henchoznoe/Typify), select **Use this template**, then create and clone your repository.
- **GitLab.** Select **New project**, then **Import project** and **Repository by URL**. Enter `https://github.com/henchoznoe/Typify.git` and clone the imported project. Your instance must allow URL imports, and the pipeline uses a Docker runner. [Import a repository by URL](https://docs.gitlab.com/user/import/third_party_systems/repo_by_url/)

Edit the title, authors, and content in [`main.typ`](main.typ). Install the compiler version in [`.typst-version`](.typst-version), then compile from the project root. [Install Typst](https://typst.app/open-source/)

```sh
typst compile --ignore-system-fonts --font-path app/fonts main.typ report.pdf
typst watch --ignore-system-fonts --font-path app/fonts main.typ report.pdf
```

Use the same command as CI to build the starter and both examples into `output/`.

```sh
sh scripts/build.sh
```

[Download the example report from the latest release](https://github.com/henchoznoe/Typify/releases/latest)

## Customize a report

| Option | Effect |
| --- | --- |
| `title`, `subtitle`, `authors`, `date`, `date-format` | Set the cover details and document metadata. `authors` accepts a name or an array of names. |
| `cover`, `header`, `footer` | Control the cover, running header, and page footer. The cover hides the running header and footer. |
| `toc`, `tof` | Add a table of contents and a list of figures before the report body. |
| `bibliography`, `bibliography-file` | Add an IEEE bibliography. Pass a path such as `path("references.bib")`, relative to the file you are editing. |
| `heia`, `class` | Select the HEIA-FR theme and optionally add a class or cohort to the cover. |
| `logo`, `cover-image` | Use your own images, for example `logo: path("app/assets/logo.svg")`. Include only images you can distribute with your project. |
| `lang` | Set the document language. The built-in list titles support `"en"` and `"fr"`. |

```typst
#import "app/template/main.typ": project

#show: project.with(
  title: "My technical report",
  authors: ("Jane Smith",),
  cover: true,
  toc: true,
  bibliography: true,
  bibliography-file: path("app/bibliography.bib"),
)

= Introduction

This section describes the project and its purpose.
```

Noto Sans and JetBrains Mono ship with the template. [Font sources and licenses](app/fonts/README.md)

### Components

- **Code blocks.** Triple-backtick blocks pick up the Default style automatically. Add the language after the opening backticks for syntax highlighting. For a title or line numbers, import `code-frame` from [`app/lib/code.typ`](app/lib/code.typ) and call `#code-frame("print(42)", title: "example.py", lang: "python", numbers: true)`.
- **Summary.** Import `report-summary` from [`app/lib/report.typ`](app/lib/report.typ) and call `#report-summary(keywords: ("Cache", "HTTP"))[Summarize the project and its results.]`.
- **Alerts and badges.** Use [`alerts.typ`](app/lib/alerts.typ) for notes or warnings and [`badges.typ`](app/lib/badges.typ) for short status labels.
- **Tables and figures.** Use `table.header` for headings and `figure` to caption and reference an element. [Complete example](app/example/report-body.typ)
- **Optional extensions.** Use [Fletcher](https://typst.app/universe/package/fletcher/) for diagrams defined in Typst or [Glossarium](https://typst.app/universe/package/glossarium/) for glossaries and acronyms. The supplied reports compile without external packages.

### Migrate an existing report

Set `heia: true` to keep the HEIA-FR layout and pass `logo` or `cover-image` for any institutional images you use. The `classe` option still works as an alias for `class`. Set `header: false` or `footer: false` to hide the corresponding element. Existing string values for `bibliography-file` are resolved relative to `app/`. Use `path(...)` to resolve a path from your report. Set `lang: "fr"` for a report in French.

## Download the PDFs

- **GitHub.** Pushes to `main`, pull requests, and `v*` tags compile the reports. Open the workflow run under **Actions** and download the **typify-pdfs** artifact.
- **GitLab.** Pushes to the default branch, merge requests, and `v*` tags compile the reports. Open the pipeline and download the **build** job artifact.
- **Releases.** Pushing a `v*` tag also publishes the PDFs under **Releases**. GitLab stores the files in the project's Generic Package Registry and links them to the release. Keep that registry enabled. For a private project, sign in with an account that has access.

```sh
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0
```

Pipeline artifacts have a configured retention of 30 days. Release assets have their own retention policies.

## Maintenance

- Dependabot checks for GitHub Actions updates weekly. Verify the build on each update before merging.
- When upgrading Typst, update [`.typst-version`](.typst-version) and the image tag in [`.gitlab-ci.yml`](.gitlab-ci.yml). Run `sh scripts/build.sh`, review the rendered PDFs, and check both pipelines.
- Pin any extra Typst packages in their `@preview` imports and review the PDFs before upgrading. [Renovate](https://docs.renovatebot.com/modules/manager/typst/) can track these imports.
- The [Default](app/demo-default.typ) and [HEIA-FR](app/demo-heia.typ) entry points compile the same [example report](app/example/report-body.typ) with their respective themes.

## License

Typify is maintained by Noé Henchoz and Yoan Gilliand and distributed under the [MIT license](LICENSE). The fonts retain their respective licenses.
