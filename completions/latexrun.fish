complete -c latexrun -d "LaTeX file" -k -r -f -a '(__fish_complete_suffix ".tex")'
complete -c latexrun -l latex-cmd --require-parameter -d "Latex cmd" -a "lualatex xelatex pdflatex latex" -f
complete -c latexrun -l latex-args --require-parameter -d "Latex args" -a "--shell-escape" -f
complete -c latexrun -l bibtex-cmd --require-parameter -d "bibtex cmd" -a "biber" -f
