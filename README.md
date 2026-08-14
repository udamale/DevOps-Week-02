# DevOps Week 02

A hands-on DevOps practice project focused on **Terraform, Git, GitHub, branching, merging, and infrastructure as code (IaC)**.

## 📌 Project Overview

This project is part of my DevOps learning journey. It demonstrates how to manage infrastructure configuration using Terraform and how to manage source code using Git and GitHub.

The project also includes practical Git branching and merge-conflict resolution.

## 🛠️ Technologies Used

* Git
* GitHub
* Terraform
* HCL
* Infrastructure as Code (IaC)
* Linux / Git Bash

## 📂 Project Structure

```text
DevOps-Week-02/
│
├── main.tf
├── variable.tf
├── README.md
└── .gitignore
```

### File Description

| File          | Description                                              |
| ------------- | -------------------------------------------------------- |
| `main.tf`     | Contains the main Terraform infrastructure configuration |
| `variable.tf` | Contains Terraform input variables                       |
| `README.md`   | Project documentation                                    |
| `.gitignore`  | Files excluded from Git tracking                         |

## 🔀 Git Branching

This project uses Git branches to manage development.

Main branches used:

```text
main
 │
 └── dev1
```

The `dev1` branch is used for development and changes before merging them into `main`.

### Check Current Branch

```bash
git branch
```

### Create a New Branch

```bash
git checkout -b dev1
```

### Switch to Main

```bash
git checkout main
```

### Merge Dev1 into Main

```bash
git checkout main
git merge dev1
```

## ⚔️ Merge Conflict Resolution

If Git reports a conflict:

```text
CONFLICT (content): Merge conflict in main.tf
CONFLICT (content): Merge conflict in variable.tf
Automatic merge failed; fix conflicts and then commit the result.
```

Check the conflicted files:

```bash
git status
```

Open the files:

```bash
code main.tf
code variable.tf
```

Git will show conflict markers similar to:

```text
<<<<<<< HEAD
Code from main
=======
Code from dev1
>>>>>>> dev1
```

Manually select or combine the correct code and remove the conflict markers.

Then stage the resolved files:

```bash
git add main.tf
git add variable.tf
```

Check the status:

```bash
git status
```

Complete the merge:

```bash
git commit -m "Resolve merge conflict"
```

## 🚀 Terraform Setup

### 1. Check Terraform Installation

```bash
terraform version
```

### 2. Initialize Terraform

Run the following command from the project directory:

```bash
terraform init
```

### 3. Validate Configuration

```bash
terraform validate
```

### 4. Format Terraform Files

```bash
terraform fmt
```

### 5. Create Terraform Plan

```bash
terraform plan
```

### 6. Apply Configuration

Only apply the configuration after reviewing the plan:

```bash
terraform apply
```

### 7. Destroy Resources

If resources were created and you no longer need them:

```bash
terraform destroy
```

## 🔄 Git Workflow

The basic workflow used in this project is:

```text
Create / Clone Repository
          │
          ▼
       git pull
          │
          ▼
    Create Branch
          │
          ▼
      Make Changes
          │
          ▼
       git add
          │
          ▼
      git commit
          │
          ▼
       git push
          │
          ▼
    Create Pull Request
          │
          ▼
    Review Changes
          │
          ▼
    Merge into main
```

## 📋 Common Git Commands

### Check Status

```bash
git status
```

### View Branches

```bash
git branch
```

### View Commit History

```bash
git log --oneline
```

### Add Files

```bash
git add .
```

### Commit Changes

```bash
git commit -m "Update Terraform configuration"
```

### Push Branch

```bash
git push origin dev1
```

### Pull Latest Changes

```bash
git pull origin main
```

### Merge Branch

```bash
git merge dev1
```

## 🔐 Best Practices

* Do not commit passwords, API keys, or secrets.
* Use `.gitignore` for Terraform-generated files and sensitive local files.
* Always run `terraform fmt` before committing Terraform code.
* Run `terraform validate` before pushing changes.
* Review `terraform plan` before applying infrastructure changes.
* Use feature/development branches instead of making every change directly on `main`.
* Resolve merge conflicts carefully and test the final configuration.

## 🎯 Learning Objectives

Through this project, I am practicing:

* Git fundamentals
* GitHub repository management
* Branch creation and management
* Git merge operations
* Merge-conflict resolution
* Terraform fundamentals
* Infrastructure as Code
* Terraform file organization
* Git-based DevOps workflow

## 👨‍💻 Author

**Ganesh Udamale**

Aspiring **DevOps / Cloud Engineer**

## 📚 References

* [GitHub Documentation](https://docs.github.com/)
* [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)

---

⭐ If you find this project useful, feel free to explore the repository and follow my DevOps learning journey.
# DevOps-Week-02
