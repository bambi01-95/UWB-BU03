SRC = DEVELOPER.md
DST = LOG.md

move_one_task:
	@echo ">>> Moving first TODO task from $(SRC) to $(DST)"
	@task=$$(awk '/^## TODO/{flag=1;next} /^## /{flag=0} flag && /^- task:/{print; exit}' $(SRC)); \
	if [ -n "$$task" ]; then \
		echo "$$task" >> $(DST); \
		awk -v t="$$task" 'BEGIN{flag=0} \
		/^## TODO/{flag=1;print;next} \
		/^## /{flag=0} \
		!(flag && $$0==t)' $(SRC) > tmp && mv tmp $(SRC); \
		echo ">>> Moved: $$task"; \
	else \
		echo "No task found."; \
	fi
