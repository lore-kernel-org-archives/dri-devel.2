Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBE8606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShAooRaT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EA0B10F7E2;
	Tue, 29 Dec 2026 16:44:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD3D710F7E2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:43:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 987D3418BF;
 Tue, 29 Dec 2026 16:43:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A67D1F000D9;
 Tue, 29 Dec 2026 16:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798562635;
 bh=6A//s6HM01mWqrUVnSQiBj5F32HadtpmPV+ZWyblGLE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ShAooRaTJJu3+oG7Dxm6eWozwBqmcvRpNnAq8thb67gN5TlnetpBImxtXCzqAAMB9
 neIqFa7Orvr4dJNZlvNO1ERPvvBmQqglXubNOwL9yywtwxLCnZF6SZAvWz1H95FQeu
 YSUaPnh5V1b0yMQj/3QlrZDr6yLBqXHh/aH4SMs3PGRgeDZBNXWpYeV35+tEA4Jkkz
 xB9gGsn1ZHyOTTziipaWTmB3mpzpvRyKobUfCigp04SGj9tJOk0jmvsWmin8sGMmsN
 6aTbIo8L7Nzivwb5ZhW8g0PF9iNaoWvPnXGU4i5aSIbDQHBW17zyo3HocP+/b7uSR0
 vvN3/hNfuz/Gw==
Message-ID: <sashiko-outbox-291844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/6] drm/panel: simple: Support hw state readout
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229163429.400131-6-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
 <20261229163429.400131-6-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:43:55 +0000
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
- [High] drm/panel: simple: nonexistent atomic_sro_enable_resources
  breaks build
- [Medium] drm/panel: simple: probe deasserts enable_gpio before hw
  state readout
- [Low] drm/panel: simple: sro takeover stalls boot via
  panel_simple_resume() delays
--

commit c213f6b234e5a6b3a1039fb0f000ca68b05b8b67
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

drm/panel: simple: Support hw state readout

This commit adds an atomic_sro_enable_resources callback to panel-simple
so that hardware state readout can take the panel's runtime PM reference
and keep its supply enabled.

> diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel=
/panel-simple.c
> index 4455de340c346..368d8c30360b5 100644
> --- a/drivers/gpu/drm/panel/panel-simple.c
> +++ b/drivers/gpu/drm/panel/panel-simple.c
> @@ -406,11 +406,17 @@ static enum drm_panel_orientation panel_simple_get_=
orientation(struct drm_panel
>  	return p->orientation;
>  }
> =20
> +static int panel_simple_atomic_sro_enable_resources(struct drm_panel *pa=
nel)
> +{
> +	return pm_runtime_resume_and_get(panel->dev);
> +}

[Severity: Medium]
Does panel_simple_probe() still turn off a bootloader-enabled panel before
this callback runs?

panel_simple_probe() requests enable_gpio with GPIOD_OUT_LOW before
drm_panel_add(), which unconditionally drives the enable pin inactive.
Because panel->unprepared_time is still zero, the later
pm_runtime_resume_and_get() -> panel_simple_resume() path also reasserts
enable_gpio without waiting for p->desc->delay.unprepare.

Should panel_simple_probe() acquire enable_gpio with GPIOD_ASIS to preserve
the bootloader state?

[Severity: Low]
Will pm_runtime_resume_and_get() stall boot with unnecessary power-on
delays on a panel that is already enabled?

panel_simple_probe() leaves the device in RPM_SUSPENDED, so the first
pm_runtime_resume_and_get() runs panel_simple_resume() and sleeps for
p->desc->delay.prepare (up to 1000 ms on panels such as
koe_tx26d202vm0bwa), plus delay.unprepare during early boot.

> +
>  static const struct drm_panel_funcs panel_simple_funcs =3D {
>  	.disable =3D panel_simple_disable,
>  	.unprepare =3D panel_simple_unprepare,
>  	.prepare =3D panel_simple_prepare,
>  	.enable =3D panel_simple_enable,
> +	.atomic_sro_enable_resources =3D panel_simple_atomic_sro_enable_resourc=
es,

[Severity: High]
Does this fail to build because struct drm_panel_funcs has no
atomic_sro_enable_resources field?

include/drm/drm_panel.h does not declare atomic_sro_enable_resources in
struct drm_panel_funcs, and drivers/gpu/drm/drm_panel.c has no state
readout hook wired to call it.  This causes a compilation failure whenever
CONFIG_DRM_PANEL_SIMPLE is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163429.4001=
31-1-dario.binacchi@amarulasolutions.com?part=3D5
