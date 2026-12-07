\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{constructions}[2026/12/07 v1.4]
\LoadClass[12pt,a4paper,twoside]{article}


%%%%%%%%%%%%
% PACKAGES %
%%%%%%%%%%%%

\usepackage{tabularx, colortbl}
\usepackage[margin=3cm]{geometry}
\usepackage{xcolor}
\definecolor{ochre}{RGB}{204, 119, 34}
\usepackage[colorlinks=true,linkcolor=black,citecolor=black,filecolor=magenta,urlcolor=ochre]{hyperref}

% suppress compatibility warning between
% microtype and the LaTeX kernel in Overleaf's TeX Live 2025 installation.
\usepackage{silence}
\WarningFilter{latex}{Command \showhyphens}
\usepackage[final,nopatch=footnote]{microtype}

\usepackage{
	enumitem,
	multicol,
	multirow,
	linguex,
	amsmath,
	booktabs,
	calculator,
	verbatim,
	titling,
	fontspec,
	changepage,
	float
}

% Unicode mathematics for tagged PDF
\usepackage{unicode-math}
\setmathfont{Latin Modern Math}

% package for citations
\usepackage{csquotes}
\usepackage[backend=biber,
                style=unified,
                maxcitenames=3,
                maxbibnames=99, natbib=true]{biblatex}
\addbibresource{bibliography.bib}

% Paper license
\usepackage[
    hyperxmp=false,
    type={CC},
    modifier={by},
    version={4.0},
]{doclicense}

% Citation punctuation is supplied by unified.

% heading font:
\newfontfamily\headingfont[Extension=.otf,UprightFont=*-Regular,BoldFont=*-Bold,ItalicFont=*-Italic,BoldItalicFont=*-BoldItalic]{IBMPlexSans}

% main font:
\usepackage{CharisSIL}

% packages:
\usepackage[hang]{footmisc}
\usepackage[nocenter]{qtree}
\usepackage[normalem]{ulem}
\usepackage{graphicx}
\usepackage{fancyhdr}


\setlength{\bibitemsep}{0pt}
\setlength{\bibparsep}{0pt}


\setlength{\intextsep}{4pt plus 2pt minus 2pt}
\setlength{\parskip}{2pt}
\setlength{\parindent}{1em}
\renewcommand{\firstrefdash}{}
\linespread{1}

\newcommand{\ii}{\={i}}
\newcommand{\red}[1]{\textcolor{red}{#1}}
\newcommand{\Reference}{\\ \textcolor{white}{.}\hfill}

% header style for all but first page
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}

% header style for first page
\fancypagestyle{plain}{%
  \fancyhf{}% clear all header and footer fields
  \renewcommand{\footrulewidth}{0.4pt}
  \lfoot{\sffamily \footnotesize \textbf{Corresponding author(s):} \correspondingauthor}
  \rfoot{\thepage}%
}


% set head height
\setlength{\headheight}{14.49998pt}


% Preserve section typography using the standard sectioning interface.
\makeatletter
\renewcommand\section{\@startsection{section}{1}{0em}{-15pt}{10pt}{\normalfont\large\bfseries\headingfont}}
\renewcommand\subsection{\@startsection{subsection}{2}{0em}{-3.25ex plus -1ex minus -.2ex}{1.5ex plus .2ex}{\normalfont\normalsize\bfseries\headingfont}}
\makeatother

% Table descriptions: add the public alt key when the native table opens.
\ExplSyntaxOn
\tl_new:N \l__cx_table_alt_tl
\bool_new:N \g__cx_table_alt_used_bool
\NewDocumentCommand\TableAlt{m}
  {\tl_set:Nn \l__cx_table_alt_tl {#1}
   \bool_gset_false:N \g__cx_table_alt_used_bool}
\cs_new_protected:Npn \cx_table_begin_with_alt:n #1
  {
    \tl_if_empty:NTF \l__cx_table_alt_tl
      {\cx_original_struct_begin:n {#1}}
      {
        \bool_if:NTF \g__cx_table_alt_used_bool
          {\cx_original_struct_begin:n {#1}}
          {
            \tl_if_eq:nnTF {#1}{tag=\l__tbl_tabletag_tl}
              {\cx_original_struct_begin:n {#1,alt=\l__cx_table_alt_tl}
               \bool_gset_true:N \g__cx_table_alt_used_bool}
              {\cx_original_struct_begin:n {#1}}
          }
      }
  }
\AddToHook{begindocument/end}
  {\cs_gset_eq:NN \cx_original_struct_begin:n \tag_struct_begin:n
   \cs_gset_eq:NN \tag_struct_begin:n \cx_table_begin_with_alt:n}
\AddToHook{env/table/end}
  {\tl_if_empty:NF \l__cx_table_alt_tl
    {\bool_if:NF \g__cx_table_alt_used_bool
      {\ClassError{constructions}{Table~ALT~text~not~attached}
        {The~native~table~tag~was~not~recognized.}}}}
\ExplSyntaxOff
% get the volume number:
\SUBTRACT{\the\year}{2008}{\volume}

% for vertical centering text in tabularx X column
\renewcommand\tabularxcolumn[1]{m{#1}}

% column types for tabularx
\newcolumntype{L}{>{\raggedright\arraybackslash}X}
\newcolumntype{R}{>{\raggedleft\arraybackslash}X}
\newcolumntype{C}{>{\centering\arraybackslash}X}

\usepackage{caption}
\captionsetup{font=footnotesize}


% no vertical space in lists
\setlist{nosep}

% remove vertical space after verbatim environment
\usepackage{etoolbox}
\makeatletter
\preto{\@verbatim}{\topsep=0pt \partopsep=0pt }
\makeatother

% for citations in genitive
\newcommand{\citegen}[1]{\citeauthor{#1}'s (\citeyear{#1})}
