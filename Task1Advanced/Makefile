.PHONY: up down init plan apply destroy shell logs fmt

# ============================================
# Управление стендом
# ============================================
up:
	docker compose up -d --build
	docker cp . tofu:/workspace/
	docker cp .tofurc tofu:/root/.tofurc

down:
	docker compose down -v

# ============================================
# Форматирование кода
# ============================================
fmt:
	docker exec tofu tofu fmt -recursive /workspace

# ============================================
# Dev окружение
# ============================================
init:
	docker exec tofu tofu -chdir=/workspace/envs/dev init

plan:
	docker exec  tofu tofu -chdir=/workspace/envs/dev plan

apply:
	docker exec  tofu tofu -chdir=/workspace/envs/dev apply -auto-approve

state-list:
	docker exec  tofu tofu -chdir=/workspace/envs/dev state list

detail:
	docker exec  tofu tofu -chdir=/workspace/envs/dev state show module.vm.aws_instance.vm

destroy:
	docker exec  tofu tofu -chdir=/workspace/envs/dev destroy -auto-approve

# ============================================
# Stage окружение
# ============================================
stage-init:
	docker exec  tofu tofu -chdir=/workspace/envs/stage init

stage-plan:
	docker exec  tofu tofu -chdir=/workspace/envs/stage plan

stage-apply:
	docker exec  tofu tofu -chdir=/workspace/envs/stage apply -auto-approve

stage-state-list:
	docker exec  tofu tofu -chdir=/workspace/envs/stage state list

stage-detail:
	docker exec  tofu tofu -chdir=/workspace/envs/stage state show module.vm.aws_instance.vm

stage-destroy:
	docker exec  tofu tofu -chdir=/workspace/envs/stage destroy -auto-approve

# ============================================
# Prod окружение
# ============================================
prod-init:
	docker exec  tofu tofu -chdir=/workspace/envs/prod init

prod-plan:
	docker exec  tofu tofu -chdir=/workspace/envs/prod plan

prod-apply:
	docker exec  tofu tofu -chdir=/workspace/envs/prod apply -auto-approve

prod-destroy:
	docker exec  tofu tofu -chdir=/workspace/envs/prod destroy -auto-approve

prod-state-list:
	docker exec  tofu tofu -chdir=/workspace/envs/prod state list

prod-detail:
	docker exec  tofu tofu -chdir=/workspace/envs/prod state show module.vm.aws_instance.vm
# ============================================
# SSH-ключи
# ============================================
ssh:
	#docker exec  tofu sh -c "ssh-keygen -t rsa -b 2048 -f /root/.ssh/id_rsa -N ''"
	docker exec tofu sh -c "rm -f /root/.ssh/id_rsa /root/.ssh/id_rsa.pub && ssh-keygen -t rsa -b 2048 -f /root/.ssh/id_rsa -N ''"
	#docker exec tofu sh -c "ssh-keygen -t rsa -b 2048 -f /root/.ssh/id_rsa -N ''"

ssh-check:
	docker exec  tofu cat /root/.ssh/id_rsa.pub

ssh-stage:
	docker exec tofu sh -c "rm -f /root/.ssh/stage_key /root/.ssh/stage_key.pub && ssh-keygen -t rsa -b 2048 -f /root/.ssh/stage_key -N ''"
	#docker exec  tofu sh -c "ssh-keygen -q -t rsa -b 2048 -f /root/.ssh/stage_key -N '' -f"

ssh-stage-check:
	docker exec  tofu cat /root/.ssh/stage_key.pub

ssh-prod:
	#docker exec  tofu sh -c "ssh-keygen -q -t rsa -b 2048 -f /root/.ssh/prod_key -N '' -f"
	docker exec tofu sh -c "rm -f /root/.ssh/prod_key /root/.ssh/prod_key.pub && ssh-keygen -t rsa -b 2048 -f /root/.ssh/prod_key -N ''"


ssh-prod-check:
	docker exec  tofu cat /root/.ssh/prod_key.pub