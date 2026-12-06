Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CFF606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 21:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKWoj6CG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F62710EA61;
	Sun,  6 Dec 2026 21:17:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0521A10EA61
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 21:17:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 041E0601B7;
 Sun,  6 Dec 2026 21:17:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4A71F0092B;
 Sun,  6 Dec 2026 21:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796591849;
 bh=v+p94Nh3NlnIzTxpC7vR7pXue1I/jaC1JEySleDMVvw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DKWoj6CGxekiYvJRmpc/9wluiNj1Mm79xuDYa2k1oe1O8VgDuPf4oCl0dtb6wreM9
 a+4q20DVcz4b3JMn4Ex9EmOXWXLnYq6JMgK+siHnQVJPY5wdsARfwpHuEiP0/81YLe
 KxSZI17aBPuYBtyQT9eCYkWrLddJrrRnL2qh12pITDYJHWEe+7O4lSMNZC8yTXRkJf
 shyG2AuqQ4vnkxATGGh065EMuMnsRWIMK3K/MqlukPaHcmNAxDdhleHgAFqssd2ULb
 KHIvv5CLATOWZagZY7vO4e2Xxr2Pi2aPbNCsdsV8axFH1Bz2k3wMxVfilYARHVoTuU
 wDIcEqRlbr5GQ==
Message-ID: <sashiko-outbox-252863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206205322.6106-3-muniquefeitoz4@gmail.com>
References: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
 <20261206205322.6106-1-muniquefeitoz4@gmail.com>
 <20261206205322.6106-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 21:17:25 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/nouveau: nv50_display_read_hw_or_state() leaks IOR on
  mode readback error
- [Medium] drm/nouveau: nv50_head_read_hw_mode() defaults pre-GF119 sync
  to positive
--

commit 93bfbe85fe264453fd4db1781cdca399245f13bc
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/dispnv50: read back hardware mode timings on probe

This commit reconstructs the CRTC mode, head atom state, timestamping
constants, and vblank state from hardware during probe for firmware-active
outputs, and programs HEAD_SET_HEAD_USAGE_BOUNDS at core init on Volta
through Ada.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 98a5188f65234..4dd09335a3827 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> +static int
> +nv50_head_read_hw_mode(struct drm_crtc *crtc, struct nv50_head_atom *arm=
h)
> +{

[ ... ]

> +	if (hw.sync_valid) {
> +		mode.flags |=3D hw.nhsync ? DRM_MODE_FLAG_NHSYNC : DRM_MODE_FLAG_PHSYN=
C;
> +		mode.flags |=3D hw.nvsync ? DRM_MODE_FLAG_NVSYNC : DRM_MODE_FLAG_PVSYN=
C;
> +	}
> +	mode.clock =3D clock;
> +	mode.type =3D DRM_MODE_TYPE_DRIVER;
> +	drm_mode_set_name(&mode);
> +	drm_mode_set_crtcinfo(&mode, CRTC_INTERLACE_HALVE_V | CRTC_STEREO_DOUBL=
E);
> +
> +	ret =3D drm_atomic_set_mode_for_crtc(&armh->state, &mode);
> +	if (ret)
> +		return ret;
> +
> +	drm_mode_copy(&armh->state.adjusted_mode, &mode);
> +	nv50_head_atomic_check_mode(nv50_head(crtc), armh);

[Severity: Medium]
On pre-GF119 GPUs, does leaving mode.flags without sync polarity bits
silently default the inherited mode to positive sync?

nv50_head_state() never populates sync polarities (they live in OR
registers rather than head registers), so hw.sync_valid is false.
nv50_head_atomic_check_mode() then derives armh->or.nhsync and
armh->or.nvsync from mode->flags, setting both to 0.

On a subsequent DPMS off/on cycle before a full modeset, sor507d_ctrl(),
dac507d_ctrl(), and pior507d_ctrl() will program positive sync to
hardware even if firmware configured negative sync, risking sync loss or
corrupted output.

[ ... ]

> @@ -2758,11 +2885,24 @@ nv50_display_read_hw_or_state(struct drm_device *=
dev, struct nv50_disp *disp,
>  	if (drm_WARN_ON(dev, !found_conn))
>  		return;
> =20
> +	if (!armh->state.active) {
> +		ret =3D nv50_head_read_hw_mode(crtc, armh);
> +		if (ret) {
> +			/* Do not call nvif_outp_release() here: other active
> +			 * heads/IORs may not have been inherited yet and DPCD
> +			 * has not been probed yet.
> +			 */
> +			drm_warn(dev, "Failed to read back hw mode for %s: %d\n",
> +				 crtc->name, ret);
> +			return;
> +		}
> +		armh->state.active =3D true;
> +		armh->state.enable =3D true;
> +		pm_runtime_get_noresume(dev->dev);
> +	}

[Severity: Medium]
Does returning early here leak the IOR acquired by nvif_outp_inherit_*()?

Because armh->state.active, outp->crtc, and conn->state->crtc remain
unset on failure, DRM treats the CRTC and connector as inactive and will
never run an atomic disable to call nvif_outp_release().

The IOR then stays pinned in NVKM (and reserved in disp->rm.assigned_sors
on GSP-RM), blocking other outputs from allocating it and causing later
nvif_outp_acquire_sor() calls such as DP MST enable to fail with -EBUSY.

Validating the head mode before inheriting the output, or rolling back
the acquisition safely, would keep NVKM and DRM in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206205322.6106=
-1-muniquefeitoz4@gmail.com?part=3D2
