%==============================================================
%
%      Document class for Chalmers E2 theses
%      Maintained at
%      https://github.com/E2-PhD-Council/ThesisTemplate
%
%==============================================================
% The class holds the layout and the commands that build the
% standard pages of the thesis. Which pages the thesis has, and in
% which order, is decided in Thesis.tex.
%
% Commands for Thesis.tex, and the file in TemplateFiles/pages that defines each:
%   \makecover                    Cover.tex                 mock-up cover (front, spine and back)
%   \maketitlepage                TitlePage.tex             title page
%   \makeprintinglocationpage     PrintingLocationPage.tex  printing location page
%   \makeabstract{<file>}         AbstractPage.tex          abstract page with keywords; starts the roman page numbers
%   \makededication               DedicationPage.tex        dedication page, if \TheDedication is set
%   \makelistofpublications       ListOfPublications.tex    list of included and other publications
%   \startmainmatter              MainMatter.tex            starts Part I: arabic page numbers, page headers
%   \makepapers                   Papers.tex                includes all papers added with \addpaper
%   \frontmatterheading{<title>}  (this file)               unnumbered heading that is listed in the table of contents
%==============================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{TemplateFiles/chalmersthesis}[2026/12/08 Chalmers E2 thesis template]

% Options given to \LoadClass do not reach the KOMA-Script packages that
% scrreprt and Packages.tex load, so pass those options to them directly
\PassOptionsToPackage{paper=16.9cm:23.9cm, pagesize, footinclude=off}{typearea}
\PassOptionsToPackage{headsepline=on}{scrlayer-scrpage}
\LoadClass[
  twoside,
  10pt,
  chapterprefix,
  headsepline=on,
  DIV=18,
  BCOR=7mm,
  bibliography=totoc,
  numbers=noenddot,
  open=right
]{scrreprt}


%==============================================================
% Packages and settings
%==============================================================
\input{TemplateFiles/Packages.tex}
% Wider inner (binding-side) margin than outer margin: inner:outer = 3:2.
% (geometry's twoside default is 2:3, i.e. a narrower inner margin.)
\geometry{hmarginratio=3:2}
\RequirePackage{TemplateFiles/AddMyPapers}

% Load all reference files in ``\ReferenceFiles'', a comma-separated list.
% \forcsvlist (etoolbox) trims the spaces around each file name and skips
% empty items, so ``a.bib, b.bib,'' works as well as ``a.bib,b.bib''.
\newcommand\addbibresources[1]{\forcsvlist{\addbibresource}{#1}}

% The following needs the settings in YourThesis/Config.tex, and hyperref
% should be loaded after all other packages, so it runs at the end of the preamble.
\AtEndPreamble{%
    \input{TemplateFiles/CheckConfig.tex}%
    \usepackage{TemplateFiles/GlobalSettings}% Custom package settings and commands for the template
    \usepackage[
        pdfcreator={LaTeX},
        pdfpagemode=UseOutlines,
        pdfdisplaydoctitle=true,
        pdflang=en,
        colorlinks=false,
        linkcolor=LinkColor,
        citecolor=LinkColor,
        filecolor=LinkColor,
        urlcolor=LinkColor,
        menucolor=LinkColor,
        bookmarks=true,
        bookmarksnumbered=true
    ]{hyperref}%
    % If hard space is used in the title, hyperref will issue warnings.
    % Warnings from other LaTeX characters can be supressed similarily.
    % https://tex.stackexchange.com/questions/10555/hyperref-warning-token-not-allowed-in-a-pdf-string
    \pdfstringdefDisableCommands{\def~{ }}%
    \hypersetup{
        pdftitle={\TheTitle},
        pdfauthor={\TheAuthor},
        pdfsubject={Thesis for the degree of \TheThesisTypeLong},
        pdfkeywords={\TheKeywords}
    }%
    \expandafter\addbibresources\expandafter{\ReferenceFiles}%
}

\AfterEndPreamble{%
    \pagestyle{plain.scrheadings}%
    \hypersetup{pageanchor=false}% Deactivate hyperref pageanchors for the parts not numbered
}


%==============================================================
% Front matter headings
%==============================================================
% Unnumbered heading that is listed in the table of contents
\newcommand{\frontmatterheading}[1]{%
    \section*{#1}%
    \addcontentsline{toc}{chapter}{#1}%
}


%==============================================================
% Standard pages
%==============================================================
% Each command that builds a standard page is defined in its own
% file in TemplateFiles/pages.
\input{TemplateFiles/pages/Cover}
\input{TemplateFiles/pages/TitlePage}
\input{TemplateFiles/pages/PrintingLocationPage}
\input{TemplateFiles/pages/AbstractPage}
\input{TemplateFiles/pages/DedicationPage}
\input{TemplateFiles/pages/ListOfPublications}
\input{TemplateFiles/pages/MainMatter}
\input{TemplateFiles/pages/Papers}

\endinput
