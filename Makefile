# Makefile
# Runs the word-count analysis pipeline (replaces runall.sh)
# usage: make all   -> run the whole analysis
#        make clean -> delete everything the pipeline made

.PHONY : all clean

all : report/count_report.html

# 3.1 The first rule, repeated for 3.3
results/isles.dat : data/isles.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/isles.txt --output_file=results/isles.dat

results/abyss.dat : data/abyss.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/abyss.txt --output_file=results/abyss.dat

results/last.dat : data/last.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/last.txt --output_file=results/last.dat

results/sierra.dat : data/sierra.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=data/sierra.txt --output_file=results/sierra.dat

# 3.2 A rule that uses another rule's output, repeated for 3.3
results/figure/isles.png : results/isles.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/isles.dat --output_file=results/figure/isles.png

results/figure/abyss.png : results/abyss.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/abyss.dat --output_file=results/figure/abyss.png

results/figure/last.png : results/last.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/last.dat --output_file=results/figure/last.png

results/figure/sierra.png : results/sierra.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=results/sierra.dat --output_file=results/figure/sierra.png

# 3.4: render the report from the four figures
report/count_report.html : report/count_report.qmd results/figure/isles.png results/figure/abyss.png results/figure/last.png results/figure/sierra.png
	quarto render report/count_report.qmd

# 3.5: delete everything the pipeline made (keeps the README.md files)
clean :
	rm -f results/isles.dat results/abyss.dat results/last.dat results/sierra.dat
	rm -f results/figure/isles.png results/figure/abyss.png results/figure/last.png results/figure/sierra.png
	rm -f report/count_report.html
	rm -rf report/count_report_files