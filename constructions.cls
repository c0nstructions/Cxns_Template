\NeedsTeXFormat{LaTeX2e}
\LoadClass[12pt,a4paper,twoside]{article}
\ProvidesClass{constructions}[2026/02/20 v1.1]
%\documentclass[12pt,a4paper,twoside]{article}

%%%%%%%%%%%%
% PACKAGES %
%%%%%%%%%%%%

\usepackage[T1]{fontenc}
\usepackage{tabularx, colortbl}
% \usepackage[english]{babel}
\usepackage[margin=3cm]{geometry}
% \usepackage{newtxtext,newtxmath}
\usepackage{xcolor}
\definecolor{ochre}{RGB}{204, 119, 34}
\usepackage[colorlinks=true,linkcolor=black,citecolor=black,filecolor=magenta,urlcolor=ochre]{hyperref}

\usepackage[final,nopatch=footnote]{microtype}

\usepackage{
	enumitem,
	multicol,
	multirow,
	linguex,
	amssymb,
	stmaryrd,
	natbib,
	amsmath,
	booktabs,
	calculator,
	verbatim,
	titling,
	fontspec,
	changepage,
	float
}

% Paper license
\usepackage[
    type={CC},
    modifier={by},
    version={4.0},
]{doclicense}

% set bibliography style
\bibliographystyle{unified}
\setcitestyle{aysep={},notesep={: }}

% heading font:
\newfontfamily\headingfont[]{IBM Plex Sans}

% main font:
\usepackage{CharisSIL}

% packages:
\usepackage[]{titlesec}
\usepackage[hang]{footmisc}
\usepackage[nocenter]{qtree}
\usepackage[normalem]{ulem}
\usepackage{graphicx}
\usepackage{fancyhdr}


\setlength{\bibsep}{0.0pt}


\setlength{\intextsep}{4pt plus 2pt minus 2pt}
%\setlength{\parindent}{0em}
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

\titleformat*{\section}{\large\bfseries\headingfont}
\titleformat*{\subsection}{\normalsize\bfseries\headingfont}
\titlespacing*{\section}{0em}{15pt}{10pt}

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

% enumitem package seems to override this
% behavior, so we also add
% (thanks to https://tex.stackexchange.com/questions/43331/control-vertical-space-before-and-after-verbatim-environment)
\AtBeginEnvironment{verbatim}{\setlist[trivlist]{nolistsep}}

% for citations in genitive
\newcommand{\citegen}[1]{\citeauthor{#1}'s (\citeyear{#1})}