# Security publication review — REQUIRED

Before any public push, inspect EVERY file and its Git history. Verify:

- [ ] Source ownership and permission to publish under the chosen OSS license
- [ ] No Broker, I05/I06, D2, SCM, machine-specific SID, keys, policies, or credentials
- [ ] Worker source hash equals the locally pinned R13F SHA-256
- [ ] No private or proprietary dependencies
- [ ] GitHub Actions workflow runs only in trusted ephemeral CI environments
- [ ] No claim that unsigned CI builds satisfy R13D, SAC, or production admission
- [ ] MFA, review roles, release approvers established
- [ ] OSI-approved license and real open-source release are in place

STOP PUBLICATION until all review items are completed.
