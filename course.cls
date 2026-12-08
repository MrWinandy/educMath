\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{course}[2026/12/04 Cours]

\RequirePackage{JWClassCommon} % defaults, shared options, \classe, \saison, footer

\JWDeclareCommonOptions{LMA.png}
\DeclareOptionX{oldTheme}{\ClassWarning{course}{Option oldTheme is no longer supported and is ignored}}
\ProcessOptionsX

\LoadClass{designBase} %a4paper; landscape

\newcommand{\highlight}[1]{{\color{\baseColor!80!black} #1}}

\linespread{1.2}

%BEGIN_FOLD%---------------------- Headline/Footline
\def\JWlogoheight{1cm}
\JWSetupPage
\KOMAoptions{headsepline=.5pt}
\setkomafont{headsepline}{\color{\scriptcolor}}

\ihead{\laClasse}
\ohead{\scshape \thepage}

\cfoot{\laSaison}
%END_FOLD

\JWLoadTheme % theme=... option, see JWClassCommon.sty
