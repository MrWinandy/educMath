\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{exam}[2026/12/05 educMath: old name of educExam]

% Compatibility: educMath's exam class is now called educExam, so it no
% longer hides the standard CTAN "exam" class. Old documents that still
% say \documentclass{exam} keep working through this file. Replace
% {exam} by {educExam} in them; this file will be removed later.
\ClassWarningNoLine{exam}{%
	educMath: the class `exam' is now called `educExam'.\MessageBreak
	Please write \protect\documentclass{educExam}}
\LoadClassWithOptions{educExam}
