Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30B5606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqIEIqgs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44015112E67;
	Thu, 10 Dec 2026 20:10:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72D7C112E67
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 20:10:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B249561D7E;
 Thu, 10 Dec 2026 20:10:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 396EC1F00936;
 Thu, 10 Dec 2026 20:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796933441;
 bh=1PxfgHXn07P/9WkX3cOcCAwAjF/Z8fI2lrRNx/goXdQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DqIEIqgso7pb4OHR8KNVBRKSPSj2VTGax9L6lUZz4ZvJawIK+1KtI7vltsGN/SyRQ
 4hDhsS2IFZqwwnbA+A4/zWv9ZKSy13W4Ty2kL7TnVAz5eZ+saFIendR+yywSsH51B/
 GZqWqfJjybJjs1s3GklyO7jNPs//Cuk3DlLs0si/1hH1gFW39TiVPdIPMnoa+6zTQJ
 RHlGquCPUs4rCl7mBjMPMWJIcjO8UsOFQWhhwlIJf0qqgkRmmkZL4cI27qvHpvhtdh
 aWFTxlu0jdUxCIL1xRSxvRYYgpn9T/6FDgQueOTGqathdRxoNad5r6kVy7p/kolcwZ
 KZKnxIFMVW78w==
Message-ID: <sashiko-outbox-261980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/3] drm/tiny: Add a driver for the Securifi Almond+
 LCD
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-b4-almondplus-drm-gpio-rfc-v1-3-fe9a4d2abd2f@gmail.com>
References: <20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com>
 <20261210-b4-almondplus-drm-gpio-rfc-v1-3-fe9a4d2abd2f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:10:40 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/tiny: missing drm_dev_enter() guard in
  almondplus_crtc_disable()
- [Medium] drm/mipi-dbi: unused mipi_dbi_dcs_read_commands breaks
  non-SPI builds
- [Low] drm/tiny: almondplus_command() sends address commands while
  panel is disabled
--

commit 0691aaee7a6f5f692bd5d10c12ddecbc6c02964c
Author: Fil Dunsky <filipp.dunsky@gmail.com>

drm/tiny: Add a driver for the Securifi Almond+ LCD

This commit adds a tiny DRM driver for the 480x320 LCD panel on the
Securifi Almond+ router using MIPI DBI helpers over a 16-bit parallel
GPIO bus.

> diff --git a/drivers/gpu/drm/tiny/Kconfig b/drivers/gpu/drm/tiny/Kconfig
> index f0e72d4b6a470..e64ac596d5ca3 100644
> --- a/drivers/gpu/drm/tiny/Kconfig
> +++ b/drivers/gpu/drm/tiny/Kconfig
> @@ -1,5 +1,19 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> =20
> +config DRM_ALMONDPLUS_PANEL
> +	tristate "Securifi Almond+ LCD panel"
> +	depends on DRM && MMU && OF && GPIOLIB
> +	select BACKLIGHT_CLASS_DEVICE
> +	select DRM_CLIENT_SELECTION
> +	select DRM_GEM_SHMEM_HELPER
> +	select DRM_MIPI_DBI

[Severity: Medium]
Does selecting DRM_MIPI_DBI without depending on SPI break non-SPI builds
of drm_mipi_dbi.c?

mipi_dbi_dcs_read_commands[] is defined unconditionally in
drivers/gpu/drm/drm_mipi_dbi.c, while its only use in mipi_dbi_spi_init()
is guarded by #if IS_ENABLED(CONFIG_SPI).

With -Wunused-const-variable enabled in drivers/gpu/drm/Makefile, building
with CONFIG_SPI=3Dn warns and fails under CONFIG_WERROR=3Dy or
CONFIG_DRM_WERROR=3Dy.  Moving mipi_dbi_dcs_read_commands[] inside
#if IS_ENABLED(CONFIG_SPI) would fix this.

> diff --git a/drivers/gpu/drm/tiny/almondplus-panel.c b/drivers/gpu/drm/ti=
ny/almondplus-panel.c
> new file mode 100644
> index 0000000000000..665ad0cd687d4
> --- /dev/null
> +++ b/drivers/gpu/drm/tiny/almondplus-panel.c

[ ... ]

> +static int almondplus_command(struct mipi_dbi *dbi, u8 *cmd, u8 *data,
> +			      size_t len)
> +{
> +	struct mipi_dbi_dev *dbidev =3D container_of(dbi, struct mipi_dbi_dev, =
dbi);
> +	struct almondplus_panel *panel =3D to_almondplus_panel(&dbidev->drm);
> +	bool pixels =3D *cmd =3D=3D MIPI_DCS_WRITE_MEMORY_START;
> +	size_t i;
> +	int ret, idle;
> +
> +	if (pixels && (!panel->enabled || !len || len % 2 ||
> +		       len > 2 * ALMONDPLUS_WIDTH * ALMONDPLUS_HEIGHT))
> +		return -EINVAL;

[Severity: Low]
Should this guard also stop MIPI_DCS_SET_COLUMN_ADDRESS and
MIPI_DCS_SET_PAGE_ADDRESS from toggling the bus while the panel is in
reset?

When almondplus_crtc_enable() fails, it asserts panel->reset and leaves
panel->enabled false, but DRM still runs mipi_dbi_fb_dirty() on plane
updates.  Each update then copies into dbidev->tx_buf and drives the GPIOs
for the window-address commands before MIPI_DCS_WRITE_MEMORY_START fails.

Checking panel->enabled in a plane atomic_update wrapper (or for the
window-address commands) would avoid those copies and bus writes.

[ ... ]

> +static void almondplus_crtc_disable(struct drm_crtc *crtc,
> +				    struct drm_atomic_commit *state)
> +{
> +	struct almondplus_panel *panel =3D to_almondplus_panel(crtc->dev);
> +
> +	panel->enabled =3D false;
> +	backlight_disable(panel->dbidev.backlight);
> +	gpiod_set_value_cansleep(panel->reset, 1);
> +}

[Severity: Medium]
Does almondplus_crtc_disable() need a drm_dev_enter()/drm_dev_exit() guard
around panel->dbidev.backlight and panel->reset?

Both resources are devres-managed and released by devres_release_all()
once almondplus_remove() returns, while struct drm_device stays alive
until open fds close.  Because drm_ioctl() checks drm_dev_is_unplugged()
without drm_dev_enter(), an in-flight modeset can race with unbind:

CPU0                          CPU1
                              drm_ioctl()
                                !drm_dev_is_unplugged()
almondplus_remove()
  drm_dev_unplug()
  drm_atomic_helper_shutdown()
devres_release_all()
  devm_backlight_release()
  devm_gpiod_release()
                              drm_mode_atomic_ioctl()
                                /* sets CRTC active, fb attached */
                              drm_release() -> ... -> atomic_remove_fb()
                                almondplus_crtc_disable()
                                  backlight_disable()
                                    <-- use-after-release

When the fd closes, atomic_remove_fb() retries with CRTC disable and
invokes almondplus_crtc_disable() after devres_release_all().  This uses
panel->reset after gpiod_free() cleared its active-low flag, and becomes a
use-after-free if the backlight or GPIO controller is also unbound first.

Guarding almondplus_crtc_disable() with drm_dev_enter()/drm_dev_exit() and
disabling the backlight and asserting reset in almondplus_remove() after
drm_dev_unplug() would keep hardware teardown safe while devm resources
are still valid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-almondp=
lus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com?part=3D3
