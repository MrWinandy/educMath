\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{designBase}[2026/12/04 Base design]


\LoadClass[a4paper, 11pt, oneside, BCOR=0mm, DIV=15]{scrbook} %a4paper; landscape

\RequirePackage{lmodern}
\RequirePackage[T1]{fontenc}
%\RequirePackage[french]{babel}
\RequirePackage{scrlayer-scrpage}
\RequirePackage{graphicx}
\RequirePackage{enumitem}

\setlist[itemize,1]{label=\textasteriskcentered)}

\RequirePackage{ifthen}
\RequirePackage{titling}
\RequirePackage{array}
\RequirePackage{setspace}
\RequirePackage{multicol}
\RequirePackage{marginnote}

%\RequirePackage{kpfonts}
\RequirePackage{JWImports}
\RequirePackage{JWColors}
\RequirePackage{JWBoxes}
\RequirePackage{JWExercices}
\RequirePackage{JWFormats}
\RequirePackage{JWLists}


\renewcommand{\leq}{\leqslant}
\renewcommand{\geq}{\geqslant}


%BEGIN_FOLD %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Square root
% Square root with a small hook at the end of the bar.
% (Was only in course.cls; now the same in courses, exams and TV.)
\RequirePackage{letltxmacro}
\let\oldr@@t\r@@t
\def\r@@t#1#2{%
	\setbox0=\hbox{$\oldr@@t#1{#2\,}$}\dimen0=\ht0
	\advance\dimen0-0.2\ht0
	\setbox2=\hbox{\vrule height\ht0 depth -\dimen0}%
	{\box0\lower0.4pt\box2}}
\LetLtxMacro{\oldsqrt}{\sqrt}
\renewcommand*{\sqrt}[2][\ ]{\oldsqrt[#1]{#2}}
%END_FOLD
