Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C50606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YDZ7O/F/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55096112BF7;
	Thu,  3 Dec 2026 21:03:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AD9810E734;
 Thu,  3 Dec 2026 21:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796331796; x=1827867796;
 h=date:from:to:cc:subject:message-id:mime-version;
 bh=F7uuvwA26c2dixs4qgP/hpaw8r0J6jhOjUAUXEP3PXI=;
 b=YDZ7O/F/F7jZ7P4PhjdkDOT9dJqsiMQMD3xAoKoGzXHV0k1g5yOtKN/y
 Whrla0EQPs6tgJOQl0o/yyxTbgzO+vvbKay81Fb8gZaVL2FJhMZzMk/q6
 S6cbxXY0JTuFu5Ce+iuKAHM+Jc3LKkQU9bJn7xOsZpjJBn5qC9xFFSCVK
 JY1iktomjGbOp38RVn41/IoTGn3Z/A0v9up9c/+O/zIK1yEIyUPxlAUex
 b+ZGyybqBc+srxw3JdI1n5GWieaLHrc1xrHP084LgO6tnkLyGsGeTG1qC
 Q7fVCvJeFnLu76n1r1P2fTArhKFehw3zZkMCwgUyoqJtcl856/mlvUMdk g==;
X-CSE-ConnectionGUID: K6ZnSflPQ0afJR9vDL4bXg==
X-CSE-MsgGUID: Tkei1oGtRfWf7z65DJ14IQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5323981"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5323981"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:03:16 -0800
X-CSE-ConnectionGUID: 8+0ZP/g9RfK0oF3lbOFcAQ==
X-CSE-MsgGUID: bTj1HRKzSgq0OJWKMdoteQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13947104"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO fedora)
 ([10.245.244.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:03:11 -0800
Date: Thu, 3 Dec 2026 22:02:50 +0100
From: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>
Cc: Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dim-tools@lists.freedesktop.org
Subject: [PULL] drm-xe-next
Message-ID: <axHY-jGIybA0V6-L@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave, Sima

This week's drm-xe-next PR for 7.5. There might be an additional PR tomorrow
as discussed on irc.

Highlights:

Series
------

- drm/xe/hwmon: Add fan control support
  11/11 patches pushed
  Adds Intel Xe fan control through the hwmon sysfs ABI: fanN_max, pwm[1-3],
  pwm[1-3]_enable and programmable fan curves (BMG). Stock fan tables are read
  from firmware and a user table is cached in the driver and written back via
  PCODE, with handling for system/runtime suspend-resume and late binding.
  (Karthik Poosa)

- Set up for debug configfs group
  8/8 patches pushed
  Refactors the xe configfs code (split data structures, sorted fields,
  survivability_mode as a bitmap, inverted vram_page_offline) in preparation
  for a debug-focused configfs group, and fixes wa_bb locking, an
  out-of-bounds read in parse_wa_bb_lines() and unguarded attribute reads.
  (Stuart Summers)

- Cleanup OA stream on PCI unbind/remove
  7/7 patches pushed
  Fixes a NULL pointer dereference and reboot when the PCI device is removed or
  unbound with an OA stream fd open. OA streams are quiesced on unbind/PCI
  reset, ioctls and mmap are fenced against unplug and wedging, and in-flight
  batches are waited for before HW teardown.
  (Umesh Nerlige Ramappa)

- Interruptible bb wait + related bits
  6/6 patches pushed
  Lets callers choose whether suballocator (bb) waits are interruptible, keeping
  them uninterruptible once multi-pass migration is in flight. Also reduces bb
  pool pressure (dropping prefetch padding, optimised identity VRAM clear chunk
  sizes) and removes the unused shadow BO helpers.
  (Matthew Auld)

- drm/xe/cper: Software (driver-detected) CPER error reporting
  6/6 patches pushed
  Wires up CPER record generation for driver-detected (software) errors in the
  INTEL_SIGID software range alongside the existing RAS-counter-sourced path,
  including atomic-context allocation and KUnit coverage.
  (Mallesh Koujalagi)

- Process AMC alert
  5/5 patches pushed
  Requests the appropriate recovery (cold reset or vendor recovery) for AMC
  thermal trip, OOB request, CATERR and firmware download alerts, and exposes
  the AMC alert reason through sysfs.
  (Badal Nilawar)

- drm/xe/vram: Decay-based reinstatement of soft-offlined VRAM pages
  3/3 patches pushed
  Adds a per-VRAM-manager decay timer, configurable through configfs, that
  reinstates soft-offlined pages after a window without further reports.
  Hard-offlined pages are never reinstated; two fixes stop the worker
  rescheduling forever and keep firmware-confirmed bad pages retired.
  (Tejas Upadhyay)

- drm/xe/forcewake: Add delayed release for engine-cycle queries
  3/3 patches pushed
  Adds an opt-in delayed forcewake release (5 ms hold) so repeated
  engine-cycle queries from profilers avoid the wake/ACK latency, flushed at
  power and teardown boundaries, and uses it for the query ioctl.
  (Zongyao Bai)

- Add a minimum age gate to the shrinker + LRU fixes
  3/3 patches pushed (2 drm/xe, 1 drm/ttm)
  Fixes TTM LRU misuse in xe by bumping the LRU on successful page fault,
  adds a TTM LRU cursor option to skip to the next priority, and adds a
  minimum age gate to the shrinker behind a tuning Kconfig.
  (Matthew Brost)

- drm/xe/xe3p_lpg: Implement Wa_14028597154
  2/2 patches pushed
  Implements Wa_14028597154 for graphics version 35.10 with multi-queue: a
  dummy-page backing for the low GGTT PTEs and the GuC KLV that disables PPHWSP
  access for the multi-queue semaphore token.
  (Varun Gupta, Tangudu Tilak Tirumalesh)

- drm/xe: Use MI_SEMAPHORE_WAIT_64 (Wa_16029281913)
  2/2 patches pushed
  Adds the MI_SEMAPHORE_WAIT_64 instruction definition and uses it in the fake
  watchdog emission where the GT supports it.
  (Tangudu Tilak Tirumalesh)

- Some error handling improvements in GuC
  2/2 patches pushed
  Fixes found by static analysis: sanity checks the GuC-reported hwconfig
  table size and rejects duplicate deregister-done G2H messages.
  (Umesh Nerlige Ramappa)

- Refactor to prepare for CRI media workaround
  2/2 patches pushed
  Preallocates sysctrl mailbox staging buffers to avoid allocation in the
  resume path, and processes device OOB workarounds earlier in early info init.
  (Stuart Summers)

- drm/xe/vf: Support PCIe FLR
  2/2 patches pushed
  Enables PCIe FLR handling for VFs on discrete platforms, tearing down exec
  queues on FLR prepare and waiting for GuC to accept VF requests again.
  (Lukasz Laguna)

- drm/xe/multi_queue: Expose CGP address via PPHWSP
  2/2 patches pushed
  Stores the Context Group Page GGTT address in the PPHWSP of the primary queue
  so debug tools can find it; CGP info is now set only for the primary queue.
  (Tangudu Tilak Tirumalesh)

- Increase CCS preempt timeout and scale GuC suspend wait
  2/2 patches pushed
  Raises the default CCS preempt timeout to 7.5s on CRI and scales the GuC
  suspend wait timeout with the preempt timeout.
  (Himal Prasad Ghimiray)

- Expose power1_cap_max
  2/2 patches pushed
  Adds a read-only power<i>_cap_max hwmon attribute and makes mailbox power
  unit setup and attribute visibility robust against boot-time limit read
  failures.
  (Karthik Poosa)


Single patches
--------------

- drm/xe/debugfs: Fix the indentation of a return statement (Sasha Levin)
- drm/xe/xe_ras: Downgrade software-caused core compute errors to info (Ravi Kishore Koppuravuri)
- drm/xe/xe_ras: Skip gpu_health sysfs commands when wedged (Ravi Kishore Koppuravuri)
- drm/xe/nvl-p: Add Wa_14028564128 (Tejas Upadhyay)
- drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE (Matthew Auld)
- drm/xe/ras: Distinguish between detailed and aggregate counters (Raag Jadav)
- drm/xe: Unplug the drm device on probe failure (Raag Jadav)
- drm/xe/ras: Add SIGID logging for fabric errors (Riana Tauro)

Thanks,
Thomas

The following changes since commit fbb92c0bbf597c21d57d52e8f99f9eabfbf3adbc:

  Merge tag 'drm-misc-next-2026-11-27' of https://gitlab.freedesktop.org/drm/misc/kernel into drm-next (2026-11-30 06:35:50 +1000)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/xe/kernel.git tags/drm-xe-next-2026-12-03

for you to fetch changes up to d2d544ad2d8c0c0edc344e7f49d774c4f68dc9b1:

  drm/xe/debugfs: Fix the indentation of a return statement (2026-12-03 10:00:36 -0500)

----------------------------------------------------------------
Core Changes:
- drm/ttm: Allow skipping to the next priority in the bo LRU cursor (Matthew Brost)

Driver Changes:
- drm/xe/debugfs: Fix the indentation of a return statement (Sasha Levin)
- drm/xe/hwmon: Add kernel-doc for fan control (Karthik Poosa)
- drm/xe/hwmon: Refresh fan data after late binding (Karthik Poosa)
- drm/xe/hwmon: Restore fan user tables after resume (Karthik Poosa)
- drm/xe: Expose tjmax_fan_control_enable device sysfs (Karthik Poosa)
- drm/xe/hwmon: Enable fan curve control support (Karthik Poosa)
- drm/xe/hwmon: Expose pwm[1-3]_enable (Karthik Poosa)
- drm/xe/hwmon: Expose pwm[1-3] (Karthik Poosa)
- drm/xe/pcode: Add ordered write batch helper (Karthik Poosa)
- drm/xe/hwmon: Expose fanN_max (Karthik Poosa)
- drm/xe/hwmon: Initialize fan-control backend and table cache (Karthik Poosa)
- drm/xe/hwmon: Rename has_fan_control to has_fan (Karthik Poosa)
- drm/xe/xe_ras: Downgrade software-caused core compute errors to info (Ravi Kishore Koppuravuri)
- drm/xe/guc: Enable the KLV for Wa_14028597154 (Tangudu Tilak Tirumalesh)
- drm/xe/xe3p_lpg: Implement Wa_14028597154 (Varun Gupta)
- drm/xe/vram: stop decay worker from rescheduling itself forever (Tejas Upadhyay)
- drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in (Tejas Upadhyay)
- drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages (Tejas Upadhyay)
- drm/xe/query: use delayed forcewake release for engine-cycle queries (Zongyao Bai)
- drm/xe/forcewake: flush delayed release at power and teardown boundaries (Zongyao Bai)
- drm/xe/forcewake: add delayed release with hysteresis (Zongyao Bai)
- drm/xe: Use MI_SEMAPHORE_WAIT_64 for fake watchdog where supported (Tangudu Tilak Tirumalesh)
- drm/xe: Add MI_SEMAPHORE_WAIT_64 instruction definition (Tangudu Tilak Tirumalesh)
- drm/xe: Request vendor recovery for AMC firmware download alert (Badal Nilawar)
- drm/xe/i2c: Expose AMC alert reason through sysfs (Badal Nilawar)
- drm/xe: Request cold-reset recovery on AMC CATERR alert (Badal Nilawar)
- drm/xe: Request cold-reset recovery on AMC OOB request alert (Badal Nilawar)
- drm/xe: Request cold-reset recovery on AMC thermal trip alert (Badal Nilawar)
- drm/xe/guc: Sanity check GuC-reported hwconfig table size (Umesh Nerlige Ramappa)
- drm/xe/guc: Reject a duplicate deregister-done G2H (Umesh Nerlige Ramappa)
- drm/xe: Process device OOB workarounds during early info init (Stuart Summers)
- drm/xe/sysctrl: Use preallocated mailbox staging buffers (Stuart Summers)
- drm/xe: Add a new debug focused configfs group (Stuart Summers)
- drm/xe: Split out configfs data structures (Stuart Summers)
- drm/xe: Sort xe_config_device fields (Stuart Summers)
- drm/xe: Make survivability_mode configfs attribute a bitmap (Stuart Summers)
- drm/xe: Invert vram_page_offline configfs attribute (Stuart Summers)
- drm/xe/configfs: Copy wa_bb out under the configfs lock (Stuart Summers)
- drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines() (Stuart Summers)
- drm/xe: Guard configfs attribute reads in getters (Stuart Summers)
- drm/xe/nvl-p: Add Wa_14028564128 (Tejas Upadhyay)
- drm/xe/sa: remove unused shadow BO and two-step bb helpers (Matthew Auld)
- drm/xe/bb: drop per-batch prefetch padding (Matthew Auld)
- drm/xe/migrate: optimise chunk sizes for identity VRAM clears (Matthew Auld)
- drm/xe/migrate: avoid interruptible waits once passes are in flight (Matthew Auld)
- drm/xe/migrate: plumb interruptible wait flag to clear and copy (Matthew Auld)
- drm/xe/sa: allow callers to specify interruptible suballocator waits (Matthew Auld)
- drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE (Matthew Auld)
- drm/xe/oa: Quiesce OA streams on driver unbind and PCI reset (Umesh Nerlige Ramappa)
- drm/xe/oa: Free the OA buffer and the stream after the stream destroy (Umesh Nerlige Ramappa)
- drm/xe/oa: Fence OA ioctls and mmap against device unplug and wedging (Umesh Nerlige Ramappa)
- drm/xe/oa: Wait for in-flight OA batches before stream HW teardown (Umesh Nerlige Ramappa)
- drm/xe: Reject vm_ops->access on BO mappings of an unplugged device (Umesh Nerlige Ramappa)
- drm/xe/oa: Use the drm device address_space for the OA stream fd (Umesh Nerlige Ramappa)
- drm/xe/oa: Ignore a HW tail pointer outside the OA buffer (Umesh Nerlige Ramappa)
- drm/xe: Add a minimum age gate to the shrinker (Matthew Brost)
- drm/xe: Bump the LRU on a successful page fault (Matthew Brost)
- drm/xe/ras: Distinguish between detailed and aggregate counters (Raag Jadav)
- drm/xe: Unplug the drm device on probe failure (Raag Jadav)
- drm/xe/vf: Support PCIe FLR (Lukasz Laguna)
- drm/xe/guc: Tear down exec queues on VF FLR prepare (Lukasz Laguna)
- drm/xe/multi_queue: Expose CGP address to debug tools via PPHWSP (Tangudu Tilak Tirumalesh)
- drm/xe/guc: Set CGP info only for multi queue primary (Tangudu Tilak Tirumalesh)
- drm/xe/log: Test software CPER emission parameters (Mallesh Koujalagi)
- drm/xe/log: Add software CPER information to KUnit output (Mallesh Koujalagi)
- drm/xe/cper: Handle CPER allocations in atomic context (Mallesh Koujalagi)
- drm/xe/cper: Emit software CPER records (Mallesh Koujalagi)
- drm/xe/cper: Prepare CPER headers for software errors (Mallesh Koujalagi)
- drm/xe/cper: Add software CPER emission entry point (Mallesh Koujalagi)
- drm/xe/xe_ras: Skip gpu_health sysfs commands when wedged (Ravi Kishore Koppuravuri)
- drm/xe/cri: Increase default CCS preempt timeout to 7.5s (Himal Prasad Ghimiray)
- drm/xe/guc: Scale suspend wait timeout with preempt timeout (Himal Prasad Ghimiray)
- drm/xe/ras: Add SIGID logging for fabric errors (Riana Tauro)
- drm/xe/hwmon: Expose powerX_cap_max (Karthik Poosa)
- drm/xe/hwmon: Improve mailbox power limit init and visibility (Karthik Poosa)

----------------------------------------------------------------
Badal Nilawar (5):
      drm/xe: Request cold-reset recovery on AMC thermal trip alert
      drm/xe: Request cold-reset recovery on AMC OOB request alert
      drm/xe: Request cold-reset recovery on AMC CATERR alert
      drm/xe/i2c: Expose AMC alert reason through sysfs
      drm/xe: Request vendor recovery for AMC firmware download alert

Himal Prasad Ghimiray (2):
      drm/xe/guc: Scale suspend wait timeout with preempt timeout
      drm/xe/cri: Increase default CCS preempt timeout to 7.5s

Karthik Poosa (13):
      drm/xe/hwmon: Improve mailbox power limit init and visibility
      drm/xe/hwmon: Expose powerX_cap_max
      drm/xe/hwmon: Rename has_fan_control to has_fan
      drm/xe/hwmon: Initialize fan-control backend and table cache
      drm/xe/hwmon: Expose fanN_max
      drm/xe/pcode: Add ordered write batch helper
      drm/xe/hwmon: Expose pwm[1-3]
      drm/xe/hwmon: Expose pwm[1-3]_enable
      drm/xe/hwmon: Enable fan curve control support
      drm/xe: Expose tjmax_fan_control_enable device sysfs
      drm/xe/hwmon: Restore fan user tables after resume
      drm/xe/hwmon: Refresh fan data after late binding
      drm/xe/hwmon: Add kernel-doc for fan control

Lukasz Laguna (2):
      drm/xe/guc: Tear down exec queues on VF FLR prepare
      drm/xe/vf: Support PCIe FLR

Mallesh Koujalagi (6):
      drm/xe/cper: Add software CPER emission entry point
      drm/xe/cper: Prepare CPER headers for software errors
      drm/xe/cper: Emit software CPER records
      drm/xe/cper: Handle CPER allocations in atomic context
      drm/xe/log: Add software CPER information to KUnit output
      drm/xe/log: Test software CPER emission parameters

Matthew Auld (7):
      drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
      drm/xe/sa: allow callers to specify interruptible suballocator waits
      drm/xe/migrate: plumb interruptible wait flag to clear and copy
      drm/xe/migrate: avoid interruptible waits once passes are in flight
      drm/xe/migrate: optimise chunk sizes for identity VRAM clears
      drm/xe/bb: drop per-batch prefetch padding
      drm/xe/sa: remove unused shadow BO and two-step bb helpers

Matthew Brost (3):
      drm/xe: Bump the LRU on a successful page fault
      drm/ttm: Allow skipping to the next priority in the bo LRU cursor
      drm/xe: Add a minimum age gate to the shrinker

Raag Jadav (2):
      drm/xe: Unplug the drm device on probe failure
      drm/xe/ras: Distinguish between detailed and aggregate counters

Ravi Kishore Koppuravuri (2):
      drm/xe/xe_ras: Skip gpu_health sysfs commands when wedged
      drm/xe/xe_ras: Downgrade software-caused core compute errors to info

Riana Tauro (1):
      drm/xe/ras: Add SIGID logging for fabric errors

Rodrigo Vivi (1):
      Merge drm/drm-next into drm-xe-next

Sasha Levin (1):
      drm/xe/debugfs: Fix the indentation of a return statement

Stuart Summers (10):
      drm/xe: Guard configfs attribute reads in getters
      drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()
      drm/xe/configfs: Copy wa_bb out under the configfs lock
      drm/xe: Invert vram_page_offline configfs attribute
      drm/xe: Make survivability_mode configfs attribute a bitmap
      drm/xe: Sort xe_config_device fields
      drm/xe: Split out configfs data structures
      drm/xe: Add a new debug focused configfs group
      drm/xe/sysctrl: Use preallocated mailbox staging buffers
      drm/xe: Process device OOB workarounds during early info init

Tangudu Tilak Tirumalesh (5):
      drm/xe/guc: Set CGP info only for multi queue primary
      drm/xe/multi_queue: Expose CGP address to debug tools via PPHWSP
      drm/xe: Add MI_SEMAPHORE_WAIT_64 instruction definition
      drm/xe: Use MI_SEMAPHORE_WAIT_64 for fake watchdog where supported
      drm/xe/guc: Enable the KLV for Wa_14028597154

Tejas Upadhyay (4):
      drm/xe/nvl-p: Add Wa_14028564128
      drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages
      drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in
      drm/xe/vram: stop decay worker from rescheduling itself forever

Umesh Nerlige Ramappa (9):
      drm/xe/oa: Ignore a HW tail pointer outside the OA buffer
      drm/xe/oa: Use the drm device address_space for the OA stream fd
      drm/xe: Reject vm_ops->access on BO mappings of an unplugged device
      drm/xe/oa: Wait for in-flight OA batches before stream HW teardown
      drm/xe/oa: Fence OA ioctls and mmap against device unplug and wedging
      drm/xe/oa: Free the OA buffer and the stream after the stream destroy
      drm/xe/oa: Quiesce OA streams on driver unbind and PCI reset
      drm/xe/guc: Reject a duplicate deregister-done G2H
      drm/xe/guc: Sanity check GuC-reported hwconfig table size

Varun Gupta (1):
      drm/xe/xe3p_lpg: Implement Wa_14028597154

Zongyao Bai (3):
      drm/xe/forcewake: add delayed release with hysteresis
      drm/xe/forcewake: flush delayed release at power and teardown boundaries
      drm/xe/query: use delayed forcewake release for engine-cycle queries

 .../ABI/testing/sysfs-driver-intel-xe-amc          |   24 +
 .../ABI/testing/sysfs-driver-intel-xe-gpu          |   20 +
 .../ABI/testing/sysfs-driver-intel-xe-hwmon        |  107 ++
 drivers/gpu/drm/ttm/ttm_bo_util.c                  |   19 +
 drivers/gpu/drm/ttm/ttm_resource.c                 |   33 +-
 drivers/gpu/drm/xe/Kconfig.profile                 |   15 +
 drivers/gpu/drm/xe/Makefile                        |    1 +
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h              |    1 +
 drivers/gpu/drm/xe/display/xe_display_bo.c         |    3 +-
 drivers/gpu/drm/xe/instructions/xe_mi_commands.h   |    5 +
 drivers/gpu/drm/xe/regs/xe_pmt.h                   |    5 +
 drivers/gpu/drm/xe/tests/xe_bo.c                   |    2 +-
 drivers/gpu/drm/xe/tests/xe_log_kunit.c            |  103 +-
 drivers/gpu/drm/xe/tests/xe_migrate.c              |   12 +-
 drivers/gpu/drm/xe/xe_amc.c                        |   91 +-
 drivers/gpu/drm/xe/xe_bb.c                         |   90 +-
 drivers/gpu/drm/xe/xe_bb.h                         |   12 +-
 drivers/gpu/drm/xe/xe_bo.c                         |  111 +-
 drivers/gpu/drm/xe/xe_bo.h                         |    5 +
 drivers/gpu/drm/xe/xe_bo_types.h                   |    8 +
 drivers/gpu/drm/xe/xe_configfs.c                   | 1585 ++++++++++----------
 drivers/gpu/drm/xe/xe_configfs.h                   |   38 +-
 drivers/gpu/drm/xe/xe_configfs_debug.c             |   14 +
 drivers/gpu/drm/xe/xe_configfs_debug.h             |   13 +
 drivers/gpu/drm/xe/xe_configfs_types.h             |   60 +
 drivers/gpu/drm/xe/xe_cper.c                       |   63 +-
 drivers/gpu/drm/xe/xe_cper_types.h                 |   36 +-
 drivers/gpu/drm/xe/xe_debugfs.c                    |    2 +-
 drivers/gpu/drm/xe/xe_device.c                     |   28 +-
 drivers/gpu/drm/xe/xe_device_sysfs.c               |   98 ++
 drivers/gpu/drm/xe/xe_device_types.h               |    4 +
 drivers/gpu/drm/xe/xe_exec_queue.c                 |    7 +
 drivers/gpu/drm/xe/xe_force_wake.c                 |  273 +++-
 drivers/gpu/drm/xe/xe_force_wake.h                 |   43 +-
 drivers/gpu/drm/xe/xe_force_wake_types.h           |   48 +
 drivers/gpu/drm/xe/xe_ggtt.c                       |   97 +-
 drivers/gpu/drm/xe/xe_ggtt.h                       |    1 +
 drivers/gpu/drm/xe/xe_gt.c                         |   16 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c         |    3 +-
 drivers/gpu/drm/xe/xe_guc.c                        |    2 +-
 drivers/gpu/drm/xe/xe_guc_ads.c                    |   12 +
 drivers/gpu/drm/xe/xe_guc_buf.c                    |    6 +-
 drivers/gpu/drm/xe/xe_guc_hwconfig.c               |   19 +
 drivers/gpu/drm/xe/xe_guc_submit.c                 |   39 +-
 drivers/gpu/drm/xe/xe_hw_engine.c                  |    7 +
 drivers/gpu/drm/xe/xe_hw_error.c                   |    2 +-
 drivers/gpu/drm/xe/xe_hwmon.c                      | 1493 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_hwmon.h                      |    6 +
 drivers/gpu/drm/xe/xe_lrc.c                        |   59 +-
 drivers/gpu/drm/xe/xe_lrc.h                        |    1 +
 drivers/gpu/drm/xe/xe_migrate.c                    |   35 +-
 drivers/gpu/drm/xe/xe_migrate.h                    |    6 +-
 drivers/gpu/drm/xe/xe_oa.c                         |  309 +++-
 drivers/gpu/drm/xe/xe_oa_types.h                   |    3 +
 drivers/gpu/drm/xe/xe_observation.c                |   20 +-
 drivers/gpu/drm/xe/xe_page_reclaim.c               |    2 +-
 drivers/gpu/drm/xe/xe_pagefault.c                  |    7 +
 drivers/gpu/drm/xe/xe_pat.c                        |   29 +-
 drivers/gpu/drm/xe/xe_pci.c                        |   15 +-
 drivers/gpu/drm/xe/xe_pci_error.c                  |    9 +-
 drivers/gpu/drm/xe/xe_pci_types.h                  |    2 +
 drivers/gpu/drm/xe/xe_pcode.c                      |   49 +
 drivers/gpu/drm/xe/xe_pcode.h                      |   12 +
 drivers/gpu/drm/xe/xe_pcode_api.h                  |   11 +
 drivers/gpu/drm/xe/xe_pm.c                         |   19 +-
 drivers/gpu/drm/xe/xe_query.c                      |    2 +-
 drivers/gpu/drm/xe/xe_ras.c                        |   64 +-
 drivers/gpu/drm/xe/xe_ras.h                        |    2 +-
 drivers/gpu/drm/xe/xe_ras_types.h                  |    8 +-
 drivers/gpu/drm/xe/xe_ring_ops.c                   |   23 +-
 drivers/gpu/drm/xe/xe_sa.c                         |  109 +-
 drivers/gpu/drm/xe/xe_sa.h                         |   31 +-
 drivers/gpu/drm/xe/xe_sa_types.h                   |    3 -
 drivers/gpu/drm/xe/xe_shrinker.c                   |  164 +-
 drivers/gpu/drm/xe/xe_shrinker.h                   |    3 +
 drivers/gpu/drm/xe/xe_sriov.c                      |   31 +
 drivers/gpu/drm/xe/xe_sriov.h                      |    1 +
 drivers/gpu/drm/xe/xe_survivability_mode.c         |    7 +-
 drivers/gpu/drm/xe/xe_sysctrl_mailbox.c            |   56 +-
 drivers/gpu/drm/xe/xe_sysctrl_types.h              |   11 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c               |  105 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h               |    2 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h         |   16 +
 drivers/gpu/drm/xe/xe_vm.c                         |    6 +-
 drivers/gpu/drm/xe/xe_vm_types.h                   |    8 +
 drivers/gpu/drm/xe/xe_vram.c                       |    2 +-
 drivers/gpu/drm/xe/xe_wa_oob.rules                 |    2 +
 drivers/gpu/drm/xe/xe_wedge.c                      |   19 +
 include/drm/ttm/ttm_bo.h                           |    2 +
 include/drm/ttm/ttm_resource.h                     |    1 +
 90 files changed, 4676 insertions(+), 1272 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-intel-xe-amc
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug.c
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug.h
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_types.h
