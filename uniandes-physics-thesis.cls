%% uniandes-physics-thesis.cls
%% Custom LaTeX class for PhD and MS Physics Theses at Universidad de los Andes.
%% Inspired by Jordan Suchow's Dissertate template.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{uniandes-physics-thesis}[2026/06/05 v1.0 Uniandes Physics Thesis Class]

% Inherit from book class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax
\LoadClass[11pt,letterpaper,oneside]{book}

% ----------------------------------------------------
% Core Packages
% ----------------------------------------------------
\RequirePackage{etoolbox}
\RequirePackage{setspace}
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{subcaption}
\RequirePackage{multicol}
\RequirePackage{microtype}
\RequirePackage{xcolor}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{titletoc}

% Define Colors (Uniandes Gold and Dark Gray)
\definecolor{UniandesGold}{HTML}{FCD116}
\definecolor{UniandesBlack}{HTML}{1A1A1A}
\definecolor{UniandesNavy}{HTML}{002F6C}
\definecolor{UniandesCharcoal}{HTML}{2B2B2B}

% ----------------------------------------------------
% Page Geometry
% ----------------------------------------------------
\RequirePackage[
    letterpaper,
    top=1.2in,
    bottom=1.2in,
    left=1.5in,
    right=1.2in,
    headheight=15pt,
    headsep=20pt,
    footskip=30pt
]{geometry}

% ----------------------------------------------------
% Font Setup (Supports pdfLaTeX and XeLaTeX/LuaLaTeX)
% ----------------------------------------------------
\RequirePackage{ifxetex,ifluatex}
\newif\ifxetexorluatex
\ifxetex
  \xetexorluatextrue
\else
  \ifluatex
    \xetexorluatextrue
  \else
    \xetexorluatexfalse
  \fi
\fi

\ifxetexorluatex
  \RequirePackage{fontspec}
  \RequirePackage{unicode-math}
  
  % Try loading EB Garamond for a premium look, fallback to Latin Modern if not available
  \IfFontExistsTF{EB Garamond}{
    \setmainfont{EB Garamond}[
      % Standard OpenType features
      Numbers={OldStyle,Proportional},
      Ligatures=TeX
    ]
    \setmathfont{Garamond-Math.otf}[Scale=MatchUppercase]
    \setmathfont{EB Garamond Italic}[range={it/{latin,Latin}}]
  }{
    % Fallback to standard LaTeX fonts using OTF filenames (failsafe)
    \setmainfont{lmroman10-regular.otf}[
      BoldFont=lmroman10-bold.otf,
      ItalicFont=lmroman10-italic.otf,
      BoldItalicFont=lmroman10-bolditalic.otf,
      Ligatures=TeX
    ]
    \setmathfont{latinmodern-math.otf}
  }
  \setsansfont{lmsans10-regular.otf}[
    BoldFont=lmsans10-bold.otf,
    ItalicFont=lmsans10-oblique.otf,
    BoldItalicFont=lmsans10-boldoblique.otf,
    Scale=MatchLowercase
  ]
  \setmonofont{lmmono10-regular.otf}[Scale=MatchLowercase]
\else
  % pdfLaTeX fallback
  \RequirePackage[T1]{fontenc}
  \RequirePackage[utf8]{inputenc}
  % Load Palatino for a clean, professional aesthetic in pdfLaTeX
  \RequirePackage{mathpazo}
  \RequirePackage[scaled=0.92]{helvet}
  \RequirePackage{courier}
\fi

% ----------------------------------------------------
% Spacing & Paragraphs
% ----------------------------------------------------
\onehalfspacing             % Standard 1.5 spacing
\setlength{\parindent}{2em} % Elegant paragraph indent
\setlength{\parskip}{0pt}   % Avoid space between paragraphs (standard book format)

% ----------------------------------------------------
% Hyperlinks Setup
% ----------------------------------------------------
\RequirePackage{hyperref}
\hypersetup{
    colorlinks=true,
    linkcolor=UniandesNavy,
    citecolor=UniandesNavy,
    filecolor=UniandesNavy,
    urlcolor=UniandesNavy,
    pdfstartview={FitH},
    pdfauthor={\@author},
    pdftitle={\@title}
}

% ----------------------------------------------------
% Headers & Footers
% ----------------------------------------------------
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\chaptermark}[1]{\markboth{#1}{}}
\renewcommand{\sectionmark}[1]{\markright{#1}}

% Right/Outer header: Page Number. Left/Inner header: Section name.
\fancyhead[R]{\sffamily\small\thepage}
\fancyhead[L]{\sffamily\small\itshape\leftmark}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0pt}

% Style for plain pages (e.g. Chapter openings)
\fancypagestyle{plain}{
  \fancyhf{}
  \fancyfoot[C]{\sffamily\small\thepage}
  \renewcommand{\headrulewidth}{0pt}
}

% ----------------------------------------------------
% Chapter and Section Headers Styling (Dissertate aesthetic)
% ----------------------------------------------------
\titleformat{\chapter}[display]
  {\normalfont\Large\itshape\color{UniandesCharcoal}}
  {\filcenter\small\sffamily\lsstyle\MakeUppercase{\chaptertitlename}\ \Roman{chapter}}
  {2ex}
  {\filcenter\huge\bfseries\sffamily\color{black}}
  [\vspace{2ex}]

\titleformat{\section}
  {\normalfont\Large\bfseries\sffamily\color{UniandesCharcoal}}
  {\thesection}
  {1em}
  {}

\titleformat{\subsection}
  {\normalfont\large\bfseries\sffamily\color{UniandesCharcoal}}
  {\thesubsection}
  {1em}
  {}

\titleformat{\subsubsection}
  {\normalfont\normalsize\bfseries\itshape\sffamily\color{UniandesCharcoal}}
  {\thesubsubsection}
  {1em}
  {}

% ----------------------------------------------------
% Document Metadata Macros
% ----------------------------------------------------
\newcommand{\degree}[1]{\gdef\@degree{#1}}
\newcommand{\advisor}[1]{\gdef\@advisor{#1}}
\newcommand{\coadvisor}[1]{\gdef\@coadvisor{#1}}
\newcommand{\degreedepartment}[1]{\gdef\@degreedepartment{#1}}
\newcommand{\degreefaculty}[1]{\gdef\@degreefaculty{#1}}
\newcommand{\thesisyear}[1]{\gdef\@thesisyear{#1}}
\newcommand{\thesisauthor}[1]{\gdef\@thesisauthor{#1}}
\newcommand{\thesistitle}[1]{\gdef\@thesistitle{#1}}

% Public accessors to avoid \makeatletter in content files
\newcommand{\printtitle}{\@thesistitle}
\newcommand{\printauthor}{\@thesisauthor}
\newcommand{\printadvisor}{\@advisor}
\newcommand{\printcoadvisor}{\@coadvisor}
\newcommand{\printdegree}{\@degree}
\newcommand{\printdepartment}{\@degreedepartment}
\newcommand{\printfaculty}{\@degreefaculty}
\newcommand{\printyear}{\@thesisyear}

% Defaults
\degree{Doctor en Ciencias -- Física}
\degreedepartment{Departamento de Física}
\degreefaculty{Facultad de Ciencias}
\thesisyear{\number\year}
\thesisauthor{}
\thesistitle{}

% ----------------------------------------------------
% Paper-Based / Hybrid Thesis Macros
% ----------------------------------------------------

% Custom command to start an article-based chapter
\newcommand{\paperchapter}[4][]{%
    % #1 (optional): Short title for headers/TOC.
    % #2: Full Title of the Paper.
    % #3: Authors of the Paper.
    % #4: Journal citation / publication status.
    \ifcsvoid{pdf}
    {
        \ifstrempty{#1}
            {\chapter{#2}}
            {\chapter[#1]{#2}}
    }{
        \ifstrempty{#1}
            {\chapter{#2}}
            {\chapter[#1]{#2}}
    }
    
    \vspace{-1.5em}
    \begin{center}
        {\large\sffamily\textbf{Autores:} #3} \\
        \vspace{0.4em}
        {\small\itshape\sffamily #4}
    \end{center}
    \vspace{1.5em}
}

% Environment for the paper abstract
\newenvironment{paperabstract}{%
    \begin{quotation}
    \noindent\textbf{\sffamily Resumen del Artículo:} \itshape
}{%
    \end{quotation}
    \vspace{1.5em}
}

% ----------------------------------------------------
% Frontmatter Environments (Dedication, Acknowledgements)
% ----------------------------------------------------

\newenvironment{dedication}{%
    \cleardoublepage
    \pagestyle{empty}
    \vspace*{0.2\textheight}
    \begin{center}
    \itshape
}{%
    \end{center}
    \clearpage
}

\newenvironment{acknowledgements}{%
    \cleardoublepage
    \chapter*{Agradecimientos}
    \markboth{Agradecimientos}{Agradecimientos}
    \addcontentsline{toc}{chapter}{Agradecimientos}
    \onehalfspacing
}{%
    \clearpage
}

\newenvironment{abstractes}{%
    \cleardoublepage
    \chapter*{Resumen}
    \markboth{Resumen}{Resumen}
    \addcontentsline{toc}{chapter}{Resumen}
    \onehalfspacing
}{%
    \clearpage
}

\newenvironment{abstracten}{%
    \cleardoublepage
    \chapter*{Abstract}
    \markboth{Abstract}{Abstract}
    \addcontentsline{toc}{chapter}{Abstract}
    \onehalfspacing
}{%
    \clearpage
}

\newenvironment{contributions}{%
    \cleardoublepage
    \chapter*{Contribución de Coautores}
    \markboth{Contribución de Coautores}{Contribución de Coautores}
    \addcontentsline{toc}{chapter}{Contribución de Coautores}
    \onehalfspacing
}{%
    \clearpage
}

\endinput
