#!/bin/bash
# ─────────────────────────────────────────────────────────────
#  setup_state.sh
#  Run this ONCE before terraform init.
#  Creates the S3 bucket and DynamoDB table for remote state.
# ─────────────────────────────────────────────────────────────

set -e

# ── EDIT THIS — must be globally unique ──────────────────────
BUCKET_NAME="jaggi-devops-project1-tfstate"
REGION="ap-south-1"
# ─────────────────────────────────────────────────────────────

echo "Creating S3 bucket: $BUCKET_NAME"
aws s3api create-bucket \
  --bucket "$BUCKET_NAME" \
  --region "$REGION" \
  --create-bucket-configuration LocationConstraint="$REGION"

echo "Enabling versioning..."
aws s3api put-bucket-versioning \
  --bucket "$BUCKET_NAME" \
  --versioning-configuration Status=Enabled

echo "Blocking all public access..."
aws s3api put-public-access-block \
  --bucket "$BUCKET_NAME" \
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
echo "    2. Replace REPLACE-WITH-YOUR-BUCKET-NAME with: $BUCKET_NAME"
echo "    3. Run: cd terraform && terraform init"