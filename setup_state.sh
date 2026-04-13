#!/bin/bash
# ─────────────────────────────────────────────────────────────
#  setup_state.sh
#  Run this ONCE before terraform init.
#  Creates the S3 bucket and DynamoDB table for remote state.
# ─────────────────────────────────────────────────────────────

set -e

# ── EDIT THIS — must be globally unique ──────────────────────
JAGGI_DEVOPS_PRO_1="yourname-devops-p1-tfstate"
REGION="us-east-1"
# ─────────────────────────────────────────────────────────────

echo "Creating S3 bucket: $JAGGI_DEVOPS_PRO_1"
aws s3api create-bucket \
  --bucket "$JAGGI_DEVOPS_PRO_1" \
  --region "$REGION"

echo "Enabling versioning..."
aws s3api put-bucket-versioning \
  --bucket "$JAGGI_DEVOPS_PRO_1" \
  --versioning-configuration Status=Enabled

echo "Blocking all public access..."
aws s3api put-public-access-block \
  --bucket "$JAGGI_DEVOPS_PRO_1" \
  --public-access-block-configuration \
    "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"

echo "Creating DynamoDB lock table..."
aws dynamodb create-table \
  --table-name terraform-lock \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region "$REGION"

echo ""
echo "✅  Done! Now:"
echo "    1. Open terraform/main.tf"
echo "    2. Replace REPLACE-WITH-YOUR-BUCKET-NAME with: $JAGGI_DEVOPS_PRO_1"
echo "    3. Run: cd terraform && terraform init"
