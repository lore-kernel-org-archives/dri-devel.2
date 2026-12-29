Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AE0606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxBECa15
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0443310EBDC;
	Tue, 29 Dec 2026 16:56:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F293210F2D4
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:56:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1AB3A6183C;
 Tue, 29 Dec 2026 16:56:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 952BF1F000E7;
 Tue, 29 Dec 2026 16:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798563381;
 bh=FrYBQl5egzMbKKDdo0ZJVy6O8q2T5Hi+kbN0PEGVPQ8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mxBECa15vAk9hzT9beyhCvqqcxTQeFVMVyp0N3Ef/tXfkRSgRcsk/B9Cs40lx3x7v
 AqQ0JeYv40GXybBom2sxVVHUXdEMp0CgtJHQwVVkjCHyZSqeEldDI7FuYHnrGYKXHJ
 CyxrVazRHkOfmxn/Eonh2EEgBKSBbIJXDEOZ5akl0xK8umOqJjD0aT922NmYh24rRY
 4Tqzc2LQ+Fj7QjCqEdJg2STqu7IisUjV4BVpE1MIcCrbV3Nwd28EsVybSXmdwTKik6
 4YtcKcKDT6rzsbmL3XwQVEcvpPZmyfMWB78A6DH167KI6uafVbKrSWCNHrPQhWxl4f
 GJ0RP4woqoAdg==
Message-ID: <sashiko-outbox-291858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/6] drm/lcdif: Implement hw state readout
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261229163429.400131-4-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
 <20261229163429.400131-4-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:56:21 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/lcdif: build failure from missing DRM state readout headers
  and APIs
- [High] drm/lcdif: skipped first modeset leaves bootloader format and
  pitch active
- [High] drm/lcdif: premature pm_runtime_put_sync() resets LCDIF
  mid-readout
- [Medium] drm/lcdif: lcdif_readout_mode() omits PHSYNC and PVSYNC flags
  on readout
- [Medium] drm/lcdif: lcdif_encoder_get_current_crtc() ignores activity
  and multi-endpoint topology
- [Medium] drm/lcdif: probe error paths leak RPM ref, clocks, and vblank
  state
- [Medium] drm/lcdif: ignored pm_runtime_get_sync() errors in readout
  and install hooks
- [Medium] drm/lcdif: skipped modeset leaves FIFO panic and AXI burst
  unconfigured
- [Medium] drm/lcdif: stale D0 IRQs and vblank enabled before
  devm_request_irq()
- [Low] drm/lcdif: lcdif_plane_primary_readout_state() rejects
  advertised YCbCr422 formats
- [Low] drm/lcdif: lcdif_is_running() misses partial enable, skips
  hw_reset
- [Low] drm/lcdif: missing create_handle in lcdif_readout_fb_funcs
  breaks GETFB
--

commit 8ae9c567182b6abc4a0791058dd051ebb6eb9bbe
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

drm/lcdif: Implement hw state readout

This commit implements hardware state readout callbacks for the LCDIF CRTC,
encoder, and primary plane so that the initial modeset can be skipped when
the bootloader has already configured the display.

> diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lc=
dif_drv.c
> index 4849326eea61e..3b3276b013643 100644
> --- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
> +++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
> @@ -17,6 +17,7 @@
> =20
>  #include <drm/clients/drm_client_setup.h>
>  #include <drm/drm_atomic_helper.h>
> +#include <drm/drm_atomic_state_readout_helper.h>
>  #include <drm/drm_bridge.h>
>  #include <drm/drm_bridge_connector.h>
>  #include <drm/drm_drv.h>

[Severity: High]
Does this depend on an unmerged DRM atomic state readout series?  Neither
drm/drm_atomic_state_readout.h nor drm/drm_atomic_state_readout_helper.h
exists in this tree, nor do the atomic_sro_* vtable fields, struct
drm_atomic_sro_state, or the drm_atomic_helper_sro_* /
drm_atomic_helper_*_compare_state() helpers, so building
CONFIG_DRM_IMX_LCDIF fails unconditionally.

> @@ -40,10 +41,25 @@ static const struct drm_mode_config_funcs lcdif_mode_=
config_funcs =3D {
>  	.atomic_check		=3D drm_atomic_helper_check,
>  	.atomic_commit		=3D drm_atomic_helper_commit,
>  	.hw_reset		=3D drm_mode_config_helper_hw_reset,
> +	.atomic_sro_readout_state =3D drm_atomic_helper_sro_readout_state,
>  };
> =20
>  static const struct drm_mode_config_helper_funcs lcdif_mode_config_helpe=
rs =3D {
>  	.atomic_commit_tail =3D drm_atomic_helper_commit_tail_rpm,
> +	.atomic_sro_build_state =3D drm_atomic_helper_sro_build_state,
> +	.atomic_sro_install_state =3D drm_atomic_helper_sro_install_state,
> +};
> +
> +static struct drm_crtc *
> +lcdif_encoder_get_current_crtc(struct drm_encoder *encoder)
> +{
> +	struct lcdif_drm_private *lcdif =3D to_lcdif_drm_private(encoder->dev);
> +
> +	return &lcdif->crtc;
> +}

[Severity: Medium]
Can lcdif_encoder_get_current_crtc() return &lcdif->crtc for inactive
encoders when multiple endpoints are present?

lcdif_attach_bridge() allocates a separate encoder using
lcdif_encoder_funcs for each available endpoint, and on i.MX93 the lcdif
node has three output endpoints (DPI, LDB, and MIPI DSI).  Returning
&lcdif->crtc unconditionally associates inactive encoders and their bridge
chains with the CRTC, which can cause downstream bridge readout callbacks
(such as fsl_ldb_readout_state()) to fail with -EINVAL, and also reports
encoders as bound when LCDIF is not running.

> diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lc=
dif_kms.c
> index f9f72b9cbd8ac..d784486848da0 100644
> --- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
> +++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c

[ ... ]

> @@ -44,6 +49,14 @@ to_lcdif_crtc_state(struct drm_crtc_state *s)
>  	return container_of(s, struct lcdif_crtc_state, base);
>  }
> =20
> +/* The bus flags that can be read out from the hardware */
> +#define LCDIF_BUS_FLAGS_MASK	(DRM_BUS_FLAG_DE_LOW | \
> +				 DRM_BUS_FLAG_PIXDATA_DRIVE_NEGEDGE)
> +
> +static const struct drm_framebuffer_funcs lcdif_readout_fb_funcs =3D {
> +	.destroy =3D drm_gem_fb_destroy,
> +};

[Severity: Low]
Should lcdif_readout_fb_funcs also set .create_handle =3D
drm_gem_fb_create_handle?

Because .create_handle is NULL, drm_mode_getfb() immediately returns
-ENODEV for the readout framebuffer even on unprivileged metadata queries,
whereas drm_mode_getfb2_ioctl() succeeds because fb->obj[0] is populated.

> @@ -603,6 +616,173 @@ static void lcdif_crtc_hw_reset(struct drm_crtc *cr=
tc)
>  	pm_runtime_put_sync(drm->dev);
>  }
> =20
> +static bool lcdif_is_running(struct lcdif_drm_private *lcdif)
> +{
> +	return (readl(lcdif->base + LCDC_V8_DISP_PARA) & DISP_PARA_DISP_ON) &&
> +	       (readl(lcdif->base + LCDC_V8_CTRLDESCL0_5) & CTRLDESCL0_5_EN);
> +}

[Severity: Low]
Does lcdif_is_running() miss a partially enabled controller where only one
of DISP_PARA_DISP_ON or CTRLDESCL0_5_EN is set?

lcdif_crtc_hw_reset() treats DISP_PARA_DISP_ON alone as a running
controller that requires lcdif_disable_controller().  If the bootloader
leaves only one of the two bits set, readout returns 0 with an inactive
state instead of an error, bypassing hw_reset and leaving the hardware
partially enabled until the first atomic enable.

[ ... ]

> +	/* An active high sync signal can't be told from an unspecified one */
> +	ctrl =3D readl(lcdif->base + LCDC_V8_CTRL);
> +	if (ctrl & CTRL_INV_HS)
> +		mode->flags |=3D DRM_MODE_FLAG_NHSYNC;
> +	if (ctrl & CTRL_INV_VS)
> +		mode->flags |=3D DRM_MODE_FLAG_NVSYNC;

[Severity: Medium]
Doesn't leaving DRM_MODE_FLAG_PHSYNC and DRM_MODE_FLAG_PVSYNC unset here
prevent skipping the first modeset for active-high sync modes?

drm_atomic_helper_check_modeset() compares modes with drm_mode_equal(),
which checks exact flag equality in drm_mode_match_flags().  For standard
EDID or panel modes that explicitly set DRM_MODE_FLAG_PHSYNC or
DRM_MODE_FLAG_PVSYNC, reading back 0 leaves mode_changed set, forcing a
full modeset on boot and causing post-commit state comparison mismatches.

[ ... ]

> +static int lcdif_crtc_readout_state(struct drm_crtc *crtc,
> +				    struct drm_atomic_sro_state *state,
> +				    struct drm_crtc_state *crtc_state)
> +{
> +	struct lcdif_drm_private *lcdif =3D to_lcdif_drm_private(crtc->dev);
> +	struct drm_device *drm =3D lcdif->drm;
> +	struct drm_display_mode mode =3D {};
> +	int ret =3D 0;
> +
> +	pm_runtime_get_sync(drm->dev);

[Severity: Medium]
Should lcdif_crtc_readout_state(), lcdif_plane_primary_readout_state(), and
lcdif_crtc_install_state() check the return value of pm_runtime_get_sync()?

On i.MX8MP and i.MX93, runtime resume powers on the blk-ctrl power domain
and clocks, which can fail with a negative errno.  Proceeding without
checking the return value issues immediate MMIO readl()/writel() accesses
against an unpowered LCDIF block, which can trigger a bus hang or SError.
Using pm_runtime_resume_and_get() in the readout hooks would also avoid an
unbalanced put on failure.

[ ... ]

> +out:
> +	pm_runtime_put_sync(drm->dev);
> +	return ret;
> +}

[Severity: High]
Doesn't pm_runtime_put_sync() here gate clocks and reset LCDIF before plane
readout and lcdif_crtc_install_state() run?

lcdif_load() calls pm_runtime_enable() with usage_count at 0 and no
autosuspend delay.  Dropping usage_count back to 0 synchronously runs
lcdif_rpm_suspend(), disabling all three LCDIF clocks while the controller
is scanning out, and powers off the blk-ctrl power domain (which has
stay_on =3D false on i.MX93 and i.MX8MP, asserting software reset on LCDIF).
When lcdif_plane_primary_readout_state() runs next, it reads reset
registers, sees !lcdif_is_running(), and installs an active CRTC with no
primary plane.  The same premature pm_runtime_put_sync() also occurs at the
end of lcdif_plane_primary_readout_state() before lcdif_crtc_install_state()
takes the persistent runtime PM reference.

> +static void lcdif_crtc_install_state(struct drm_crtc *crtc,
> +				     struct drm_crtc_state *crtc_state)
> +{
> +	struct lcdif_drm_private *lcdif =3D to_lcdif_drm_private(crtc->dev);
> +
> +	if (!crtc_state->active)
> +		return;
> +
> +	/* Take the reference lcdif_crtc_atomic_enable() would have taken */
> +	pm_runtime_get_sync(lcdif->drm->dev);

[Severity: Medium]
Does a probe failure after drm_mode_config_create_initial_state() leak this
runtime PM reference, the LCDIF clock enables, and the vblank state?

If platform_get_irq() or devm_request_irq() fails in lcdif_load(), the
err_pm_disable path only calls pm_runtime_disable(), which does not drop
usage_count or disable the clocks, and never calls drm_crtc_vblank_off()
(triggering drm_WARN_ON(vblank->enabled) in drm_vblank_init_release() when
drm_vblank_offdelay is 0).  Similarly, if drm_dev_register() fails in
lcdif_probe(), err_unload calls lcdif_unload() without
drm_atomic_helper_shutdown(), leaking the runtime PM reference and clock
enables.

> +	drm_crtc_vblank_on(crtc);
> +}

[Severity: Medium]
Can bootloader-enabled D0 interrupts fire continuously after handover, and
isn't drm_crtc_vblank_on() called too early here?

Because lcdif_reset_block() is skipped on handover, any interrupt left
enabled by the bootloader in LCDC_V8_INT_ENABLE_D0 (or pending in
LCDC_V8_INT_STATUS_D0) is never masked or cleared and will fire every frame
once devm_request_irq() runs.  In addition, lcdif_load() calls
drm_mode_config_create_initial_state() before platform_get_irq() and
devm_request_irq(), so when drm_vblank_offdelay is 0, drm_crtc_vblank_on()
immediately unmasks hardware VBLANK interrupts before the IRQ handler is
registered.

[ ... ]

> +	default:
> +		/* The YCbCr formats are not supported */
> +		ret =3D -EINVAL;
> +		goto out;
> +	}

[Severity: Low]
Should lcdif_plane_primary_readout_state() handle
CTRLDESCL0_5_BPP_YCbCr422?

lcdif_primary_plane_formats[] advertises YUYV, YVYU, UYVY, and VYUY, and
lcdif_plane_funcs registers atomic_sro_compare_state.  Returning -EINVAL
here causes post-commit state readout and comparison to fail whenever a
client commits one of those formats, and prevents handover if a bootloader
scans out YCbCr422.

[ ... ]

> +	reg =3D readl(lcdif->base + LCDC_V8_CTRLDESCL0_3);
> +	fb->pitches[0] =3D FIELD_GET(CTRLDESCL0_3_PITCH_MASK, reg);

[Severity: Medium]
When the first modeset is skipped, what programs the 256-byte AXI burst
settings in LCDC_V8_CTRLDESCL0_3 and the FIFO panic registers?

Normally lcdif_set_mode() configures CTRLDESCL0_3_STATE_CLEAR_VSYNC and
P_SIZE(2) | T_SIZE(2), and lcdif_enable_controller() programs
LCDC_V8_PANIC0_THRES and INT_ENABLE_D1_PLANE_PANIC_EN to boost NoC priority.
Neither readout nor lcdif_crtc_install_state() checks or configures these
registers, so if the bootloader did not set them, LCDIF can suffer FIFO
underruns and flicker under competing GPU or AXI memory traffic.

[ ... ]

> +	plane_state->fb =3D fb;
> +	plane_state->crtc =3D crtc;
> +	plane_state->visible =3D true;

[Severity: High]
If the first Linux framebuffer has a different pixel format or pitch than
the bootloader framebuffer, can skipping the first modeset leave LCDIF
scanning out with the bootloader's BPP and stride?

lcdif_plane_primary_atomic_update() only writes the DMA base address
registers (LCDC_V8_CTRLDESCL_LOW0_4 and LCDC_V8_CTRLDESCL_HIGH0_4), and
neither lcdif_plane_atomic_check() nor lcdif_crtc_atomic_check() sets
crtc_state->mode_changed when fb->format, fb->pitches[0], or YUV color
properties change.  When Linux hands over from, for example, a 32bpp
bootloader framebuffer to a 16bpp framebuffer with the same mode, LCDIF
continues scanning out with the bootloader's format and pitch, corrupting
the display and reading past the end of the smaller GEM DMA buffer into
adjacent physical memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163429.4001=
31-1-dario.binacchi@amarulasolutions.com?part=3D3
