# VERSIONING SCHEME

## Rules

* There is one and only one versioning scheme.
* Be clear.
* Stick to the standards.

---

## Format

The official format is:

**`x.y.z-FIX{[-devtype1+devtype2...]}{~git}-date`**

> Example: **`0.0.0a-DEV-pregit+kernel+boot~git20251021`**

---

## Meaning Breakdown

Before using the format, it’s important to understand what each part means:

| Segment | Description |
|----------|-------------|
| **x.y.z** | Standard version numbering: **Major**, **Minor**, and **Patch**. |
| **-FIX** | Development stage or release type suffix. See [Fix Type Suffixes](#fix-type-suffixes). |
| **{[-devtype1+devtype2...] }** | List of modules added, fixed, or removed. Use `-` before a module name if it was removed. |
| **{~git}** | Indicates a Git build snapshot. Avoid in stable releases. |
| **-date** | Date of build using YYYYMMDD format |

---

## Fix Type Suffixes

These suffixes describe the purpose or stability of a version.

| Suffix | Use Case |
|---------|-----------|
| **FIX** | Bug fixes. No feature additions, only corrections. |
| **STABLE** | Release-ready. Considered safe and tested. |
| **REFACTOR** | Code was improved or reorganized without changing behavior. |
| **DEV** | Actively in development; may be unstable. |
| **MOD** | Custom modifications or downstream variants. |
| **GIT** | Built directly from a Git commit or pre-commit state. |

---

## Examples

| Version | Description |
|----------|-------------|
| `0.0.0a-DEV-pregit+kernel+boot~git` | Development build before first Git commit, modified or added `kernel` and `boot` modules. |
| `0.0.0-FIX+vfs-drivers` | Fix commit addressing issues in the `vfs` module and removing the `drivers` module. |
| `1.0.0-MOD~git` | Custom kernel based on the mainline Git build. |

---

## Notes

* Always bump **Major** when adding, modifying, or removing crucial APIs or ABIs.  
* Bump **Minor** when adding or modifying features in a backward-compatible way (e.g., optimizations).  
* Bump **Patch** for small or minimal fixes.  
* Include module tags only if the version specifically touches those components.
