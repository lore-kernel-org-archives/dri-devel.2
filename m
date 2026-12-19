Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9CF606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 09:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5Un3WE0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FCCB10E1F3;
	Sat, 19 Dec 2026 09:32:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7113410E1F3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 09:32:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7DFCE6011E;
 Sat, 19 Dec 2026 09:32:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169801F000D9;
 Sat, 19 Dec 2026 09:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797672766;
 bh=59/Fq2tlduVj0x865WkNxplPTizOgowNOScMPJw7cyg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d5Un3WE0QR5i/rU/+qeFbHSXMYekXFgKMOfPxJuDkJD2utCJIvEs1RBbbObHpcneV
 6wT51pwOYFoiYOt+UzU/KcEfxGWqIP0GIjrrQC5vaicvCLYZri/JkwqOF0SqLky6ps
 PEDpRN6uQldHfQ15PwO5wk4HVupT2gV5ZglDdGVHN7bs87wNjJsatmSN+deOPW/Dg0
 cY7ewsQusdTLIuQJAaCmX8+il5TTj4AIKLAQmdp6pSnZZFj1hZKIKiGYdGLYZEnWgH
 FdZK+vgg9nKvjmq+WrXPkGudth9LQB1Ycyb+DWD89BweJANV/jKRrIkBdWaBj0yVGO
 jU0SypByppmDA==
Message-ID: <sashiko-outbox-279276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/tegra: Initialize the polling helper after the outputs
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-tegra-drm-hpd-poll-order-v1-1-2bfb19a8fcf9@gmail.com>
References: <20261219-tegra-drm-hpd-poll-order-v1-1-2bfb19a8fcf9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 09:32:45 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/tegra: unlocked connector->state race between poll init
  and state creation
- [Low] drm/tegra: inaccurate commit attribution and missing Fixes
  trailer
--

commit 1bfbc5a2a9f6185a62f97ba745eac08aae27d1d9
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

> drm/tegra: Initialize the polling helper after the outputs
>
> drm_kms_helper_poll_init() enables hotplug detection on the connectors
> it finds, but the outputs only register theirs in host1x_device_init(),
> which runs after it. Since commit 8e9c475060bf ("drm/bridge:
> display-connector: don't autoenable HPD IRQ") the HPD interrupt is
> requested disabled, so it is never enabled and a cable is never
> detected.
>
> The order dates from commit a7303f773571 ("drm/tegra: Do not use
> ->load() and ->unload() callbacks"). Initialize the polling helper once
> the outputs are there, and stop it before they go away on the error
> path.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>

[Severity: Low]
Does the order actually date from commit e2215321ff18 ("drm/tegra:
Implement race-free hotplug detection") rather than a7303f773571
("drm/tegra: Do not use ->load() and ->unload() callbacks")?

That commit only moved tegra_drm_load() into host1x_drm_probe() without
changing the call order.  Since this fixes a hotplug detection bug,
should it also include:

  Fixes: e2215321ff18 ("drm/tegra: Implement race-free hotplug detection")

> diff --git a/drivers/gpu/drm/tegra/drm.c b/drivers/gpu/drm/tegra/drm.c
> index 9fdb9e70eb0ae..edb4197804e9d 100644
> --- a/drivers/gpu/drm/tegra/drm.c
> +++ b/drivers/gpu/drm/tegra/drm.c
> @@ -1184,12 +1184,12 @@ static int host1x_drm_probe(struct host1x_device =
*dev)
>  	drm->mode_config.funcs =3D &tegra_drm_mode_config_funcs;
>  	drm->mode_config.helper_private =3D &tegra_drm_mode_config_helpers;
> =20
> -	drm_kms_helper_poll_init(drm);
> -
>  	err =3D host1x_device_init(dev);
>  	if (err < 0)
>  		goto poll;
> =20
> +	drm_kms_helper_poll_init(drm);

[Severity: Medium]
Can calling drm_kms_helper_poll_init() before
drm_mode_config_create_initial_state() race on connector->state?

With connectors already registered by host1x_device_init(),
drm_kms_helper_poll_init() enables bridge HPD callbacks and schedules
output_poll_work before initial connector state is created:

CPU0                                CPU1
host1x_drm_probe()
  drm_kms_helper_poll_init()
                                    output_poll_execute()
  drm_mode_config_create_initial_state()
    drm_mode_config_connector_create_state()
      connector->state =3D conn_state
                                      ...
                                      drm_connector_hdmi_sync_scdc()
                                        conn_state =3D connector->state
                                        conn_state->hdmi.scrambler_needed
                                          <-- data race

drm_mode_config_connector_create_state() stores connector->state without
holding connection_mutex or a release barrier.  For an HDMI bridge
connector, output_poll_execute() reaches drm_connector_hdmi_sync_scdc()
via drm_bridge_connector_detect_ctx() and reads it with a plain load.

On weakly ordered ARM/ARM64 Tegra systems, CPU1 can observe the non-NULL
pointer before the initializing writes to conn_state are visible and
dereference uninitialized fields.

Moving drm_kms_helper_poll_init() after
drm_mode_config_create_initial_state() avoids this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-tegra-drm-=
hpd-poll-order-v1-1-2bfb19a8fcf9@gmail.com?part=3D1
