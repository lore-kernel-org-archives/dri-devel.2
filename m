Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B078606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyWD6oxS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1E3210E29C;
	Sun, 27 Dec 2026 07:27:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F6B210E29C
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:27:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 070CB4124B;
 Sun, 27 Dec 2026 07:27:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90E031F000D9;
 Sun, 27 Dec 2026 07:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798356439;
 bh=VR0yv2Lqg9hv09c2JEHwEbZc1lzUT/A6H5B+k/IAprM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DyWD6oxSmzWN/X9Bj0kGDCPpMfiyyP6VycsvNCoRR9ULzslPRUyHpP1Dy6S11pKxa
 DDktOrFyUWGQpuXE1KVp4y22/hnV60TByQB8rO0hv4GPA4s/I+XtpvQEKPfGLriJgO
 YvHeSuZJlv1p0Jp6IlDIPJa1vm/j9GgRWNmhGMDIJUp6QZ5KXNe5g5xBXyyHzcaBo5
 +8+IKJNxQdpQODyu65hMhMnMUuBP20T8aGzFwANCmXrM8xBE1+rG9zO2pgjqycv5Eq
 i9OM3ZuzBpNbYc2WZUeNtV39Rm3hE6Vqtqy2TdxwxH8nLcu89ZyWcfTGhQnH5xQ/We
 BlajSTty7M6Mw==
Message-ID: <sashiko-outbox-289457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/7] drm/panel: add LG SW43103 panel driver
To: "Abdur Rofik" <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 dmitry.torokhov@gmail.com
In-Reply-To: <20261227071544.11513-4-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
 <20261227071544.11513-4-rofikcoga@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 07:27:19 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/panel: sw43103_remove() frees backlight before
  detach/panel removal
- [Medium] drm/panel: sw43103_remove() clears prepared/enabled before
  DSI detach
- [Medium] drm/panel: sw43103_unprepare() desyncs prepared state on
  regulator error
--

commit 1300e3c9b39bf4e53a9b23c4d5b4562228d2efa8
Author: Abdur Rofik <rofikcoga@gmail.com>

drm/panel: add LG SW43103 panel driver

This commit adds a DRM MIPI-DSI panel driver for the LG SW43103 1080x2460
DSC command-mode AMOLED panel, including power and reset sequencing, DSC
configuration, and DCS backlight control.

> diff --git a/drivers/gpu/drm/panel/panel-lg-sw43103.c b/drivers/gpu/drm/p=
anel/panel-lg-sw43103.c
> new file mode 100644
> index 0000000000000..38be523d55ff9
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-lg-sw43103.c

[ ... ]

> +static int sw43103_unprepare(struct drm_panel *panel)
> +{
> +	struct sw43103_panel *sw43103 =3D to_panel_info(panel);
> +	int ret;
> +
> +	mutex_lock(&sw43103->lock);
> +	sw43103->enabled =3D false;
> +	sw43103->prepared =3D false;
> +
> +	gpiod_set_value_cansleep(sw43103->reset_gpio, 1);
> +	if (sw43103->enable_gpio)
> +		gpiod_set_value_cansleep(sw43103->enable_gpio, 0);
> +
> +	ret =3D regulator_bulk_disable(ARRAY_SIZE(sw43103->supplies),
> +				     sw43103->supplies);
> +	mutex_unlock(&sw43103->lock);
> +
> +	return ret;
> +}

[Severity: Medium]
Can returning an error from regulator_bulk_disable() leave panel->prepared
out of sync with sw43103->prepared?

When panel->funcs->unprepare() returns a negative error,
drm_panel_unprepare() leaves panel->prepared set to true.  Because
sw43103_unprepare() has already cleared sw43103->prepared and asserted
reset_gpio, the next drm_panel_prepare() skips sw43103_prepare() and
sw43103_enable() then fails with -ENODEV, leaving the display blank.

[ ... ]

> +static void sw43103_remove(struct mipi_dsi_device *dsi)
> +{
> +	struct sw43103_panel *ctx =3D mipi_dsi_get_drvdata(dsi);
> +	int ret;
> +
> +	mutex_lock(&ctx->lock);
> +	ctx->enabled =3D false;
> +	ctx->prepared =3D false;
> +	mutex_unlock(&ctx->lock);

[Severity: Medium]
Does clearing ctx->prepared here cause sw43103_disable() to skip the
display-off and sleep-in sequence during driver removal?

On MSM DSI, mipi_dsi_detach() synchronously shuts down the display via
dsi_dev_detach() -> component_del() -> msm_drm_kms_unregister() ->
drm_atomic_helper_shutdown().  When that calls sw43103_disable(),
ctx->prepared is already false, so display-off and sleep-in are skipped
before sw43103_unprepare() asserts reset and cuts vddi/vpnl power.

Dropping ctx->lock while the DRM device is still registered also lets a
concurrent sw43103_prepare() power the panel back on and set ctx->prepared
to true during removal.

> +	backlight_device_unregister(ctx->base.backlight);
> +	ctx->base.backlight =3D NULL;
> +
> +	ret =3D mipi_dsi_detach(dsi);
> +	if (ret < 0)
> +		dev_err(&dsi->dev, "failed to detach from DSI host: %d\n", ret);
> +
> +	drm_panel_remove(&ctx->base);
> +}

[Severity: Medium]
Can unregistering ctx->base.backlight before mipi_dsi_detach() and
drm_panel_remove() cause a use-after-free in drm_panel_enable() or
drm_panel_disable()?

Until detach and panel removal complete, concurrent modeset commits can
still call drm_panel_enable() or drm_panel_disable(), which read
panel->backlight without taking a device reference:

CPU0                                 CPU1
sw43103_remove()
  backlight_device_unregister(bd)
                                     drm_panel_enable()
                                       bd =3D panel->backlight
    device_unregister(&bd->dev)
      kfree(bd)
                                       backlight_enable(bd)
                                         backlight_update_status(bd)
                                           mutex_lock(&bd->update_lock)
                                             <-- use-after-free
  ctx->base.backlight =3D NULL

Synchronous shutdown inside mipi_dsi_detach() also sees panel->backlight
as NULL and skips backlight_disable().  Unregistering the backlight after
mipi_dsi_detach() and drm_panel_remove(), matching the error path in
sw43103_probe(), would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227071544.1151=
3-1-rofikcoga@gmail.com?part=3D3
