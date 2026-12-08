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
% Commands for Thesis.tex:
%   \makecover                    mock-up cover (front, spine and back)
%   \maketitlepage                title page
%   \makeprintinglocationpage     printing location page
%   \makeabstract{<file>}         abstract page with keywords; starts the roman page numbers
%   \makededication               dedication page, if \TheDedication is set
%   \makelistofpublications       list of included and other publications
%   \frontmatterheading{<title>}  unnumbered heading that is listed in the table of contents
%   \startmainmatter              starts Part I: arabic page numbers, page headers
%   \makepapers                   includes all papers added with \addpaper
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

% Load all reference files in ``\ReferenceFiles''
\newcommand\addbibresources[1]{\add@bibresources #1,\relax\noexpand\@eolst}
\def\add@bibresources #1,#2\@eolst{\addbibresource{#1}\ifx\relax#2\relax\else\add@bibresources #2\@eolst\fi}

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
% Cover page
%==============================================================
\newcommand{\makecover}{
    \eject\pdfpagewidth=34.4cm\newgeometry{margin=0pt}
    \input{TemplateFiles/cover/Chalmers_Cover}
    \eject
    \pdfpagewidth=16.9cm
    \restoregeometry
}


%==============================================================
% Title page
%==============================================================
\newcommand{\maketitlepage}{
    \thispagestyle{empty}
    \setlength{\parindent}{0em} % Set the indentation of paragraphs to zero for the first pages

    \begin{minipage}[t][3cm][t]{\textwidth}
        \begin{center}
        \textsc{thesis for the degree of \MakeLowercase\TheThesisTypeLong}
        \vspace{0.5cm}
        \hrule
        \end{center}
    \end{minipage}

    \begin{minipage}[t][5cm][t]{\textwidth}
        \begin{center}
        {\LARGE {\TheTitlePageTitle}\par}
        \ThesisIfNotEmpty{\TheTitlePageSubtitle}{
            \vspace{1 cm}
            {\normalsize\textit{\TheTitlePageSubtitle}\par}
        }
        \end{center}
    \end{minipage}

    \begin{minipage}[t][4cm][t]{\textwidth}
        \begin{center}
        {\large\textsc{\TheTitlePageAuthor}\par}
        \end{center}
    \end{minipage}

    \begin{minipage}[t][4cm][b]{\textwidth}
        \begin{center}
        \vfill
        \vspace{5.5 cm}
        Department of \TheDepartment \\
        \textsc{Chalmers University of Technology} \\
        Gothenburg, Sweden, \TheYear
        \end{center}
    \end{minipage}
    \newpage
}


%==============================================================
% Printing location page
%==============================================================
% If the thesis is also part of another series of reports this must be stated on the printing location page. State the organisation responsible for publication (e.g. the name of the university and the university department), the name of the report series, the ISSN and the number of the report.
% It could sometimes also be appropriate on the printing location page to include details of, for example;
% - special funding sources, bodies that have been involved in co-operation and so on.
% - Captions for any pictures on the cover page.
% - The names of any photographers or illustrators.
\newcommand{\makeprintinglocationpage}{
    \thispagestyle{empty}
    \setlength{\parindent}{0em}

    \textbf{\ThePrintingLocationPageTitle}\\
    \ThesisIfNotEmpty{\ThePrintingLocationPageSubitle}{%
        {\footnotesize\textit{\ThePrintingLocationPageSubitle}}\\
    }\\
    {\textsc{\ThePrintingLocationPageAuthor}}\\
    ISBN \TheISBN\\
    ~\\~\\
    Acknowledgements, dedications, and similar personal statements in this thesis, reflect the author's own views.
    ~\\~\\
    \copyright~\textsc{\ThePrintingLocationPageAuthor}~\ThePrintingYear\,\,except where otherwise stated.\\ %All rights reserved.\\
    ~\\~\\
    \ifthenelse{\boolean{LicentiateContentIncluded}}{Selected material from the author's licentiate thesis: \TheLicentiateThesisRef, is republished in this Ph.D. thesis.}{}
    ~\\~\\
    Doktorsavhandlingar vid Chalmers tekniska högskola\\
    Ny serie nr \TheReportSeries\\
    ISSN \TheISSN\\
    \TheDOI\\
    ~\\~\\
    Department of \TheDepartment \\
    Chalmers University of Technology \\
    SE-412 96 Gothenburg, Sweden \\
    Phone: +46 (0)31 772 1000 \\

    \vfill
    \ThesisIfNotEmpty{\TheCoverImage}{\ThesisIfNotEmpty{\TheCoverImageCaption}{%
        Cover:\\\TheCoverImageCaption\\~\\
    }}
    Printed by \ThePrinter \\Gothenburg, Sweden, \TheMonth~\TheYear

    \newpage
}


%==============================================================
% Abstract page
%==============================================================
% The abstract must:
% - Be written in English.
% - Contain the name of the thesis, possible subtitle, name of the author, department and 'Chalmers University of Technology'.
% - If the dissertation is written in Swedish this should also be stated.
% - Be concise and restrict the length to around 250 words and no more than 350 words.
% Provide a brief, easily understood overview of the essential content of the thesis (problems, methods, results).
% - Write in accordance with the international norms for the subject area in question.
% - Conclude with a maximum of ten key words of significance for computerised information systems.
% - It must be possible for the abstract to fit on one page. The back (= fourth page) is empty or can have a translation into Swedish of the abstract. The English abstract must be printed both in the thesis and on the back of the loose defence sheet
% - The abstract must be complete already in the version sent for pre-inspection
%
% The abstract page puts the keywords in the footer, next to the page number, and
% starts higher up on the page, so that around 350 words fit on one page.
% Keywords list, notice first one begins with capital and the list ends with full stop.
% The keywords are kept narrower than the footer so they do not run into the page number,
% and \smash keeps the two-line box from triggering a "\footheight to low" warning.
\newpairofpagestyles[scrheadings]{abstractpage}{%
    \ifoot*{\smash{\parbox[t]{0.93\textwidth}{\normalfont\footnotesize\textbf{Keywords:} \textit{\TheKeywords}}}}%
}
\newcommand{\makeabstract}[1]{
    % Now we start numbering the pages, so tell hyperref that pages
    % might be referred to.
    \hypersetup{pageanchor=true}
    \pagenumbering{roman}
    \setcounter{page}{1}

    \thispagestyle{plain.abstractpage}
    \vspace*{-56pt} % Move the abstract page content up into the top margin to make room for a ~350-word abstract (only this page)
    \setlength{\parindent}{0em}

    % Print the header
    \textbf{\TheAbstractPageTitle}\\
    \ThesisIfNotEmpty{\TheAbstractPageSubitle}{%
        {\footnotesize\textit{\TheAbstractPageSubitle}}\\
    }
    {\textsc{\TheAbstractPageAuthor}}\\
    Department of \TheDepartment, Chalmers University of Technology

    % Print the abstract
    \setlength{\parindent}{1em} % Reset parindent to original value for the abstract
    \frontmatterheading{Abstract}
    \input{#1}
}


%==============================================================
% Dedication page
%==============================================================
\newcommand{\makededication}{
    \ThesisIfNotEmpty{\TheDedication}{
        \newpage\thispagestyle{empty}\mbox{}\newpage
        \thispagestyle{empty}
        \centerline{ }
        \vspace{1cm}
        \centerline{{\small \emph{\TheDedication}}}
        \newpage\thispagestyle{empty}\mbox{}\newpage
    }
}


%==============================================================
% List of publications
%==============================================================
\newcommand{\makelistofpublications}{
    \cleardoublepage % start on an odd page number
    \setlength{\parindent}{0pt}  % Set the indentation of paragraphs to zero for the list of publications
    \frontmatterheading{List of Publications}
    \includelistofpapers
    \setlength{\parindent}{1em}
}


%==============================================================
% Part I : The overview
%==============================================================
\newcommand{\startmainmatter}{
    \cleardoublepage % start on an odd page number
    \setcounter{page}{1}
    \renewcommand{\thepage}{\arabic{page}}
    \setcounter{secnumdepth}{1}

    % Use the scrheadings from KOMA-script. Set the even (left page)
    % header to display the chapter title. Odd pages (right page)
    % display the section title.
    \pagestyle{scrheadings}
    \automark[section]{chapter}
}


%==============================================================
% Part II : The papers
%==============================================================
\newcommand{\makepapers}{
    \setcounter{secnumdepth}{2}

    \initpapers
    \renewcommand\bibname{References}

    % Set the KOMA-script page headers to display Paper A on even
    % (left) pages and section title on odd (right) pages.
    \automark{chapter}
    \renewcommand\sectionmark[1]{\markright{\MakeMarkcase {\thesection\hskip .5em\relax##1}}}
    \rohead{\rightmark}
    \lehead{Paper \Alph{paper}}
    \rofoot{\pagemark}
    \lefoot{\pagemark}
    \includepapers
}

\endinput
