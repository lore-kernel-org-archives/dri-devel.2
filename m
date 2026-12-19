Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527D9606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 18:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWZZrvha
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8D2D10F378;
	Sat, 19 Dec 2026 18:02:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DB8110F378
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 18:02:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BFA8A4399A;
 Sat, 19 Dec 2026 18:02:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91CBF1F000DB;
 Sat, 19 Dec 2026 18:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797703362;
 bh=2wkjuNVUxXFowdYsG9kdfu0eO8c+jE/ZQxQOGLpdr70=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KWZZrvhafpzQ5PJpY6RNDhXIShXOuN05S4gulgFhhShQTEoideOTmKg5Ae7+Bp8Q6
 L9yM2QZEEgv6g4Tg3IOjSi9USVt7nkGD0r/RT2eahpN9I+4oUhwrsBt1YNv+iNN9QI
 Ix7+wpy6fbnARWbCb5sfKWBU/6C05wjhiTcpdioF4PgvLvCWkCIJ4teOeHmXVpo1bl
 jHyjtfQzLCRPPHYNK50jIvuC8cAUowqysuG+0TJ5UDhKG06TN3erA+XmXFu0ILedIU
 31A0koIC4RkSwwn/f/ynSEM3MgAdF9KjlxmUpWsHhDWmkInIWcpJEBFEWCKHQXfWWz
 fFsXWmOwl47AA==
Message-ID: <sashiko-outbox-279726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/panel: visionox-vtdr6130: Keep the panel in reset
 from probe
To: "Demeter Barna" <me@fromdisposition.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-vtdr6130-reset-at-probe-v1-1-38c064119a93@fromdisposition.org>
References: <20261219-vtdr6130-reset-at-probe-v1-1-38c064119a93@fromdisposition.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 18:02:42 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/panel: visionox-vtdr6130: unguaranteed post-reset wait
  before prepare()
- [Low] drm/panel: visionox-vtdr6130: wrong 7c4bada12d32 comparison in
  commit message
--

commit c13044032e060ada2176ee51b4930a672c2c50d6
Author: Demeter Barna <me@fromdisposition.org>

drm/panel: visionox-vtdr6130: Keep the panel in reset from probe

This commit requests the reset GPIO as GPIOD_OUT_HIGH instead of
GPIOD_OUT_LOW in visionox_vtdr6130_probe() so the panel is held in reset
from probe until the first prepare.

> The same fix was made for the Sony ACX565AKM panel in commit
> 7c4bada12d32 ("drm/panel: sony-acx565akm: Fix race condition in probe").

[Severity: Low]
Is commit 7c4bada12d32 ("drm/panel: sony-acx565akm: Fix race condition in
probe") actually the same fix?

In panel-sony-acx565akm.c, reset-gpios is GPIO_ACTIVE_HIGH, so
GPIOD_OUT_HIGH keeps a bootloader-enabled panel out of reset during probe.
Here reset-gpios is GPIO_ACTIVE_LOW, so GPIOD_OUT_HIGH asserts reset,
which is the opposite hardware effect despite the identical diff.

> diff --git a/drivers/gpu/drm/panel/panel-visionox-vtdr6130.c b/drivers/gp=
u/drm/panel/panel-visionox-vtdr6130.c
> index d0db128cda819..5732ab564a9d0 100644
> --- a/drivers/gpu/drm/panel/panel-visionox-vtdr6130.c
> +++ b/drivers/gpu/drm/panel/panel-visionox-vtdr6130.c
> @@ -429,7 +429,7 @@ static int visionox_vtdr6130_probe(struct mipi_dsi_de=
vice *dsi)
>  	if (ret < 0)
>  		return ret;
> =20
> -	ctx->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	ctx->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>  	if (IS_ERR(ctx->reset_gpio))
>  		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
>  				     "Failed to get reset-gpios\n");

[Severity: Medium]
Does asserting reset in visionox_vtdr6130_probe() guarantee the ~100 ms
post-reset recovery time before visionox_vtdr6130_prepare() runs?

Later in probe, devm_mipi_dsi_attach() invokes dsi_host_attach() ->
dsi_dev_attach() -> component_add() on MSM hosts.  When the panel probes
last (for example, as a module), component_add() synchronously binds the
DRM master -> msm_drm_kms_post_init() -> drm_client_setup().

That can call visionox_vtdr6130_prepare() milliseconds after reset was
asserted.  visionox_vtdr6130_reset() then deasserts reset right away and
waits only 30-33 ms total before sending the init sequence, so the panel
can still drop Set Tear On and Exit Sleep Mode and stay black.

Recording when reset was asserted in probe and sleeping any remaining
recovery time in visionox_vtdr6130_prepare() would avoid relying on boot
timing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-vtdr6130-r=
eset-at-probe-v1-1-38c064119a93@fromdisposition.org?part=3D1
