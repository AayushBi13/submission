# Manifest Authoring Notes

## Design Rules
- Keep each challenge in its own site_level*.pp file.
- Use site.pp only as the currently deployed catalog.
- Prefer explicit dependencies (require/notify) over implicit ordering.
- Write resources so repeated agent runs stay no-op unless drift occurs.

## Validation Checklist
1. Validate syntax before rollout.
2. Confirm required modules exist on Puppet Master.
3. Apply with puppet agent -t and verify no unexpected changes on second run.

Validation command:

puppet parser validate site.pp

## Module Mapping
- Level 3 registry resources: puppetlabs-registry
- Level 4 Chocolatey provider: puppetlabs-chocolatey
- Boss level IIS workflows: puppetlabs-iis

## Recommended Deployment Flow
1. .\deploy-manifest.ps1 -LevelManifest site_levelX_*.pp
2. puppet agent -t (Administrator PowerShell on Windows agent)
3. Perform manual drift test, then run puppet agent -t again
