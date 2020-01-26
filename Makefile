report: Report.md style.css
	pandoc -s -o report-on_quality_estimation-`date +%Y%m%d`.pdf Report.md

report.html: Report.md style.css
	pandoc -s -o report-on_quality_estimation-`date +%Y%m%d`.html Report.md --css style.css
