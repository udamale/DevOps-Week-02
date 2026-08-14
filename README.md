# DevOps Week 02

A hands-on DevOps learning project focused on **Git, GitHub, Terraform, branching, merging, merge-conflict resolution, and Infrastructure as Code (IaC)**.

---

## 📌 Project Overview

This project demonstrates a practical Git and Terraform workflow.

The project includes two development scenarios:

* **Dev1:** Git branch merging and merge-conflict resolution.
* **Dev2:** Create a development branch from `main`, modify Terraform files, push the branch to GitHub, and merge it back into `main`.

The overall workflow is:

```text
main
 │
 ├──────────────► dev1
 │                 │
 │                 ├── Modify files
 │                 ├── Commit
 │                 ├── Merge into main
 │                 └── Resolve conflicts if required
 │
 └──────────────► dev2
                   │
                   ├── Modify main.tf
                   ├── Modify variable.tf
                   ├── Commit
                   ├── Push dev2
                   └── Merge dev2 → main
```

GitHub's recommended workflow uses branches to isolate changes from `main`, followed by review and merging.

---

# 🛠️ Technologies Used

* Git
* GitHub
* Terraform
* HCL
* Infrastructure as Code (IaC)
* Git Bash
* Linux / Windows

---

# 📂 Project Structure

```text
DevOps-Week-02/
│
├── main.tf
├── variable.tf
├── README.md
└── .gitignore
```

| File          | Description                  |
| ------------- | ---------------------------- |
| `main.tf`     | Main Terraform configuration |
| `variable.tf` | Terraform input variables    |
| `README.md`   | Project documentation        |
| `.gitignore`  | Files excluded from Git      |

---

# 🔀 Git Branching Strategy

The project uses the following branches:

```text
main
 │
 ├── dev1
 │
 └── dev2
```

### Branch Purpose

| Branch | Purpose                                    |
| ------ | ------------------------------------------ |
| `main` | Main/stable branch                         |
| `dev1` | Git merge and conflict-resolution practice |
| `dev2` | Terraform development and merge practice   |

A branch created from `main` starts as a snapshot of `main` at that point, allowing development without immediately changing `main`.

---

# 1️⃣ Clone the Repository

Clone the repository:

```bash
git clone https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
```

Enter the project:

```bash
cd DevOps-Week-02
```

Check the repository:

```bash
git status
```

---

# 2️⃣ Get Latest `main`

Switch to `main`:

```bash
git checkout main
```

Pull the latest changes:

```bash
git pull origin main
```

Check the branch:

```bash
git branch
```

Expected:

```text
* main
```

---

# 🌿 DEV1 PROCESS — Merge Conflict Practice

## 3️⃣ Create `dev1`

Create and switch to the `dev1` branch:

```bash
git checkout -b dev1
```

Or:

```bash
git switch -c dev1
```

Check:

```bash
git branch
```

Expected:

```text
* dev1
  main
```

---

## 4️⃣ Modify Terraform Files on `dev1`

Modify:

```text
main.tf
variable.tf
```

For example:

```bash
code main.tf
```

and:

```bash
code variable.tf
```

Make your required changes and save the files.

---

## 5️⃣ Check Changes

```bash
git status
```

View the changes:

```bash
git diff
```

---

## 6️⃣ Add and Commit Changes

```bash
git add main.tf variable.tf
```

Commit:

```bash
git commit -m "Update Terraform configuration on dev1"
```

---

## 7️⃣ Push `dev1`

```bash
git push -u origin dev1
```

Now GitHub contains:

```text
main
dev1
```

---

# 🔀 DEV1 — Merge into `main`

Switch to `main`:

```bash
git checkout main
```

Get the latest changes:

```bash
git pull origin main
```

Merge `dev1`:

```bash
git merge dev1
```

If there are no conflicts, the merge will complete.

---

# ⚔️ DEV1 — Merge Conflict Resolution

If Git reports:

```text
CONFLICT (content): Merge conflict in main.tf
CONFLICT (content): Merge conflict in variable.tf

Automatic merge failed; fix conflicts and then commit the result.
```

Check the status:

```bash
git status
```

You may see:

```text
both modified: main.tf
both modified: variable.tf
```

---

## 8️⃣ Open the Conflicted Files

Open:

```bash
code main.tf
```

and:

```bash
code variable.tf
```

Git may show:

```text
<<<<<<< HEAD
Code from main
=======
Code from dev1
>>>>>>> dev1
```

### Meaning

```text
<<<<<<< HEAD
```

Beginning of the current `main` version.

```text
=======
```

Separator between the two versions.

```text
>>>>>>> dev1
```

End of the `dev1` version.

---

## 9️⃣ Manually Resolve the Conflict

Choose the correct code or combine both versions.

For example:

```hcl
resource "example" "demo" {
  name = "devops-project"
}
```

Remove all conflict markers:

```text
<<<<<<< HEAD
=======
>>>>>>> dev1
```

Do this for:

```text
main.tf
variable.tf
```

---

## 🔟 Check the Resolved Files

Run:

```bash
git diff --check
```

Then:

```bash
git diff
```

Make sure there are no conflict markers remaining.

---

## 1️⃣1️⃣ Stage the Resolved Files

```bash
git add main.tf variable.tf
```

Check:

```bash
git status
```

---

## 1️⃣2️⃣ Complete the Merge

```bash
git commit -m "Resolve merge conflict between main and dev1"
```

The `dev1` changes are now merged into `main`.

---

# 🌿 DEV2 PROCESS — Terraform Development

Now we create another development branch from the latest `main`.

---

## 1️⃣3️⃣ Update `main`

Make sure you are on `main`:

```bash
git checkout main
```

Pull the latest version:

```bash
git pull origin main
```

---

## 1️⃣4️⃣ Create `dev2`

Create the development branch:

```bash
git checkout -b dev2
```

Or:

```bash
git switch -c dev2
```

Check:

```bash
git branch
```

Expected:

```text
* dev2
  main
```

---

# 📝 DEV2 — Modify `main.tf`

Open:

```bash
code main.tf
```

Make the required Terraform changes.

Save the file.

Check the changes:

```bash
git diff main.tf
```

---

# 📝 DEV2 — Modify `variable.tf`

Open:

```bash
code variable.tf
```

Make the required changes.

Save the file.

Check:

```bash
git diff variable.tf
```

---

# 🧪 Terraform Validation

Before committing, format the Terraform files:

```bash
terraform fmt
```

Validate the configuration:

```bash
terraform validate
```

If validation succeeds, continue with Git.

---

# 📋 Check Git Status

```bash
git status
```

Expected:

```text
On branch dev2

Changes not staged for commit:
    modified: main.tf
    modified: variable.tf
```

---

# ➕ Add the Modified Files

```bash
git add main.tf variable.tf
```

Or:

```bash
git add .
```

Check:

```bash
git status
```

---

# 💾 Commit Changes on `dev2`

```bash
git commit -m "Update Terraform configuration on dev2"
```

---

# ☁️ Push `dev2` to GitHub

```bash
git push -u origin dev2
```

GitHub now contains:

```text
main
dev1
dev2
```

---

# 🔀 Merge `dev2` into `main`

Switch to `main`:

```bash
git checkout main
```

Update `main`:

```bash
git pull origin main
```

Merge:

```bash
git merge dev2
```

If there are no conflicts, the merge will complete.

---

# ⚔️ If `dev2` Has a Merge Conflict

Git may show:

```text
CONFLICT (content): Merge conflict in main.tf
CONFLICT (content): Merge conflict in variable.tf
```

Check:

```bash
git status
```

Open the files:

```bash
code main.tf
code variable.tf
```

Resolve the conflicts manually.

Then:

```bash
git add main.tf variable.tf
```

Complete the merge:

```bash
git commit -m "Merge dev2 into main"
```

---

# 🚀 Push Updated `main`

After the merge:

```bash
git push origin main
```

Now the `dev2` Terraform changes are available in the remote `main` branch.

---

# 🔄 Complete Project Workflow

```text
                         GitHub
                           │
                           ▼
                         main
                           │
             ┌─────────────┴─────────────┐
             │                           │
             ▼                           ▼
           dev1                         dev2
             │                           │
       Modify files                Modify main.tf
             │                    Modify variable.tf
             │                           │
          Commit                     Commit
             │                           │
          Push dev1                 Push dev2
             │                           │
             ▼                           ▼
        Merge → main                Merge → main
             │                           │
             ▼                           ▼
       Resolve conflict             Resolve conflict
       if required                  if required
             │                           │
             └─────────────┬─────────────┘
                           ▼
                         main
                           │
                           ▼
                    Push to GitHub
```

---

# 📊 Dev1 vs Dev2

| Feature              | `dev1`                  | `dev2`                |
| -------------------- | ----------------------- | --------------------- |
| Purpose              | Merge/conflict practice | Terraform development |
| Created from         | `main`                  | Latest `main`         |
| Modify `main.tf`     | Yes                     | Yes                   |
| Modify `variable.tf` | Yes                     | Yes                   |
| Commit               | Yes                     | Yes                   |
| Push to GitHub       | Yes                     | Yes                   |
| Merge into `main`    | Yes                     | Yes                   |
| Conflict resolution  | Practice                | If required           |

---

# 🔧 Common Git Commands

### Check Status

```bash
git status
```

### Show Branches

```bash
git branch
```

### Create Branch

```bash
git checkout -b dev2
```

### Switch Branch

```bash
git checkout main
```

### Pull

```bash
git pull origin main
```

### Add Files

```bash
git add .
```

### Commit

```bash
git commit -m "Your commit message"
```

### Push Branch

```bash
git push -u origin dev2
```

### Merge

```bash
git merge dev2
```

### View Commit History

```bash
git log --oneline --graph --all
```

---

# 🏗️ Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Format files:

```bash
terraform fmt
```

Validate configuration:

```bash
terraform validate
```

Create execution plan:

```bash
terraform plan
```

Apply infrastructure:

```bash
terraform apply
```

Destroy infrastructure:

```bash
terraform destroy
```

---

# 🔐 Best Practices

* Keep `main` stable.
* Create development branches for changes.
* Pull the latest `main` before creating a new branch.
* Use meaningful commit messages.
* Review changes using `git diff`.
* Run `terraform fmt`.
* Run `terraform validate`.
* Never commit passwords, API keys, or secrets.
* Resolve merge conflicts carefully.
* Use Pull Requests for team collaboration.
* Merge only tested changes into `main`.

GitHub's documented workflow is to create a branch, make and commit changes, open a pull request, review the changes, and merge them into `main`.

---

# 🎯 Learning Objectives

This project helps practice:

* Git fundamentals
* GitHub repository management
* Branch creation
* Branch switching
* Git commits
* Git push and pull
* Git merge
* Merge-conflict resolution
* Terraform configuration
* Terraform variables
* Infrastructure as Code
* DevOps development workflow
* GitHub collaboration workflow

---

# 👨‍💻 Author

**Ganesh Udamale**

Aspiring **DevOps / Cloud Engineer**

---

# 📚 References

* [GitHub Documentation](https://docs.github.com/)
* [Git Documentation](https://git-scm.com/docs)
* [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)

---

⭐ **DevOps Week 02 — Git + GitHub + Terraform Practice**

