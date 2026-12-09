Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67D7606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfGhb1xS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3413C112235;
	Wed,  9 Dec 2026 11:40:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E7F3112235;
 Wed,  9 Dec 2026 11:40:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A57A642388;
 Wed,  9 Dec 2026 11:40:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 560B51F00936;
 Wed,  9 Dec 2026 11:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796816449;
 bh=XldpeO4/zMr/gZ5Gc6qriAJmSV3hCSqH6Zz0mletvj0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BfGhb1xSKKhBtwETdBg5E/CK9aEk9v/esRo8EWfbFeICd14X8bRJmG05RAFJcB0Ku
 UP+AZ6kZ+GPpETlZdeza3BkDdlZ2z6weTJyrtSw3+w84PwkZzxHmvKmuYc6n31jyud
 X8cLhHGVJ5GpUa1yQIpD7BYO7XEZGunKOK3juik4y5Ws0QmnC2lCJsqNiMQpKelim6
 9N7+746uM+KkOkJt/VsBKQY3V+ry+IMWH7/WW3mQhPOqVOGoGkpvD7aMkGja07XeF+
 n6G4NF77KK839CjQ3630RxsJdLLswtCm/uLlvRZvDyMg1I8FcWvtrYWei/1uYOKkNv
 PUt9pNNePo90w==
Message-ID: <sashiko-outbox-258607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] drm/intel-display: introduce new kernel module for
 Intel display
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <d755c4cd95ac857a6309c08c9ea1dcdc3d89da1d.1796814624.git.jani.nikula@intel.com>
References: <cover.1796814624.git.jani.nikula@intel.com>
 <d755c4cd95ac857a6309c08c9ea1dcdc3d89da1d.1796814624.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:40:48 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] drm/intel-display: missing Kconfig selects on DRM_INTEL_DISPLAY
  break builds
- [High] drm/intel-display: -DI915 breaks PREEMPT_RT and adds mmio.lock
  on xe vblank
- [High] drm/intel-display: intel_audio_component_ops.owner fails to pin
  i915 and xe
- [High] drm/intel-display: GMBUS/SDVO I2C owner fails to pin i915 and
  xe on rmmod
- [High] drm/intel-display: intelfb_ops fails to pin parent i915/xe
  module
- [High] drm/intel-display: I2C adapters pin intel-display instead of
  parent driver
- [Medium] drm/intel-display: default m drops or downgrades i915 and xe
  on olddefconfig
- [Medium] drm/intel-display: DRM_INTEL_DISPLAY_DP_TUNNEL drops default
  y on new configs
- [Medium] drm/i915: DRM_I915_KUNIT_TEST orphaned and i915/.kunitconfig
  broken
- [Medium] drm/intel-display: param rename breaks i915 boot params and
  mismatches docs
- [Medium] drm/intel-display: debugfs params UAF on rmmod i915 or xe
- [Medium] drm/intel-display: debugfs_create_file_unsafe() UAF on rmmod
  i915 or xe
- [Low] drm/i915: DRM_I915_DEBUG still checks transitional
  DRM_I915_DP_TUNNEL symbol
- [Low] drm/intel-display: misplaced EXPORT_SYMBOL_NS() for pm_suspend
  functions
--

commit d88d284c5aeafc93d6d630a9907591889b6dd95a
Author: Jani Nikula <jani.nikula@intel.com>

drm/intel-display: introduce new kernel module for Intel display

This commit moves the shared Intel display code out of the i915 and xe
drivers into a dedicated intel-display kernel module, exporting the
required entry points in the INTEL_DISPLAY namespace and introducing
Kconfig options for it.

> diff --git a/drivers/gpu/drm/i915/Kconfig b/drivers/gpu/drm/i915/Kconfig
> index 71426b9c91f00..f1b259be557c7 100644
> --- a/drivers/gpu/drm/i915/Kconfig
> +++ b/drivers/gpu/drm/i915/Kconfig

[ ... ]

> @@ -154,20 +155,6 @@ config DRM_I915_PXP
>  	  protected session and manage the status of the alive software session,
>  	  as well as its life cycle.
> =20
> -config DRM_I915_DP_TUNNEL
> -	bool "Enable DP tunnel support"
> -	depends on DRM_I915
> -	depends on USB4
> -	select DRM_DISPLAY_DP_TUNNEL
> -	default y

[Severity: Low]
Should DRM_I915_DEBUG in drivers/gpu/drm/i915/Kconfig.debug also be
updated to check DRM_INTEL_DISPLAY_DP_TUNNEL?

It still has "select DRM_DISPLAY_DP_TUNNEL_STATE_DEBUG if
DRM_I915_DP_TUNNEL".  Because DRM_I915_DP_TUNNEL is now a transitional
symbol that evaluates to n on new or re-saved configs, DP tunnel state
debugging will no longer be selected under DRM_I915_DEBUG.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/Kconfig b/drivers/gpu/drm/i915/=
display/Kconfig
> new file mode 100644
> index 0000000000000..26bb628e7a38c
> --- /dev/null
> +++ b/drivers/gpu/drm/i915/display/Kconfig
> @@ -0,0 +1,44 @@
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
intel-display.o directly links against?

All the display helper selects (DRM_KMS_HELPER, DRM_DISPLAY_HELPER and
its DP/DSC/HDCP/HDMI sub-helpers, DRM_PANEL, DRM_MIPI_DSI, I2C,
I2C_ALGOBIT, DRM_CLIENT_SELECTION, FB_IOMEM_HELPERS, ACPI_VIDEO and its
dependencies, CEC_CORE, and SND_HDA_I915) still live only on DRM_I915,
DRM_XE, and DRM_XE_DISPLAY.

With DRM_INTEL_DISPLAY=3Dm and both DRM_I915=3Dn and DRM_XE=3Dn, or with
DRM_INTEL_DISPLAY=3Dy and modular drivers, those dependencies are either
missing or modular, causing unmet direct dependency warnings (such as
DRM_DISPLAY_DP_TUNNEL without DRM_DISPLAY_HELPER) and vmlinux link
failures.

> +	default m

[Severity: Medium]
Can "default m" silently drop or downgrade existing i915 and xe
configurations on make olddefconfig?

Kconfig rewrites literal m to "m && MODULES", so on a monolithic config
(CONFIG_MODULES=3Dn) with DRM_I915=3Dy, DRM_INTEL_DISPLAY evaluates to n
and silently disables DRM_I915 because of its new dependency.  On a
modular config with built-in DRM_I915=3Dy or DRM_XE=3Dy, it silently
downgrades both to m, and on unrelated PCI/DRM configs it enables
building intel-display.ko unconditionally.

[ ... ]

> +config DRM_INTEL_DISPLAY_DP_TUNNEL
> +	bool "Enable Intel display DP tunnel support"
> +	depends on DRM_INTEL_DISPLAY
> +	depends on USB4
> +	select DRM_DISPLAY_DP_TUNNEL
> +	default DRM_I915_DP_TUNNEL || DRM_XE_DP_TUNNEL

[Severity: Medium]
Does this default disable DP tunnel support on fresh configurations?

Both DRM_I915_DP_TUNNEL and DRM_XE_DP_TUNNEL previously defaulted to y,
but without a fallback "default y" here they evaluate to n when absent
from an existing .config.  In addition, prop_get_symbol() in
scripts/kconfig/symbol.c only recognizes a single symbol expression, so
this compound OR expression does not suppress the oldconfig prompt
during migration.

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

[Severity: High]
Does defining -DI915 unconditionally here break CONFIG_PREEMPT_RT on xe
and add unnecessary spinlock overhead to xe vblank paths?

Previously xe compiled intel_vblank.o without -DI915, making
intel_vblank_section_enter() a no-op.  With -DI915 enabled,
i915_get_crtc_scanoutpos() and intel_get_crtc_scanline() disable
hardware interrupts via local_irq_save() and then acquire the sleeping
spinlock_t display->mmio.lock, triggering sleeping-in-atomic bugs on
PREEMPT_RT (including from display tracepoints, since -DNOTRACE is not
set here either).

Even on non-RT kernels, xe platforms (DISPLAY_VER >=3D 12) never use
display->mmio.lock for register access, so this adds a display-wide
spinlock across all pipes on every vblank IRQ and pageflip.

[ ... ]

> +	intel_audio.o \

[Severity: High]
Does moving intel_audio.o into intel-display.ko break snd_hda_intel
module pinning of i915.ko and xe.ko?

intel_audio_component_ops sets .owner =3D THIS_MODULE, which now resolves
to intel-display.ko.  hdac_component_master_bind() calls
try_module_get(acomp->ops->owner) to keep the GPU driver loaded while
lockless HDA callbacks run, so rmmod i915 or rmmod xe is no longer
blocked with -EBUSY while audio is bound:

CPU0                              CPU1
snd_hdac_display_power()
  if (acomp->ops) ...
                                  rmmod i915 / xe
                                    intel_audio_component_unbind()
                                    intel_display_device_remove()
                                      kfree(display)
  acomp->ops->get_power(...)
    display->parent->rpm->get()   <-- use-after-free / unloaded text

This can dereference freed struct intel_display and jump into unloaded
parent module text.  The audio component ops should pin the parent GPU
driver module instead.

[ ... ]

> +	intel_display_params.o \

[Severity: Medium]
Will moving intel_display_params.o into intel-display.ko without
compatibility aliases break existing i915 and xe boot parameters?

Every display parameter moves from i915.<param> or xe.<param> to
intel-display.<param>, breaking documented options such as
i915.invert_brightness=3D in
Documentation/admin-guide/kernel-parameters.txt as well as other
non-unsafe parameters.

In-tree references were also not updated, so
intel_display_snapshot_print(), intel_display_debugfs.c,
intel_de_arm_unclaimed_mmio_detection(), intel_dp_aux_backlight.c, and
Kconfig.debug still refer to i915.<param> or xe.<param>.

[ ... ]

> +intel-display-$(CONFIG_DRM_FBDEV_EMULATION) +=3D \
> +	intel_fbdev.o

[Severity: High]
Can rmmod i915 or rmmod xe now succeed while /dev/fb0 is open, leading
to a use-after-free when /dev/fb0 is later mmapped or closed?

intelfb_ops sets .owner =3D THIS_MODULE (now intel-display.ko) and lacks
.fb_open and .fb_release callbacks to pin
fb_helper->dev->driver->fops->owner like drm_fbdev_ttm_fb_ops does.
When /dev/fb0 is open, fb_open() pins only intel-display.ko, so
unloading i915.ko or xe.ko proceeds and frees the parent driver module
while fb_info stays alive.

A subsequent mmap() or close() then invokes intel_fbdev_mmap() or
intel_fbdev_fb_destroy(), calling through display->parent and
dev->driver->release() into unloaded module text.

> +
> +intel-display-$(CONFIG_DEBUG_FS) +=3D \
> +	intel_display_debugfs.o \
> +	intel_display_debugfs_params.o \
> +	intel_pipe_crc.o

[Severity: Medium]
Can keeping an open int parameter file under debugfs across rmmod i915
or rmmod xe trigger a use-after-free?

intel_display_debugfs_create_int() registers &display->params.x with
debugfs_create_file_unsafe() and intel_display_param_int_fops, which
sets .owner =3D THIS_MODULE and omits debugfs_file_get() on read and
write.  Because THIS_MODULE now pins intel-display.ko rather than
i915.ko or xe.ko, rmmod frees display via intel_display_device_remove()
while the fd remains open, leaving subsequent reads and writes to
dereference freed memory.

[Severity: Medium]
Does intel_display_debugfs_create_uint() have the same use-after-free
lifetime bug when unloading i915 or xe?

It also uses debugfs_create_file_unsafe() with .owner =3D THIS_MODULE on
intel_display_param_uint_fops and no debugfs_file_get() protection in
its show or write callbacks, so a read or 4-byte write on an open fd
after rmmod i915 or rmmod xe accesses freed struct intel_display slab
memory.

[ ... ]

> +	intel_gmbus.o \

[Severity: High]
Will rmmod i915 or rmmod xe now hang in uninterruptible sleep if a
GMBUS /dev/i2c-N device is open?

intel_gmbus_setup() sets bus->adapter.owner =3D THIS_MODULE, which now
pins intel-display.ko instead of the parent GPU driver when userspace
opens /dev/i2c-N.  Instead of returning -EBUSY, rmmod proceeds past
intel_irq_uninstall() and blocks indefinitely in
intel_gmbus_teardown() -> i2c_del_adapter() ->
wait_for_completion(&adap->dev_released) while the open fd can still
issue transfers against the partially torn-down device.

[ ... ]

> +	intel_sdvo.o \

[Severity: High]
Does intel_sdvo_init_ddc_proxy() suffer the same I2C adapter owner
mismatch on rmmod i915?

It sets ddc->ddc.owner =3D THIS_MODULE, so an open /dev/i2c-N descriptor
on an SDVO DDC proxy adapter pins intel-display.ko instead of i915.ko.
Unloading i915 then proceeds through intel_irq_uninstall() and
intel_mode_config_cleanup() and hangs indefinitely in i2c_del_adapter()
while concurrent I2C transfers can still run against the torn-down
device.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/driver=
s/gpu/drm/i915/display/intel_display_driver.c
> index c13471a5a10e7..861b23e0446d6 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_driver.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_driver.c

[ ... ]

> @@ -784,11 +797,13 @@ static int __intel_display_driver_pm_suspend(struct=
 intel_display *display, bool
> =20
>  	return ret;
>  }
> +EXPORT_SYMBOL_NS(intel_display_driver_pm_suspend, "INTEL_DISPLAY");
> =20
>  int intel_display_driver_pm_suspend(struct intel_display *display)
>  {
>  	return __intel_display_driver_pm_suspend(display, false);
>  }
> +EXPORT_SYMBOL_NS(intel_display_driver_pm_suspend_late, "INTEL_DISPLAY");
> =20
>  void intel_display_driver_pm_suspend_late(struct intel_display *display,=
 bool s2idle)
>  {

[Severity: Low]
Both EXPORT_SYMBOL_NS() directives here are shifted up by one function:
intel_display_driver_pm_suspend is exported after the static helper
__intel_display_driver_pm_suspend(), and
intel_display_driver_pm_suspend_late is exported after
intel_display_driver_pm_suspend().  Each export should immediately
follow its own function definition.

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
>  i915_display_test-y =3D \
>  	intel_dp_link_test.o

[Severity: Medium]
Does switching the KUnit build gate here break
drivers/gpu/drm/i915/.kunitconfig and leave DRM_I915_KUNIT_TEST
orphaned?

drivers/gpu/drm/i915/.kunitconfig still sets CONFIG_DRM_I915=3Dy and
CONFIG_DRM_I915_KUNIT_TEST=3Dy without CONFIG_DRM_INTEL_DISPLAY=3Dy or
CONFIG_DRM_INTEL_DISPLAY_KUNIT_TEST=3Dy, so running kunit.py with it
downgrades DRM_I915 to m and builds no display KUnit tests.
DRM_I915_KUNIT_TEST in drivers/gpu/drm/i915/Kconfig.debug is also no
longer referenced by any Makefile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796814624.gi=
t.jani.nikula@intel.com?part=3D7
