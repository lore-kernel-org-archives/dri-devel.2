Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE36B606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3s5XwVZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DA4C10EAB6;
	Thu, 17 Dec 2026 17:55:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0886110EAB6;
 Thu, 17 Dec 2026 17:55:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1173862110;
 Thu, 17 Dec 2026 17:55:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4671F000D9;
 Thu, 17 Dec 2026 17:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797530108;
 bh=Yuq+agI51QFQDe+ssYpN4zlylXVP57DdXBuj+tYG8qM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X3s5XwVZBETafh92n5xehU06LkZvFoUd+/LnCG5cnuDN3JlHpO2KWqddWViyo00Gs
 tRx+BJ+K4AI6PsNGCCOQPanPXB6kESQkR/6Ypi/ncYhVCL+IuHbLVs8o2mK+mdCNeZ
 Z/esnrbciVoLM6+PBkkm0SPlesAq++C01eykySdHjcn+wEiGE3iMKtYclQmGx/VZ40
 YwSSo0eDdmhUhNDC2mBFOubE7z6/BuVBfCpghAqI9rBd8wxxSTBzP9fcaYQ3qG22+Q
 UmgQydhoQfO/AI+dZQ9Q0m54HgKIGmv2gAu3pckjROhvsk5bbGGJtoBE6j52qRjvHI
 zKnmy2MwkJpbw==
Message-ID: <sashiko-outbox-275839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] drm/intel-display: introduce new kernel module
 for Intel display
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
References: <cover.1797528775.git.jani.nikula@intel.com>
 <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:55:07 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/intel-display: missing helper Kconfig selects cause link
  failures
- [High] drm/intel-display: default m downgrades built-in i915 and xe
  configs
- [High] drm/intel-display: audio component owner breaks parent module
  pinning
- [High] drm/intel-display: moving modparams breaks i915/xe params and
  docs
- [High] drm/intel-display: intelfb_ops fails to pin parent driver
  module on open
- [Medium] drm/intel-display: DP tunnel Kconfig defaults to n and breaks
  oldconfig
- [Medium] drm/intel-display: orphaned DRM_I915_KUNIT_TEST breaks i915
  .kunitconfig
- [Medium] drm/intel-display: -DI915 enables mmio.lock on Xe vblank hot
  paths
- [Medium] drm/intel-display: intel_display_params.h uses transitional
  DEBUG_MMIO
- [Medium] drm/intel-display: slab UAF on rmmod via
  debugfs_create_file_unsafe()
- [Low] drm/intel-display: parameter dumps still use parent driver name
  prefix
--

commit 4124199e6d3380ffbaa4926c20cfe4fced57ecb4
Author: Jani Nikula <jani.nikula@intel.com>

drm/intel-display: introduce new kernel module for Intel display

This commit converts the Intel display code shared by i915 and xe into a
standalone intel-display kernel module exporting symbols in the
INTEL_DISPLAY namespace, along with new Kconfig options and transitional
symbols.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/Kconfig b/drivers/gpu/drm/i915/=
display/Kconfig
> new file mode 100644
> index 0000000000000..f51814702752b
> --- /dev/null
> +++ b/drivers/gpu/drm/i915/display/Kconfig
> @@ -0,0 +1,37 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +# Copyright =C2=A9 2026 Intel Corporation
> +
> +config DRM_INTEL_DISPLAY
> +	tristate "Enable Intel display support for i915 and xe drivers"
> +	depends on DRM
> +	depends on PCI
> +	depends on HAS_IOPORT

[Severity: High]
Does DRM_INTEL_DISPLAY need to select the helper subsystems that
intel-display.ko links against directly?

All display helper selects (such as DRM_KMS_HELPER, DRM_DISPLAY_HELPER,
DRM_PANEL, I2C_ALGOBIT, BACKLIGHT_CLASS_DEVICE, and ACPI_VIDEO) remain only
on DRM_I915 and DRM_XE/DRM_XE_DISPLAY.  Building DRM_INTEL_DISPLAY standalo=
ne
without i915 or xe fails to link against unselected symbols like i2c_bit_al=
go
in gmbus_xfer() and __devm_drm_panel_alloc() in intel_panel_register(), and
DRM_INTEL_DISPLAY_DP_TUNNEL triggers unmet dependency warnings because
DRM_DISPLAY_DP_TUNNEL depends on DRM_DISPLAY_HELPER.

In addition, with built-in DRM_INTEL_DISPLAY=3Dy and modular DRM_I915=3Dm or
DRM_XE=3Dm, selects on the modular drivers only force tristate helpers to m.
Built-in intel-display then fails vmlinux linking on helpers guarded by
IS_ENABLED() rather than IS_REACHABLE(), such as CONFIG_BACKLIGHT_CLASS_DEV=
ICE
in intel_panel_get_backlight() and CONFIG_ACPI_VIDEO in acpi_video_register=
().

> +	default m

[Severity: High]
Will unconditional default m silently downgrade existing built-in i915 and =
xe
configurations to modules?

Because DRM_I915 depends on DRM_INTEL_DISPLAY and DRM_XE depends on
DRM_INTEL_DISPLAY || !DRM_INTEL_DISPLAY, running olddefconfig or building
x86_64_defconfig and i386_defconfig (which set CONFIG_MODULES=3Dy and
CONFIG_DRM_I915=3Dy without CONFIG_DRM_INTEL_DISPLAY) clamps DRM_I915 and
DRM_XE down to m, even when DRM_XE_DISPLAY is disabled.  Unconditional
default m also builds intel-display.ko on unrelated PCI+DRM kernels that
enable neither i915 nor xe.

[ ... ]

> +config DRM_INTEL_DISPLAY_DP_TUNNEL
> +	bool "Enable Intel display DP tunnel support"
> +	depends on DRM_INTEL_DISPLAY
> +	depends on USB4
> +	select DRM_DISPLAY_DP_TUNNEL
> +	default DRM_I915_DP_TUNNEL || DRM_XE_DP_TUNNEL

[Severity: Medium]
Does this default disable DP tunnel support on fresh configs and break
transitional oldconfig migration?

Both DRM_I915_DP_TUNNEL and DRM_XE_DP_TUNNEL are now transitional symbols, =
so
they evaluate to n when absent from an existing .config, turning DP tunnel
support off by default where it previously defaulted to y.  In addition,
prop_get_symbol() in scripts/kconfig/symbol.c only recognizes a single
E_SYMBOL default for transitional prompt suppression, so make oldconfig will
still prompt for DRM_INTEL_DISPLAY_DP_TUNNEL on an OR expression.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/Kconfig.debug b/drivers/gpu/drm=
/i915/display/Kconfig.debug
> new file mode 100644
> index 0000000000000..288134a948be1
> --- /dev/null
> +++ b/drivers/gpu/drm/i915/display/Kconfig.debug
> @@ -0,0 +1,41 @@

[ ... ]

> +config DRM_INTEL_DISPLAY_DEBUG_MMIO
> +	bool "Always insert extra checks around mmio access by default"
> +	default DRM_I915_DEBUG_MMIO

[Severity: Medium]
Does anything consume CONFIG_DRM_INTEL_DISPLAY_DEBUG_MMIO yet?

INTEL_DISPLAY_PARAMS_FOR_EACH in
drivers/gpu/drm/i915/display/intel_display_params.h still initializes
mmio_debug with -IS_ENABLED(CONFIG_DRM_I915_DEBUG_MMIO).  Because
DRM_I915_DEBUG_MMIO is now marked transitional, sym_calc_value() clears
SYMBOL_WRITE so it is never emitted to autoconf.h, leaving mmio_debug always
defaulting to 0 even when DRM_INTEL_DISPLAY_DEBUG_MMIO or DRM_I915_DEBUG is
enabled.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/Makefile b/drivers/gpu/drm/i915=
/display/Makefile
> new file mode 100644
> index 0000000000000..e931949a07389
> --- /dev/null
> +++ b/drivers/gpu/drm/i915/display/Makefile
> @@ -0,0 +1,175 @@

[ ... ]

> +# FIXME: Remove this.
> +subdir-ccflags-y +=3D -DI915

[Severity: Medium]
Does defining -DI915 for the shared module introduce unnecessary
display->mmio.lock contention on Xe vblank hot paths?

Previously xe built intel_vblank.o without -DI915, compiling
intel_vblank_section_enter() and intel_vblank_section_exit() to no-ops.  Wi=
th
-DI915 enabled, every vblank IRQ, timestamp query, and vblank evasion on Xe
now takes the device-wide IRQ-off raw_spin_lock(&display->mmio.lock),
including across the up-to-100 us udelay(1) loop in
__intel_get_crtc_scanline().  That serializes independent pipes on Xe and
dirties the cacheline shared with display->mmio.regs and display->mmio.funcs
in struct intel_display.

[ ... ]

> +intel-display-y +=3D \

[ ... ]

> +	intel_audio.o \

[Severity: High]
Now that intel_audio.o lives in intel-display.ko, does
intel_audio_component_ops still pin the parent i915 or xe module?

intel_audio_component_ops sets .owner =3D THIS_MODULE, which now resolves to
intel-display.ko.  When snd_hda_intel binds, hdac_component_master_bind()
only pins intel-display.ko via try_module_get(acomp->ops->owner), leaving
i915.ko or xe.ko unpinned so rmmod proceeds while HDA is bound:

CPU0 (rmmod i915/xe)              CPU1 (snd_hda_intel)
intel_audio_deinit()
  component_del()                 snd_hdac_display_power()
    intel_audio_component_unbind()  if (acomp->ops)
      acomp->base.ops =3D NULL
      acomp->base.dev =3D NULL
  kfree(display) / unmap module       acomp->ops->get_power(...)
                                        <-- use-after-free

Because HDA invokes acomp->ops callbacks without synchronizing against
intel_audio_component_unbind(), unloading i915 or xe can race into a NULL
pointer dereference, use-after-free on struct intel_display, or indirect ca=
ll
into unloaded module text.  If snd_hda_intel still holds audio power during
unbind, intel_audio_component_unbind() also logs an error without releasing
the POWER_DOMAIN_AUDIO_PLAYBACK wakeref.

[ ... ]

> +	intel_display_params.o \

[Severity: High]
Does moving intel_display_params.o into intel-display.ko break existing
i915.* and xe.* display module parameters?

All 28 display module parameters (including invert_brightness, enable_psr,
enable_fbc, and mmio_debug) disappear from i915.ko and xe.ko without
compatibility aliases or a deprecation period.  Existing bootloader command
lines are silently ignored, /etc/modprobe.d/*.conf options for i915 or xe
cause modprobe to fail with unknown parameter errors, and userspace tools
like DDX and IGT accessing /sys/module/i915/parameters/enable_fbc break.
Documentation/admin-guide/kernel-parameters.txt also still documents
i915.invert_brightness=3D.

[ ... ]

> +intel-display-$(CONFIG_DRM_FBDEV_EMULATION) +=3D \
> +	intel_fbdev.o

[Severity: High]
Does intelfb_ops still prevent unloading i915 or xe while /dev/fb0 is open?

With intel_fbdev.o moved to intel-display.ko, intelfb_ops.owner =3D THIS_MO=
DULE
only pins intel-display.ko in fb_open(), and unlike separate-module helpers
such as drm_fbdev_ttm_fb_open(), intelfb_ops has no .fb_open or .fb_release
callbacks to pin fb_helper->dev->driver->fops->owner.  Unloading i915 or xe
while userspace holds /dev/fb0 open now succeeds instead of returning -EBUS=
Y,
deferring intel_fbdev_fb_destroy() until close, at which point operations or
teardown dereference display->parent and dev->driver vtables in unmapped
parent module memory.

> +
> +intel-display-$(CONFIG_DEBUG_FS) +=3D \
> +	intel_display_debugfs.o \
> +	intel_display_debugfs_params.o \
> +	intel_pipe_crc.o

[Severity: Medium]
Can moving intel_display_debugfs_params.o into intel-display.ko cause a
use-after-free on display->params when i915 or xe is unloaded?

intel_display_debugfs_create_int() and intel_display_debugfs_create_uint()
register their fops with debugfs_create_file_unsafe(), which drops
debugfs_file_put() right after open and relies solely on real_fops->owner
(.owner =3D THIS_MODULE).  Now that THIS_MODULE pins intel-display.ko rather
than i915.ko or xe.ko, rmmod i915 or rmmod xe succeeds while a parameter
debugfs fd is open and frees struct intel_display via
intel_display_device_remove(), so a later read or write in
intel_display_param_{int,uint}_write() accesses freed memory.  Switching
these registrations to debugfs_create_file() would protect post-open access=
es
with debugfs SRCU.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_display_snapshot.c b/driv=
ers/gpu/drm/i915/display/intel_display_snapshot.c
> index 7f423182aa29a..72ba1a03bc10e 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_snapshot.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_snapshot.c

[ ... ]

> @@ -61,6 +62,7 @@ void intel_display_snapshot_print(const struct intel_di=
splay_snapshot *snapshot,
>  	intel_display_irq_snapshot_print(snapshot->irq, p);
>  	intel_dmc_snapshot_print(snapshot->dmc, p);
>  }
> +EXPORT_SYMBOL_NS(intel_display_snapshot_print, "INTEL_DISPLAY");

[Severity: Low]
Should intel_display_snapshot_print() and intel_display_caps() in
drivers/gpu/drm/i915/display/intel_display_debugfs.c pass KBUILD_MODNAME
instead of display->drm->driver->name to intel_display_params_dump()?

Both call sites still pass the parent driver name, so debugfs
intel_display_caps and GPU error snapshots print stale i915.* or xe.*
parameter names that no longer exist on those modules.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/tests/Makefile b/drivers/gpu/dr=
m/i915/display/tests/Makefile
> index ad250974160f6..a19f39fa58f38 100644
> --- a/drivers/gpu/drm/i915/display/tests/Makefile
> +++ b/drivers/gpu/drm/i915/display/tests/Makefile
> @@ -2,6 +2,6 @@
> =20
>  subdir-ccflags-y +=3D -I$(srctree)/drivers/gpu/drm/i915/display/
> =20
> -obj-$(CONFIG_DRM_I915_KUNIT_TEST) +=3D i915_display_test.o
> +obj-$(CONFIG_DRM_INTEL_DISPLAY_KUNIT_TEST) +=3D i915_display_test.o

[Severity: Medium]
Should DRM_I915_KUNIT_TEST be removed or migrated and
drivers/gpu/drm/i915/.kunitconfig updated?

With display/tests/ switched to DRM_INTEL_DISPLAY_KUNIT_TEST,
DRM_I915_KUNIT_TEST in drivers/gpu/drm/i915/Kconfig.debug has no remaining
consumers.  drivers/gpu/drm/i915/.kunitconfig still sets CONFIG_MODULES=3Dy,
CONFIG_DRM_I915=3Dy, and CONFIG_DRM_I915_KUNIT_TEST=3Dy without
CONFIG_DRM_INTEL_DISPLAY=3Dy or CONFIG_DRM_INTEL_DISPLAY_KUNIT_TEST=3Dy, wh=
ich
clamps CONFIG_DRM_I915 to m and builds no KUnit tests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797528775.gi=
t.jani.nikula@intel.com?part=3D3
