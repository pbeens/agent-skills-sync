#!/bin/sh

set -eu

usage() {
    cat <<'EOF'
Usage: ./tools/sync-profile.sh [options]

Sync deploy/AGENTS.md and canonical skills/ to ~/.agents/, plus optional
platform entry files and Claude skill symlinks. Works on macOS and Linux.

Options:
  --all       Sync Gemini, Claude, and Grok adapters (default if no platform flag is given)
  --gemini    Install deploy/Gemini.md -> ~/.gemini/GEMINI.md
  --claude    Install deploy/Claude.md -> ~/.claude/CLAUDE.md and link ~/.claude/skills/*
  --grok      Install deploy/Grok.md -> ~/.grok/rules/00-shared-agents-profile.md
  --dry-run   Print actions without modifying any files
  -h, --help  Show this help message
EOF
}

want_gemini=0
want_claude=0
want_grok=0
any_platform=0
dry_run=0

for arg in "$@"; do
    case "$arg" in
        --all)
            want_gemini=1
            want_claude=1
            want_grok=1
            any_platform=1
            ;;
        --gemini)
            want_gemini=1
            any_platform=1
            ;;
        --claude)
            want_claude=1
            any_platform=1
            ;;
        --grok)
            want_grok=1
            any_platform=1
            ;;
        --dry-run)
            dry_run=1
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            echo "Unknown option: $arg" >&2
            usage >&2
            exit 1
            ;;
    esac
done

if [ "$any_platform" -eq 0 ]; then
    want_gemini=1
    want_claude=1
    want_grok=1
fi

run() {
    if [ "$dry_run" -eq 1 ]; then
        printf '[dry-run]'
        for part in "$@"; do
            printf ' %s' "$part"
        done
        printf '\n'
    else
        "$@"
    fi
}

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
shared_dir="${HOME}/.agents"
shared_skills="${shared_dir}/skills"

run mkdir -p "${shared_dir}" "${shared_skills}"
run cp "${repo_root}/deploy/AGENTS.md" "${shared_dir}/AGENTS.md"

for skill_dir in "${repo_root}"/skills/*; do
    [ -d "${skill_dir}" ] || continue
    [ -f "${skill_dir}/SKILL.md" ] || continue

    skill_name=$(basename "${skill_dir}")
    shared_target="${shared_skills}/${skill_name}"

    run mkdir -p "${shared_target}"
    run cp -R "${skill_dir}"/. "${shared_target}"/
done

if [ "$want_gemini" -eq 1 ] && [ -f "${repo_root}/deploy/Gemini.md" ]; then
    gemini_dir="${HOME}/.gemini"
    run mkdir -p "${gemini_dir}"
    run cp "${repo_root}/deploy/Gemini.md" "${gemini_dir}/GEMINI.md"
fi

if [ "$want_grok" -eq 1 ] && [ -f "${repo_root}/deploy/Grok.md" ]; then
    grok_rules="${HOME}/.grok/rules"
    run mkdir -p "${grok_rules}"
    run cp "${repo_root}/deploy/Grok.md" "${grok_rules}/00-shared-agents-profile.md"
fi

if [ "$want_claude" -eq 1 ] && [ -f "${repo_root}/deploy/Claude.md" ]; then
    claude_dir="${HOME}/.claude"
    claude_skills="${claude_dir}/skills"
    run mkdir -p "${claude_dir}" "${claude_skills}"
    run cp "${repo_root}/deploy/Claude.md" "${claude_dir}/CLAUDE.md"

    # Link every top-level personal skill in ~/.agents/skills/ into ~/.claude/skills/.
    # Managed subtrees such as .system are intentionally excluded.
    for shared_target in "${shared_skills}"/*; do
        [ -d "${shared_target}" ] || continue
        [ -f "${shared_target}/SKILL.md" ] || continue

        skill_name=$(basename "${shared_target}")
        claude_link="${claude_skills}/${skill_name}"

        if [ -L "${claude_link}" ]; then
            current_target=$(readlink "${claude_link}")
            if [ "${current_target}" != "${shared_target}" ]; then
                run rm "${claude_link}"
                run ln -s "${shared_target}" "${claude_link}"
            fi
        elif [ -e "${claude_link}" ]; then
            echo "Refusing to replace existing non-symlink Claude skill path: ${claude_link}" >&2
            exit 1
        else
            run ln -s "${shared_target}" "${claude_link}"
        fi
    done
fi

if [ "$dry_run" -eq 1 ]; then
    echo "Dry run complete for ${repo_root}."
else
    echo "Synced shared profile and selected platform adapters from ${repo_root}."
fi
