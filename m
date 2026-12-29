Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2985E606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUOoxEsZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8657110F906;
	Tue, 29 Dec 2026 20:52:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C739410F8FD
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 20:51:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 97C8440968;
 Tue, 29 Dec 2026 20:51:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68F031F000DA;
 Tue, 29 Dec 2026 20:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798577510;
 bh=b+6HsjfdPar+T+/nTtzYPczvtPIpxhjiOgMORwlmFPs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lUOoxEsZY++oo19TbuMfMJHrInnD0T5FiqHPzbSbiFY4NxObN096QsdwQ3UhQhemq
 oRBOiuai1AtocUkfMleyesxRAhsgro/Ei6wdLGxYp185AzCnZmfqQtflY9nY21iPWK
 cQWfNRU9kj3a133ZN+iKcAiJDYzBsZBHLFoYNPZV0P3dUva7MF/NMHzwdfnKT3S+Ku
 rHIuESmR8lYKzcfowtXOah4JJJ77/+Oxw3hUbZ5hxgEkqcfOnxhy9qmAd2WJdcZ2lm
 KPPJ86p4sxW5MGvxzry1Q56sRW/D5Hi8ESzQRen/ix38SLm8RToEMbsya0BQRvFkdG
 3poZ0zeFwTZbA==
Message-ID: <sashiko-outbox-292083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] drm/nouveau/kms: cache the DP encoder after it
 has been attached
To: "David R. Hedges" <linuxdev844@thelittleman.net>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-nouveau-dp-relink-v2-5-7dd29fe01bb8@thelittleman.net>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-5-7dd29fe01bb8@thelittleman.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 20:51:49 +0000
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
- [Medium] drm/nouveau: nv50_sor_create() caches dp_encoder before error
  returns
- [Medium] drm/nouveau: GSP-RM DP MST link loss is never restarted by
  relink path
--

commit a83981fa56a9a400bb0617d6e38c366156d7cd76
Author: David R. Hedges <linuxdev844@thelittleman.net>

drm/nouveau/kms: cache the DP encoder after it has been attached

This commit moves the caching of nv_connector->dp_encoder out of
nouveau_connector_create() and into nv50_sor_create() and
nv50_pior_create() so that it is set after the encoder is attached to
the connector.

Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 1983cc922fb1e..a957d8fdc5d28 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
> @@ -1980,6 +1980,7 @@ nv50_sor_create(struct nouveau_encoder *nv_encoder)
> =20
>  	if (dcbe->type =3D=3D DCB_OUTPUT_DP) {
>  		mutex_init(&nv_encoder->dp.hpd_irq_lock);
> +		nv_connector->dp_encoder =3D nv_encoder;
> =20
>  		if (disp->disp->object.oclass < GF110_DISP) {
>  			/* HW has no support for address-only

[Severity: Medium]
Can setting nv_connector->dp_encoder before the error returns in
nv50_sor_create() expose a partially initialized encoder?

If nv50_mstm_new() fails, nv_encoder->dp.mstm stays non-NULL with an
uninitialized mgr.base, and nv50_display_create() logs a warning and
continues.  On the first modeset, nouveau_connector_atomic_check() then
reaches drm_atomic_get_private_obj_state() and dereferences NULL obj->funcs.

On pre-GF110, returning -EINVAL when nvkm_i2c_aux_find() fails also leaves
nv_connector->dp_encoder pointing at a failed encoder with a NULL i2c
adapter.  Assigning nv_connector->dp_encoder after all error checks in
nv50_sor_create() succeed would avoid both cases.

[Severity: Medium]
Can a lost DP MST link on GSP-RM ever be restarted once dp_encoder is set?

When an active MST link reports link loss via IRQ_HPD on GSP-RM,
nouveau_dp_link_check_locked() skips in-place retraining and sets
*modeset =3D true, expecting nouveau_display_hpd_work() to relink it.
However, relink is only scheduled when status is connector_status_connected.

For an active MST topology, nouveau_connector_ddc_detect() returns NULL for
NOUVEAU_DP_MST, so the root connector always probes as disconnected.  Even
if nouveau_display_relink() were called on it, connector->state->crtc is
NULL because active CRTCs are attached to the child nv50_mstc connectors.

As a result, DP MST link loss on GSP-RM leaves downstream displays blank
until a manual replug or user-triggered modeset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-nouveau-dp=
-relink-v2-0-7dd29fe01bb8@thelittleman.net?part=3D5
