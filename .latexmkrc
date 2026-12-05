# latexmk settings for educMath documents.
# Copy to ~/.latexmkrc (or next to a document) to use them everywhere.
# Exams need several runs for the point totals (totcount); latexmk reruns
# pdflatex until the .aux file stops changing.
$pdf_mode = 1;          # pdflatex
$max_repeat = 6;
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
