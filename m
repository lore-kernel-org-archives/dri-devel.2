Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FAE606A682
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCBz50oe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 704FA10E4F9;
	Sun, 13 Dec 2026 10:23:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 830CE10E57A
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:23:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EE281605E3;
 Sun, 13 Dec 2026 10:23:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F62D1F00936;
 Sun, 13 Dec 2026 10:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797157420;
 bh=BuFdVgPFE25wckZ2hrd8W1yUKeyxz2x92J/bmDrEUmo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UCBz50oeqb/0D7slgNZg7nTP0pS88l59O8tja8Bw87GBVpwDZUbxjYlbD5Cp+5VR5
 B6TTwNy2gGGtJ3yySa4GpVZKCCM1/n8OyHXhxP6WnfTS35adDcpsd16gqOGk2zt/RP
 uoOQBRKsPC7vi6s2Az48RGqOpTm8gRzhzAsm7h6u/PSpiuxa7fsi5lo7ZoR+ZfFO9U
 WczVpC7UITKNzi98KtpQIMcZEYbfJEWFwzt5aSXvWvG0YpZaemN9a59u4djv73ZwFW
 E11rlCkdEWKJ9JHoQ8kgoBSPrAZKjcC+N3WaWxFDOgxjwZkt6ZG6rVAmSc9WI2OmJi
 f0W4eAqxnNb/g==
Message-ID: <sashiko-outbox-266631@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 14/22] drm/meson: add a driver for the T7 VPU and
 HDMI TX
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org,
 olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-15-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-15-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:23:39 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/meson: clipped src subtraction corrupts T7 OSD DMA address
- [Medium] drm/meson: dumb_create() lacks 16-byte pitch alignment for T7
  OSD
- [Medium] drm/meson: missing firmware framebuffer handoff and nomodeset
  support on T7
- [Medium] drm/meson: missing drm_dev_enter() guards allow UAF on device
  unbind
- [Medium] drm/meson: t7_crtc_atomic_enable() enables vblank after clock
  failure
- [Medium] drm/meson: t7_plane_atomic_check() misses 12-bit pitch upper
  bound
- [Medium] drm/meson: missing vsync IRQ sync in CRTC disable and PM
  suspend
- [Medium] drm/meson: t7_crtc_mode_valid() allows vfront=3D1 exceeding
  max_lncnt
- [Medium] drm/meson: meson_t7_hdmi_disable() can underflow PHY
  power_count
- [Medium] drm/meson: t7_ddc_wait() discards start timeout and polls 4
  ms per chunk
- [Low] drm/meson: stray select REGMAP added to unrelated DRM_MESON
  Kconfig
--

commit c2273a7dc5db02875a0e57289df18dbc6c74eb8f
Author: Lucas Tanure <tanure@linux.com>

drm/meson: add a driver for the T7 VPU and HDMI TX

This commit adds a new DRM driver for the Amlogic T7 VPU and HDMI
transmitter, supporting OSD1 primary plane scanout, HDMI output up to
165 MHz, infoframes, hotplug detection, and suspend/resume.

> diff --git a/drivers/gpu/drm/meson/Kconfig b/drivers/gpu/drm/meson/Kconfig
> index 417f79829cf8f..ea8cb00b6d91a 100644
> --- a/drivers/gpu/drm/meson/Kconfig
> +++ b/drivers/gpu/drm/meson/Kconfig
> @@ -8,6 +8,7 @@ config DRM_MESON
>  	select DRM_DISPLAY_HELPER
>  	select DRM_BRIDGE_CONNECTOR
>  	select DRM_GEM_DMA_HELPER
> +	select REGMAP
>  	select DRM_DISPLAY_CONNECTOR
>  	select VIDEOMODE_HELPERS
>  	select REGMAP_MMIO

[Severity: Low]
Is this select REGMAP addition to DRM_MESON intentional?  DRM_MESON
already selects REGMAP_MMIO (which implies REGMAP), and the commit
message only describes adding the separate DRM_MESON_T7 driver.

[ ... ]

> diff --git a/drivers/gpu/drm/meson/meson_t7_drv.c b/drivers/gpu/drm/meson=
/meson_t7_drv.c
> new file mode 100644
> index 0000000000000..c55f32c646d46
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/meson_t7_drv.c

[ ... ]

> +static int t7_plane_atomic_check(struct drm_plane *plane,
> +				 struct drm_atomic_commit *state)
> +{
> +	struct drm_plane_state *ps =3D drm_atomic_get_new_plane_state(state, pl=
ane);
> +	struct drm_crtc_state *cs =3D NULL;
> +	int ret;
> +
> +	if (ps->crtc)
> +		cs =3D drm_atomic_get_new_crtc_state(state, ps->crtc);
> +
> +	ret =3D drm_atomic_helper_check_plane_state(ps, cs, DRM_PLANE_NO_SCALIN=
G,
> +						  DRM_PLANE_NO_SCALING, false,
> +						  true);
> +	if (ret || !ps->visible)
> +		return ret;
> +
> +	/* The OSD takes the address and the line stride in 16-byte units. */
> +	if (ps->fb->offsets[0] & 0xf || ps->fb->pitches[0] & 0xf)
> +		return -EINVAL;
> +
> +	return 0;
> +}

[Severity: Medium]
Should t7_plane_atomic_check() also reject pitches that exceed the 12-bit
hardware stride field?

t7_osd_write() programs s->stride (fb->pitches[0] >> 4) into bits 11:0 of
blk2_cfg_w4, so a 16-byte-aligned pitch of 65536 bytes or more passes
validation and is silently truncated modulo 65536 (writing 0 for 65536),
corrupting scanout.  Rejecting (ps->fb->pitches[0] >> 4) > 0xfff here
would prevent that.

> +
> +static void t7_plane_atomic_update(struct drm_plane *plane,
> +				   struct drm_atomic_commit *state)
> +{
> +	struct meson_t7_drm *t7 =3D to_t7(plane->dev);
> +	const struct t7_osd *osd =3D t7_plane_osd(plane);
> +	struct drm_plane_state *ps =3D drm_atomic_get_new_plane_state(state, pl=
ane);
> +	struct t7_osd_state *s =3D &t7->osd_next[osd->id];
> +	struct drm_framebuffer *fb =3D ps->fb;
> +	struct drm_rect *d =3D &ps->dst;
> +	u32 src_x =3D ps->src.x1 >> 16, src_y =3D ps->src.y1 >> 16;

[ ... ]

> +	addr =3D drm_fb_dma_get_gem_addr(fb, ps, 0);
> +	addr -=3D src_y * fb->pitches[0] + src_x * fb->format->cpp[0];

[ ... ]

> +	s->addr =3D addr >> 4;

[Severity: High]
Can subtracting src_x and src_y from drm_fb_dma_get_gem_addr() corrupt
the OSD DMA base address when a plane is clipped at the left or top edge?

drm_fb_dma_get_gem_addr() offsets obj->dma_addr by the unclipped
ps->src_x and ps->src_y, whereas src_x and src_y here come from the
clipped ps->src.x1 and ps->src.y1.  Because
drm_atomic_helper_check_plane_state() clips before checking
can_position, a plane with negative crtc_x or crtc_y whose clipped dst
still covers the CRTC passes validation with ps->src.x1 > ps->src_x or
ps->src.y1 > ps->src_y.

Subtracting the larger clipped offset moves addr before the GEM buffer
(or underflows it), so s->addr =3D addr >> 4 programs an out-of-bounds
DMA address and causes the OSD to read physical memory preceding the
buffer.  Computing addr directly from
drm_fb_dma_get_gem_obj(fb, 0)->dma_addr + fb->offsets[0] would avoid the
round-trip subtraction.

[ ... ]

> +static void t7_crtc_atomic_enable(struct drm_crtc *crtc,
> +				  struct drm_atomic_commit *state)
> +{

[ ... ]

> +	t7_vpu_write(t7, ENCP_VIDEO_EN, 0);
> +	t7_vpu_write(t7, ENCI_VIDEO_EN, 0);
> +	if (meson_t7_hdmi_set_clk(t7, m, conn_state->hdmi.tmds_char_rate))
> +		drm_err(&t7->drm, "HDMI clocks failed\n");
> +	t7_encp_set_timing(t7, m);

[ ... ]

> +	t7_vpu_write(t7, ENCP_VIDEO_EN, 1);
> +	if (meson_t7_hdmi_phy_on(t7))
> +		drm_err(&t7->drm, "HDMI PHY power on failed\n");
> +
> +	drm_crtc_vblank_on(crtc);
> +}

[Severity: Medium]
If meson_t7_hdmi_set_clk() fails here, does calling drm_crtc_vblank_on()
cause every subsequent atomic commit to time out?

On error, meson_t7_hdmi_set_clk() leaves t7->vid_clks (including
cts_encp) disabled, so ENCP cannot generate vsync interrupts.  Calling
drm_crtc_vblank_on() anyway makes drm_crtc_vblank_get() succeed in
t7_crtc_atomic_flush() instead of taking its immediate-completion
fallback, stalling drm_atomic_helper_wait_for_flip_done() for 10 seconds
on this commit and every later commit until the CRTC is disabled.

> +
> +static void t7_crtc_atomic_disable(struct drm_crtc *crtc,
> +				   struct drm_atomic_commit *state)
> +{

[ ... ]

> +	drm_crtc_vblank_off(crtc);
> +
> +	t7_osd_disable(t7, &t7_osd1);
> +	t7_vpu_write(t7, VPU_HDMI_SETTING, 0);
> +	t7_vpu_write(t7, ENCP_VIDEO_EN, 0);
> +	meson_t7_hdmi_disable(t7);

[Severity: Medium]
Can an in-flight t7_vsync_irq() race with CRTC teardown and system
suspend because vsync_irq is never synchronized?

t7_crtc_funcs does not implement .sync_vblank, so drm_crtc_vblank_off()
returns without waiting for an already-running t7_vsync_irq() on another
CPU, and t7_pm_suspend() only disables hpd_irq:

CPU0                                CPU1 (<hardirq>)
                                    t7_vsync_irq()
t7_crtc_atomic_disable()
  drm_crtc_vblank_off()
    t7_disable_vblank()
  t7_osd_disable()
  meson_t7_hdmi_disable()
    clk_bulk_disable_unprepare()
                                      t7_vpu_read(VPU_VENCP_STAT)
                                        <-- unclocked MMIO read

During a modeset, an unsynchronized t7_vsync_irq() also races with the
unlocked write to t7->vsync_limit in t7_crtc_atomic_enable() and the
unlocked t7->osd_hw_on update in t7_osd_disable().  Implementing
.sync_vblank with synchronize_irq(t7->vsync_irq) would close these
races.

[ ... ]

> +static enum drm_mode_status t7_crtc_mode_valid(struct drm_crtc *crtc,
> +					       const struct drm_display_mode *m)
> +{
> +	if (m->flags & DRM_MODE_FLAG_INTERLACE)
> +		return MODE_NO_INTERLACE;
> +	if (m->flags & DRM_MODE_FLAG_DBLSCAN)
> +		return MODE_NO_DBLESCAN;
> +	if (m->flags & DRM_MODE_FLAG_DBLCLK)
> +		return MODE_BAD;
> +	/* t7_encp_set_timing() needs these minimum front porches. */
> +	if (m->hsync_start - m->hdisplay < 6)
> +		return MODE_HBLANK_NARROW;
> +	if (m->vsync_start - m->vdisplay < 1)
> +		return MODE_VBLANK_NARROW;
> +
> +	return MODE_OK;
> +}

[Severity: Medium]
Does allowing a 1-line vertical front porch here break vertical DE
timing in t7_encp_set_timing()?

When vfront is 1 (as in standard VESA DMT modes such as 800x600@60Hz
and 1280x1024@60Hz), t7_encp_set_timing() computes
de_v_end =3D vtot - (vfront - 1) =3D vtot and writes it to
ENCP_DE_V_END_EVEN, which exceeds ENCP_VIDEO_MAX_LNCNT (vtot - 1).
Either rejecting vfront < 2 (matching the hfront < 6 check) or placing
VSO at line 0 as meson_venc_hdmi_get_dmt_vmode() does would keep
ENCP_DE_V_END_EVEN within range.

[ ... ]

> +static int t7_connector_detect_ctx(struct drm_connector *connector,
> +				   struct drm_modeset_acquire_ctx *ctx,
> +				   bool force)
> +{
> +	struct meson_t7_drm *t7 =3D to_t7(connector->dev);
> +	enum drm_connector_status status;
> +	int ret, idx;
> +
> +	if (!drm_dev_enter(&t7->drm, &idx))
> +		return connector_status_disconnected;
> +
> +	status =3D meson_t7_hdmi_hpd(t7) ? connector_status_connected :
> +					 connector_status_disconnected;
> +	drm_dev_exit(idx);
> +
> +	/*
> +	 * Always run the hotplug helper: a monitor can be replaced within
> +	 * the debounce time, with no visible status change.
> +	 */
> +	ret =3D drm_atomic_helper_connector_hdmi_hotplug(connector, ctx, status=
);
> +	return ret =3D=3D -EDEADLK ? ret : status;
> +}

[Severity: Medium]
Can calling drm_dev_exit() before
drm_atomic_helper_connector_hdmi_hotplug() cause a use-after-free on
device unbind?

All hardware resources (t7->cor, t7->vpu, clocks, and PHY) are
devm-managed and freed when t7_remove() returns, even while open DRM
file descriptors keep struct meson_t7_drm alive:

CPU0                                CPU1
t7_connector_detect_ctx()
  drm_dev_enter()
  meson_t7_hdmi_hpd()
  drm_dev_exit()
                                    t7_remove()
                                      drm_dev_unplug()
                                      devres_release_all()
                                        /* frees t7->cor, unmaps MMIO */
  drm_atomic_helper_connector_hdmi_hotplug()
    ... -> t7_read_edid_block()
      cor_wr(t7, LM_DDC_IVCTX, ...)  <-- use-after-free

The same missing drm_dev_enter()/drm_dev_exit() protection affects
t7_connector_read_edid() (also reachable via sysfs status_store() ->
force_ctx), t7_connector_tmds_char_rate_valid(), and the CRTC atomic
and vblank callbacks.

[ ... ]

> +static const struct drm_driver t7_drm_driver =3D {
> +	.driver_features =3D DRIVER_GEM | DRIVER_MODESET | DRIVER_ATOMIC,
> +	.fops =3D &t7_fops,
> +	DRM_GEM_DMA_DRIVER_OPS_WITH_DUMB_CREATE(drm_gem_dma_dumb_create),
> +	DRM_FBDEV_DMA_DRIVER_OPS,

[Severity: Medium]
Will dumb buffers fail t7_plane_atomic_check() on displays whose line
stride is not naturally 16-byte aligned, such as 1366x768?

drm_gem_dma_dumb_create() calls drm_mode_size_dumb() with
hw_pitch_align =3D 0, so a 1366-pixel framebuffer gets an unaligned pitch
(5464 bytes at 32 bpp) that t7_plane_atomic_check() rejects with
-EINVAL.  Providing a custom dumb_create callback using
drm_mode_size_dumb(drm, args, 16, 0) and
drm_gem_dma_dumb_create_internal() (like meson_dumb_create()) would
guarantee the 16-byte alignment.

[ ... ]

> +	t7_hw_init(t7);
> +
> +	ret =3D t7_kms_init(t7);

[Severity: Medium]
Should t7_probe() call aperture_remove_all_conflicting_devices() before
t7_hw_init() to hand off from firmware framebuffer drivers?

If U-Boot exposes a simple-framebuffer node, simpledrm or simplefb will
remain bound while this driver reprograms the VPU and HDMI TX, breaking
console handoff.

Similarly, registering the driver with drm_module_platform_driver()
instead of module_platform_driver() would honor the nomodeset kernel
parameter via drm_firmware_drivers_only().

[ ... ]

> diff --git a/drivers/gpu/drm/meson/meson_t7_hdmi.c b/drivers/gpu/drm/meso=
n/meson_t7_hdmi.c
> new file mode 100644
> index 0000000000000..e9eeb4c0f4205
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/meson_t7_hdmi.c

[ ... ]

> +void meson_t7_hdmi_disable(struct meson_t7_drm *t7)
> +{
> +	phy_power_off(t7->phy);
> +	if (t7->vid_clks_on) {
> +		clk_bulk_disable_unprepare(T7_NUM_VID_CLKS, t7->vid_clks);
> +		t7->vid_clks_on =3D false;
> +	}
> +}

[Severity: Medium]
Can calling phy_power_off() unconditionally underflow phy->power_count?

If meson_t7_hdmi_phy_on() fails in t7_crtc_atomic_enable() (or the
early return on NULL connector is hit), phy_power_on() does not
increment phy->power_count.  A later CRTC disable then decrements
phy->power_count from 0 to -1, does an unbalanced runtime PM put and
regulator disable, and causes the next phy_power_on() to skip
phy->ops->power_on() because power_count is no longer 0.  Tracking PHY
state with a flag like t7->vid_clks_on would prevent the imbalance.

[ ... ]

> +/* Wait for the DDC engine to start, then to finish the transfer. */
> +static int t7_ddc_wait(struct meson_t7_drm *t7)
> +{
> +	unsigned int st;
> +
> +	/*
> +	 * A short transfer can end before the first read, so a timeout
> +	 * while waiting for the start is not an error.
> +	 */
> +	regmap_read_poll_timeout(t7->cor, DDC_STATUS_IVCTX, st,
> +				 st & DDC_STATUS_BUSY, 20, 4000);
> +	return regmap_read_poll_timeout(t7->cor, DDC_STATUS_IVCTX, st,
> +					!(st & DDC_STATUS_BUSY), 50, 100000);
> +}

[Severity: Medium]
Does discarding the return value of the first regmap_read_poll_timeout()
cause a 256 ms polling storm and mask DDC transfer failures?

Whenever DDC_STATUS_BUSY is not observed as 1 (such as a DDC NACK on a
disconnected sink or preemption before the first read), the first poll
spins for the full 4 ms with 6-20 us usleep_range() wakeups, and the
second poll then returns 0 immediately.  Across 16 8-byte chunks per
EDID block this stalls for 64 ms while holding t7->tx_lock and DRM
modeset locks, and because t7_read_edid_block() returns 0 with stale
non-zero FIFO bytes, edid_block_read() runs all 4 retries (256 ms
total).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D14
