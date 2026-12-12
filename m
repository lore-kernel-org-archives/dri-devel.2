Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B28606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpRaS7Gx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41CF010E6A9;
	Sat, 12 Dec 2026 23:02:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF77010EA19
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:02:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 841FF41687;
 Sat, 12 Dec 2026 23:02:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3845A1F01569;
 Sat, 12 Dec 2026 23:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797116557;
 bh=RKiKpOucpCnd5SeUUmzFMTNge0okhWd/OA92I+oowLs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bpRaS7GxmPYT8iPsbAFFA1sohzH+9E42Q1JAA2EmJIipH9PUwfP7FDObtY+aFR2wg
 Ow94yiUwmAPi9LUv0Gu8X94CzL1GYM/dNS8JGAQl6tqc4/Vi9tVogxwtazR/JnSOxR
 I8Q1WhDiyTdjCraASxPSUP4cD5cX8fFf6a8esgDdT5ks8Djqw0UMxw7vLcvvkazKOk
 eZnMGMmtBghev5U9o+neGb8czJ6UnZ754/JmqhltOtyBUCUWcXuiBzMPm6r3OWevet
 Wjv+dvav4/1CvjsfGZ/4mIMCRAOxu8jdAwpTncuPtjstEcVvNIrg63n0wNEUS7pY0/
 QFpv4yNnWRPzw==
Message-ID: <sashiko-outbox-266114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/solomon: Add SSD2677 e-paper driver
To: "Pablo Mazzini" <pmazzini@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212224815.548589-4-pmazzini@gmail.com>
References: <20261212224815.548589-1-pmazzini@gmail.com>
 <20261212224815.548589-4-pmazzini@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 23:02:36 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm/solomon: ssd2677_remove() unplugs before shutdown,
  skipping power-off
- [Medium] drm/solomon: ssd2677_fb_dirty() reads uninitialized ssd->next
  on full update
- [Medium] drm/solomon: unvalidated rotation in ssd2677_probe() causes
  OOB heap write
- [Medium] drm/solomon: order-8 contiguous drmm_kmalloc() allocations in
  ssd2677_probe()
- [Medium] drm/solomon: ssd2677_update() skips PTL clear on full-update
  recovery
- [Medium] drm/solomon: ssd2677_crtc_atomic_enable() ignores
  init/power-on errors
- [Medium] drm/solomon: ssd2677_write() ignores spi_max_message_size()
  limit
- [Medium] drm/solomon: ssd2677_spi_driver omits system sleep PM
  callbacks
--

commit aec2a7cc4c34b06ba7759df68baeacebc0227445
Author: Pablo Mazzini <pmazzini@gmail.com>

drm/solomon: Add SSD2677 e-paper driver

This commit adds a DRM driver for Solomon SSD2677 SPI e-paper panels,
starting with the 920x680 Good Display GDEH0576T81, along with Kconfig,
Makefile, and MAINTAINERS entries.

> diff --git a/drivers/gpu/drm/solomon/ssd2677.c b/drivers/gpu/drm/solomon/=
ssd2677.c
> new file mode 100644
> index 0000000000000..01291fd3f83eb
> --- /dev/null
> +++ b/drivers/gpu/drm/solomon/ssd2677.c

[ ... ]

> +static int ssd2677_write(struct ssd2677 *ssd, u8 cmd, const u8 *data,
> +			 size_t len)
> +{
> +	int ret;
> +
> +	ssd->buf[0] =3D cmd;
> +	gpiod_set_value_cansleep(ssd->dc, 0);
> +	ret =3D spi_write(ssd->spi, ssd->buf, 1);
> +	if (ret || !len)
> +		return ret;
> +
> +	if (data !=3D ssd->tx) {
> +		memcpy(ssd->buf, data, len);
> +		data =3D ssd->buf;
> +	}
> +	gpiod_set_value_cansleep(ssd->dc, 1);
> +	return spi_write(ssd->spi, data, len);
> +}

[Severity: Medium]
Can ssd2677_write() exceed the SPI controller's maximum message size?

On a full-panel refresh, ssd2677_update() passes SSD2677_PIXELS / 4
(156,400 bytes) in a single spi_write() call.  While the SPI core splits
individual transfers within a message, message->frame_length stays at
156,400 bytes, so controllers with a smaller max_message_size (such as
spi-fsl-espi at 64 KiB) reject the transfer with -EMSGSIZE and full
refreshes fail.  Chunking large payloads into separate SPI messages
bounded by spi_max_transfer_size(ssd->spi), as in mipi_dbi_spi_transfer(),
would avoid this.

[ ... ]

> +	if (!ret && !full) {
> +		u8 win[] =3D {
> +			s1 >> 8, s1 & 0xff, (s2 - 1) >> 8, (s2 - 1) & 0xff,
> +			g1 >> 8, g1 & 0xff, (g2 - 1) >> 8, (g2 - 1) & 0xff,
> +			0x01,
> +		};
> +
> +		ret =3D ssd2677_write(ssd, SSD2677_PTL, win, sizeof(win));
> +	}
> +	ret =3D ret ?: ssd2677_write(ssd, SSD2677_DTM, ssd->tx, n) ?:
> +	      ssd2677_cmd(ssd, SSD2677_DRF, 0x00) ?:
> +	      ssd2677_wait(ssd, "refresh", 10000);
> +	if (ret)
> +		return;

[Severity: Medium]
Does a failed partial update leave SSD2677_PTL latched during recovery?

If a partial update sends SSD2677_PTL with enable byte 0x01 and then fails
in SSD2677_DTM, SSD2677_DRF, or ssd2677_wait(), ssd->valid stays false.
The next commit then runs ssd2677_update() with full =3D=3D true, which ski=
ps
the if (!ret && !full) block and sends a full-frame payload while the old
partial window is still active, corrupting display output until the CRTC
is disabled and re-enabled.

[ ... ]

> +static void ssd2677_fb_dirty(struct ssd2677 *ssd, struct drm_framebuffer=
 *fb,
> +			     const struct iosys_map *vmap, struct drm_rect *rect,
> +			     struct drm_format_conv_state *fmtcnv)
> +{
> +	unsigned int w =3D drm_rect_width(rect), x, y, s, g, s1, s2, g1, g2;
> +	unsigned int pitch =3D w;
> +	struct iosys_map dst;
> +	int ret;
> +
> +	ret =3D drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
> +	if (ret)
> +		return;
> +	iosys_map_set_vaddr(&dst, ssd->gray);
> +	drm_fb_xrgb8888_to_gray8(&dst, &pitch, vmap, fb, rect, fmtcnv);
> +	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
> +
> +	for (y =3D rect->y1; y < rect->y2; y++) {
> +		const u8 *src =3D &ssd->gray[(y - rect->y1) * pitch];
> +
> +		for (x =3D rect->x1; x < rect->x2; x++) {
> +			ssd2677_map(ssd, x, y, &s, &g);
> +			ssd->next[g * SSD2677_SOURCES + s] =3D src[x - rect->x1] >> 7;
> +		}
> +	}
> +
> +	if (!ssd->valid) {
> +		ssd2677_update(ssd, 0, SSD2677_SOURCES, 0, SSD2677_GATES);
> +		return;
> +	}

[Severity: Medium]
Can ssd2677_fb_dirty() transmit uninitialized bytes from ssd->next on a
full update?

After an earlier drm_gem_fb_begin_cpu_access() or ssd2677_update() failure
leaves ssd->valid false, a subsequent non-modeset commit with partial
FB_DAMAGE_CLIPS converts only rect into ssd->next before calling
ssd2677_update() for the whole 920x680 panel.  Pixels outside rect still
hold uninitialized drmm_kmalloc() heap bytes (or stale data from an older
frame), which get packed into ssd->tx, sent over SPI, copied into
ssd->cur, and latched as valid.

Expanding rect to the full framebuffer when !ssd->valid before converting,
and zero-initializing ssd->cur and ssd->next, would prevent this.

[ ... ]

> +static void ssd2677_crtc_atomic_enable(struct drm_crtc *crtc,
> +				       struct drm_atomic_commit *state)
> +{
> +	struct ssd2677 *ssd =3D to_ssd2677(crtc->dev);
> +	int idx;
> +
> +	if (!drm_dev_enter(&ssd->drm, &idx))
> +		return;
> +
> +	if (!ssd2677_init(ssd) && !ssd2677_cmd(ssd, SSD2677_PON))
> +		ssd2677_wait(ssd, "power on", 10000);
> +	/* start with a full update */
> +	ssd->valid =3D false;
> +
> +	drm_dev_exit(idx);
> +}

[Severity: Medium]
Does ssd2677_crtc_atomic_enable() leave the panel unusable if init or
power-on fails?

Errors from ssd2677_init(), SSD2677_PON, and the power-on wait are
discarded without logging SPI failures or recording that the controller is
still uninitialized or in deep sleep.  Subsequent plane updates then keep
sending refresh commands to an unpowered controller without retrying init
until a full CRTC disable/enable cycle.

[ ... ]

> +	device_property_read_u32(dev, "rotation", &ssd->rotation);
> +	ssd->mode =3D landscape;
> +	if (ssd->rotation =3D=3D 90 || ssd->rotation =3D=3D 270) {
> +		swap(ssd->mode.hdisplay, ssd->mode.vdisplay);
> +		swap(ssd->mode.hsync_start, ssd->mode.vsync_start);
> +		swap(ssd->mode.hsync_end, ssd->mode.vsync_end);
> +		swap(ssd->mode.htotal, ssd->mode.vtotal);
> +		swap(ssd->mode.width_mm, ssd->mode.height_mm);
> +	}

[Severity: Medium]
Can an invalid rotation property cause an out-of-bounds write to
ssd->next?

ssd2677_probe() accepts any u32 for rotation without validating it, and
only 90 or 270 swaps ssd->mode dimensions.  Any other unsupported value
leaves ssd->mode in landscape (920x680) while ssd2677_map() falls through
to the default 270-degree portrait mapping (*g =3D x), so x >=3D 680 writes=
 up
to 220,800 bytes past the end of ssd->next in ssd2677_fb_dirty().

Validating ssd->rotation against 0, 90, 180, and 270 and returning -EINVAL
otherwise would prevent this.

> +
> +	ssd->cur =3D drmm_kmalloc(drm, SSD2677_PIXELS, GFP_KERNEL);
> +	ssd->next =3D drmm_kmalloc(drm, SSD2677_PIXELS, GFP_KERNEL);
> +	ssd->gray =3D drmm_kmalloc(drm, SSD2677_PIXELS, GFP_KERNEL);
> +	ssd->tx =3D drmm_kmalloc(drm, SSD2677_PIXELS / 4, GFP_KERNEL);
> +	if (!ssd->cur || !ssd->next || !ssd->gray || !ssd->tx)
> +		return -ENOMEM;

[Severity: Medium]
Do these drmm_kmalloc() calls request unnecessarily large contiguous
allocations?

drmm_kmalloc() is backed by kmalloc(), so three 625,600-byte allocations
and one 156,400-byte allocation round up to three order-8 (1 MiB) and one
order-6 (256 KiB) physically contiguous allocations, all above
PAGE_ALLOC_COSTLY_ORDER.  This wastes roughly 1.32 MiB to power-of-two
rounding and can stall or fail with -ENOMEM under memory fragmentation on
embedded devices.

cur, next, and gray are CPU-only and can use kvzalloc() with a
drmm_add_action_or_reset() cleanup, and tx can either use kvmalloc() (SPI
core maps vmalloc buffers) or chunked transfers.

[ ... ]

> +static void ssd2677_remove(struct spi_device *spi)
> +{
> +	struct ssd2677 *ssd =3D spi_get_drvdata(spi);
> +
> +	drm_dev_unplug(&ssd->drm);
> +	drm_atomic_helper_shutdown(&ssd->drm);
> +}

[Severity: Medium]
Does calling drm_dev_unplug() before drm_atomic_helper_shutdown() skip
powering off the panel on driver removal?

drm_dev_unplug() marks the device unplugged before
drm_atomic_helper_shutdown() calls ssd2677_crtc_atomic_disable(), so the
drm_dev_enter() guard in ssd2677_crtc_atomic_disable() always returns
false.  On module unload or device unbind while the CRTC is active,
SSD2677_POF and SSD2677_DSLP are skipped and the controller's high-voltage
circuitry stays powered on.

[ ... ]

> +static struct spi_driver ssd2677_spi_driver =3D {
> +	.driver =3D {
> +		.name =3D "ssd2677",
> +		.of_match_table =3D ssd2677_of_match,
> +	},
> +	.id_table =3D ssd2677_spi_id,
> +	.probe =3D ssd2677_probe,
> +	.remove =3D ssd2677_remove,
> +	.shutdown =3D ssd2677_shutdown,
> +};

[Severity: Medium]
Does ssd2677_spi_driver need system sleep PM callbacks?

Without .driver.pm (such as drm_mode_config_helper_suspend() and
drm_mode_config_helper_resume()), system suspend leaves the e-paper
controller actively powered whenever the CRTC is enabled instead of
issuing SSD2677_POF and SSD2677_DSLP.  If the platform cuts panel rails
during suspend, resume also skips re-initializing the controller while
ssd->valid remains true, sending differential updates to an uninitialized
panel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212224815.5485=
89-1-pmazzini@gmail.com?part=3D3
