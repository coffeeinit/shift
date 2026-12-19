# Notice

Origin: Shift, Self-Healing Independent File Transfer.
Author: NASA, United States Government.
License: NASA Open Source Agreement 1.3.

## CoffeeInit changes

- Removed dead Mesh code blocks from the client.
- Removed site hooks, mount scripts, and doc bloat.
- Removed fatpacked vendored modules.
  CPAN dependencies now sit in `cpanfile`.
- Removed unused Net::NTPTime load.
- Fixed regex and escape warnings.
- Added `use warnings` and modern feature bundle.
- Added option defaults. Help runs with no warnings
  from undefined options.
- Added smoke tests and CI.

Core transfer paths stay as upstream wrote them.
Signatures stay out for now.
Many subs take optional arguments.
A signature change needs per-sub call checks.
