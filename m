Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E0A606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cI5IKiHS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5FB510F8CD;
	Tue, 29 Dec 2026 20:31:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0B4D10F685
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:31:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 872D8439C2;
 Tue, 29 Dec 2026 20:31:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 574F41F000D9;
 Tue, 29 Dec 2026 20:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798576279;
 bh=9QNOzu6VdwUkZCbHiPgmEOtyUYi4FU5XC+fXtgNmRXE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cI5IKiHSX741rT9Lx7Wf1f/LBgso0ROgzKB2yOvmukXu6rIo2M66MKBGKJeMx0VOn
 vvsbStwslAn85MjpU1yrYrPJ0BD45demOKek2NbqTRUp13tnwzrgxN7+7uiB4VNAoR
 cNERANvT81cdrmoRHAXaUWA81OeWQ8AKdIvsrVL83SQniwCmJD/5tvCDFkACTE/ybN
 9s8ICjXCPYhilOOcY77e8tHZskSFK+nZEgnngVrqWsvSXGQJ/1piajcbP9Xg/tJbo4
 LT8KHuFbWS82SyKykfxABWo7SKlOUOra4G8k7PVtmFKnL9OCqNjjuXyOZwbluLk1HB
 LeeONfFe9dTQg==
Message-ID: <sashiko-outbox-292057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] drm/nouveau: don't drop HPD events while the HPD
 worker is pending
To: "David R. Hedges" <linuxdev844@thelittleman.net>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-nouveau-dp-fixes-v2-5-bd8c7074ad9e@thelittleman.net>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
 <20261229-nouveau-dp-fixes-v2-5-bd8c7074ad9e@thelittleman.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 20:31:18 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/nouveau: nouveau_connector_hpd() regresses
  PLUG/UNPLUG+IRQ before patch 6
- [Medium] drm/nouveau: IRQ_HPD cancels full reprobe in
  nouveau_display_hpd_resume()
--

commit 7184490c384ceebaa22591bcbc270815120ef838
Author: David R. Hedges <linuxdev844@thelittleman.net>

drm/nouveau: don't drop HPD events while the HPD worker is pending

This patch moves the nv_connector->hpd_pending update outside the
drm->hpd_pending check in nouveau_connector_hpd() so events arriving
while the HPD worker is already pending are still recorded.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/dr=
m/nouveau/nouveau_connector.c
> index cc3caf8de64b0..78cbe7982bf9d 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_connector.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
> @@ -1269,8 +1269,8 @@ nouveau_connector_hpd(struct nouveau_connector *nv_=
connector, u64 bits)
>  	unsigned long flags;
> =20
>  	spin_lock_irqsave(&drm->hpd_lock, flags);
> +	nv_connector->hpd_pending |=3D bits;
>  	if (!(drm->hpd_pending & mask)) {
> -		nv_connector->hpd_pending |=3D bits;
>  		drm->hpd_pending |=3D mask;
>  		schedule_work(&drm->hpd_work);
>  	}

[Severity: Medium]
Can an IRQ_HPD arriving behind a pending plug or unplug event now drop
hotplug detection at this commit?

Before this patch, an IRQ_HPD arriving while NVIF_CONN_EVENT_V0_PLUG was
already pending in drm->hpd_pending was ignored.  Now
nouveau_connector_hpd() ORs NVIF_CONN_EVENT_V0_IRQ into
nv_connector->hpd_pending.

At this commit, nouveau_display_hpd_work() still takes the
nouveau_dp_link_check() shortcut whenever NVIF_CONN_EVENT_V0_IRQ is set.
For a newly plugged DP monitor with outp->dp.lt.nr =3D=3D 0,
nouveau_dp_link_check() returns true and skips drm_helper_probe_detect().

This also leaves the IRQ_HPD-then-unplug case in the commit message
unfixed here.  The later commit "drm/nouveau: don't let an IRQ_HPD hide
a plug or unplug event" resolves this, so placing it before this patch
avoids a bisection or standalone backport regression.

[Severity: Medium]
Can an IRQ_HPD after resume now cancel the full connector reprobe
requested by nouveau_display_hpd_resume()?

nouveau_display_hpd_resume() sets drm->hpd_pending =3D ~0 but leaves each
connector's nv_connector->hpd_pending at 0.  Previously, the
!(drm->hpd_pending & mask) check prevented an incoming IRQ_HPD from
changing nv_connector->hpd_pending before nouveau_display_hpd_work() ran.

Now nouveau_connector_hpd() records NVIF_CONN_EVENT_V0_IRQ while
hpd_work is still waiting on pm_runtime_get_sync() during runtime resume:

runtime resume / hpd_work          DP IRQ handler
nouveau_display_init()
  nvif_event_allow(&conn->irq)
nouveau_display_hpd_resume()
  drm->hpd_pending =3D ~0
  schedule_work(&drm->hpd_work)
                                   nouveau_dp_irq()
                                     nouveau_connector_hpd(..., IRQ)
                                       nv_connector->hpd_pending |=3D IRQ
nouveau_display_hpd_work()
  pm_runtime_get_sync()
  bits =3D nv_connector->hpd_pending
  nouveau_dp_link_check() -> true  <-- skips drm_helper_probe_detect()

Because neither plug nor unplug is set, even commit "drm/nouveau: don't
let an IRQ_HPD hide a plug or unplug event" still takes the
nouveau_dp_link_check() shortcut, silently missing monitors connected or
disconnected during suspend.

Marking each connector's hpd_pending with a reprobe or plug/unplug bit
under drm->hpd_lock in nouveau_display_hpd_resume() would keep an
IRQ_HPD from downgrading the full resume reprobe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-nouveau-dp=
-fixes-v2-0-bd8c7074ad9e@thelittleman.net?part=3D5
