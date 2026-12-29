Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207DD606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4BApzJm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AB3110EA56;
	Tue, 29 Dec 2026 20:47:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E087110EA56
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:47:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 87173418F4;
 Tue, 29 Dec 2026 20:47:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590691F000DA;
 Tue, 29 Dec 2026 20:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798577246;
 bh=HfFkQtMF0DZBZoW85maJ7SRFzZjfWJRcDWU/piYR1hI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L4BApzJmz01EXL2x6fCEzUiH4iLMmgeM/S9QAKPdx9Ncg0wcgPAzKcE+tbOgYWIzI
 pEKD7FWImYlCmn4FS4TrSsT/BIoszrt5ks1Y3lj2tsGAj29XCCAWf2PIPwUTkk6tJp
 qz863gSBlVa+3B4mk2JZQxku1VV08n3EO9QuiDCY7bgmAr70n/nsNXsdfgkmVJHffT
 TWG9Ye0Or8NaBd+07EsqR1DpoS4srZaQ4ZKH7P5NpNj/brS/s+CrEEWTuRPfVqlKrU
 PmzgNPqPzSVEl3p9PqOKiT8tHdiQABUv9sEKNBhzVcfKmLJHfqEsvefMCII81TQw4s
 Kol4nY0ZCvVsg==
Message-ID: <sashiko-outbox-292080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] drm/nouveau/dp: restart lost links with a
 modeset on GSP-RM
To: "David R. Hedges" <linuxdev844@thelittleman.net>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-nouveau-dp-relink-v2-4-7dd29fe01bb8@thelittleman.net>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-4-7dd29fe01bb8@thelittleman.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 20:47:25 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau/dp: MST link loss on GSP-RM skipped without
  modeset restart
--

commit b65efebfd7ed1ce898f6069d05e24eed1f2a5a5d
Author: David R. Hedges <linuxdev844@thelittleman.net>

drm/nouveau/dp: restart lost links with a modeset on GSP-RM

On GSP-RM, this commit skips in-place DisplayPort link retraining in
nouveau_dp_link_check_locked() and instead schedules a full CRTC modeset
via drm_atomic_helper_reset_crtc() in nouveau_display_hpd_work().

Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515

> diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/=
nouveau/nouveau_display.c
> index bcafecbe4e3c0..ae4f1dfe6380b 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_display.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_display.c

[ ... ]

> @@ -468,11 +529,14 @@ nouveau_display_hpd_work(struct work_struct *work)
>  		 */
>  		if ((bits & NVIF_CONN_EVENT_V0_IRQ) &&
>  		    !(bits & (NVIF_CONN_EVENT_V0_PLUG | NVIF_CONN_EVENT_V0_UNPLUG))) {
> -			if (nouveau_dp_link_check(nv_connector))
> +			if (nouveau_dp_link_check(nv_connector, &modeset))
>  				continue;
>  		}
> =20
>  		connector->status =3D drm_helper_probe_detect(connector, NULL, false);
> +		if (modeset && connector->status =3D=3D connector_status_connected)
> +			relink |=3D drm_connector_mask(connector);

[Severity: Medium]
Does this recovery path silently drop DisplayPort MST link loss on GSP-RM?

When an active MST link loses lock and raises IRQ_HPD,
nouveau_dp_link_check_locked() sets *modeset =3D true and skips in-place
retraining.  However, drm_helper_probe_detect() returns
connector_status_disconnected for an active MST root connector.

Because connector->status stays disconnected, relink is never set and no
hotplug event is sent, leaving all downstream MST displays dark.  Even
if nouveau_display_relink() were called on the root connector, its
connector->state->crtc is NULL since CRTCs attach to nv50_mstc leaves.

Restarting a lost MST link on GSP-RM would need a single atomic commit
resetting all active CRTCs sharing the nv50_mstm so that mstm->links
reaches zero and nv50_msto_atomic_enable() retrains the physical link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-nouveau-dp=
-relink-v2-0-7dd29fe01bb8@thelittleman.net?part=3D4
