# GCP PostgreSQL Terraform Configuration

PostgreSQL setup for GCP using Cloud SQL for E2B

## Prerequisites

1. **GCP Project**
2. **Required APIs**:
   ```bash
   gcloud services enable sqladmin.googleapis.com
   gcloud services enable secretmanager.googleapis.com
   ```
3. **Authentication**: 
   ```bash
   gcloud auth application-default login
   ```

## Quick Setup

1. **Complete setup**:
   ```bash
   make setup
   ```

2. **Plan deployment**:
   ```bash
   make plan
   ```

3. **Deploy**:
   ```bash
   make apply
   ```

## Configuration

- **Database**: `e2bdb`
- **User**: `postgres` (required - E2B migrations expect this user)
- **Region**: `us-east4`
- **Zone**: `us-east4-b`
- **Instance Type**: `db-f1-micro` (cheapest option)

## Cost Optimization

- Uses smallest instance tier (db-f1-micro)
- Minimal disk size (10GB HDD)
- Disabled auto-resize and expensive features
- No Point-in-Time Recovery

## Security

- Password stored in Google Secret Manager
- Network access configurable via `authorized_networks`
- Default: open to internet (0.0.0.0/0) - restrict for production

## Available Commands

Run `make help` to see all available commands:
- `make setup` - Complete setup (init + upgrade + validate)
- `make plan` - Plan deployment
- `make apply` - Apply changes
- `make destroy` - Destroy infrastructure
- `make password` - Get database password from Secret Manager

## Connection Info

After deployment, retrieve connection details:
```bash
terraform output
```

Get password from Secret Manager:
```bash
make password
```

## Cleanup

```bash
make destroy
```
