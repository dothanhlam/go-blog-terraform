.PHONY: start stop status destroy

# Extract resource IDs from Terraform output (suppressing errors if outputs don't exist yet)
EC2_ID := $(shell terraform output -raw ec2_instance_id 2>/dev/null)
RDS_ID := $(shell terraform output -raw rds_instance_identifier 2>/dev/null)

status:
	@echo "Checking status..."
	@if [ -z "$(EC2_ID)" ]; then \
		echo "Resources not found in Terraform output. Did you run 'terraform apply'?"; \
	else \
		echo "EC2 Instance: $(EC2_ID)"; \
		aws ec2 describe-instances --instance-ids $(EC2_ID) --query "Reservations[*].Instances[*].State.Name" --output text; \
		echo "RDS Instance: $(RDS_ID)"; \
		aws rds describe-db-instances --db-instance-identifier $(RDS_ID) --query "DBInstances[*].DBInstanceStatus" --output text; \
	fi

stop:
	@echo "Stopping resources..."
	@if [ -z "$(EC2_ID)" ]; then \
		echo "Error: Could not find resource IDs. Is the infrastructure deployed?"; \
	else \
		echo "Stopping EC2 instance $(EC2_ID)..."; \
		aws ec2 stop-instances --instance-ids $(EC2_ID); \
		echo "Stopping RDS instance $(RDS_ID)..."; \
		aws rds stop-db-instance --db-instance-identifier $(RDS_ID); \
	fi

start:
	@echo "Starting resources..."
	@if [ -z "$(EC2_ID)" ]; then \
		echo "Error: Could not find resource IDs. Is the infrastructure deployed?"; \
	else \
		echo "Starting EC2 instance $(EC2_ID)..."; \
		aws ec2 start-instances --instance-ids $(EC2_ID); \
		echo "Starting RDS instance $(RDS_ID)..."; \
		aws rds start-db-instance --db-instance-identifier $(RDS_ID); \
	fi

destroy:
	terraform destroy
