# Launch checks

Use a disposable mod directory and a **new** test map. The test mod researches technologies and creates a silo, a character and a platform.

1. Copy the release ZIP and the entire `LaunchChecks_1.0.0` folder into an empty directory called `check-mods`. Enable Space Age.
2. From the parent directory, run the commands below with the Factorio executable on your PATH.

```sh
factorio --mod-directory check-mods --create launch-check.zip
factorio --mod-directory check-mods --benchmark launch-check.zip --benchmark-ticks 3600
```

Look for `Transferred 9016 items` and `Launch checks PASS`. The test launches a fully loaded character, counts items as it empties the silo trash in batches, and checks equipment and arrival. It simulates collection by robots. The release archive excludes this test mod.

## Manual checks

- Open a ready, empty silo in person with items, ammo and personal trash. Confirm the standard Travel to space platform button is enabled and no stacks disappear.
- Open the platform selector, then close the silo without launching. Check all stacks and the personal logistics state are unchanged.
- Reopen it and choose a platform with the standard button. Check the silo trash and clear slots to drain the queue.
- Open the silo in remote view. Inventory should stay untouched.
