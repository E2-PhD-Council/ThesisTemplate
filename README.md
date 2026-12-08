
# Thesis template
Thesis template(s) for Chalmers E2 PhD students

Contact: [phd-council.e2@chalmers.se](mailto:phd-council.e2@chalmers.se)

## Disclaimer

The intention of the template is to provide an open-source basis for Chalmers PhD students to collaborate on the mundande task of structuring a thesis.
We strive for compliance with Chalmers official guide lines, but this is not an official Chalmers document and we give no guarantees of compliance.

## Guidelines
The Chalmers thesis guidelines are mandatory for all PhD students. Do not use thesis templates distributed amongst students, and be aware that you yourself are responsible for following the guidelines. This template strives to be the most up to date template for E2 students, but there is a delay before we are made aware of guideline changes.

The guidelines are available on the Chalmers intranet:

- [Licentiate guidelines](https://intranet.chalmers.se/en/tools-support/doctoral-studies-support/licentiate/layout-and-printing-of-licentiate-thesis/)
- [PhD thesis guidelines](https://intranet.chalmers.se/en/tools-support/doctoral-studies-support/doctoral-thesis-defence/thesis-layout/)


The guidelines are always changing, and you must consult the above links. Our ambition is to stay up to speed with them but if you see any discrepancies please let us know, see [below](#Contribute).


## Current status

The template is maintained, but no drastic changes are planned. See [below](#Contribute)

## Usage

### Get the template

1. Using git

You can either _fork_ this repository to your own github account, see [this guide](https://help.github.com/en/github/getting-started-with-github/fork-a-repo),
or you can _clone_ it to a local computer. The command

```bash
git clone git@github.com:E2-PhD-Council/ThesisTemplate.git ThesisTemplate
```
will create a local copy of the template repository in `<current-directory>/ThesisTemplate`.

2. Just getting the files

In the [releases](https://github.com/E2-PhD-Council/ThesisTemplate/releases) tab, you can access all released versions of the template.

### Using the template in Overleaf

Any template on in the Overleaf template gallery is inofficial and not supported.  Do the following to use this template in Overleaf:

i) Download the template as .zip according to the instructions above.

ii) On your Overleaf projects page select 'New project > Upload project'. Select or drag in the .zip containing the Thesis template.

iii) In your newly created project, go to 'Settings  > Compiler > Main document' and make sure the main document is set to `Thesis.tex`. If this setting is not set correct there may be issues compiling the project, or you may commonly only see the defence sheet.

Now, the template is ready to be filled with your content.



### Template structure

- `Thesis.tex` is the main file. It lists the parts of the thesis in order: cover, title page, abstract, list of publications, Part I and the papers. You can reorder or remove parts here, for example the acronyms.
- `YourThesis/` holds your content and settings. When creating a new thesis, start with `YourThesis/Config.tex` to set up all the general information.
- `TemplateFiles/` holds the template itself and should not need to be changed. The document class `TemplateFiles/chalmersthesis.cls` sets the layout and provides the commands that build the standard pages, such as `\maketitlepage` and `\makeabstract`. Each of these commands is defined in its own file in `TemplateFiles/pages/`, and they are listed at the top of the class file.

### Mock-up cover

The print service will scrape info like name, title etc. and produce a new cover.
The template will still generate a mock-up of the cover for you to get a notion of the layout, but note that this is will not be used in the print.

### Title page

This actual page will be used by the print service. We are trying to have them generate this title page as well but until then you need to make sure to replace the watermarked logo yourself.
Logotypes are found [here](https://www.chalmers.se/en/about-chalmers/profile-and-identity/Pages/logotype.aspx)


## Versioning

We will strive to follow a [semver](https://semver.org/)
policy by changing major versions whenever breaking changes occur.

However, as long as we are in a 0.x.y version this is not guaranteed.


## Contribute
If you find any bugs or inconsistencies, please open an issue [here](https://github.com/E2-PhD-Council/ThesisTemplate/issues).
That way we can continue to improve the template and help future colleagues.

If you also have a solution, please open a pull request and we'll review it as soon as possible.
Before you do though, please read the [`CONTRIBUTOR_GUIDELINES.md`](https://github.com/E2-PhD-Council/ThesisTemplate/blob/master/CONTRIBUTOR_GUIDELINES.md).

Want to contribute on a more regular basis? E-mail a maintainer and they'll give you developer priviliges.
