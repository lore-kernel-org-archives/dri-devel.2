Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2CE606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 20:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iz/BzHJ1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D944010EA63;
	Sun,  6 Dec 2026 20:39:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AF7F10EA63
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 20:39:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5C51144803;
 Sun,  6 Dec 2026 20:39:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DAE41F0092B;
 Sun,  6 Dec 2026 20:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796589567;
 bh=Gg9MgfsFSY15yM5oKLvBUNGU5iRV7EoBClNwraLxwYs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iz/BzHJ1D0M/Yjf75EKxcizw0I5tBSfVs9EE2bxCcLlT9GDv4DvOhgjQeQiEjDuxT
 MCtVOmv9Cd5Na8kKV5dfQnke58EThKepASDLjPTHaFpkBzccIklveWkQ8Qj7uEDNSX
 MBR6XejWGvI6bAcMvKV2z+uxY92d757VXoEMzBqNRrnsMPhLoqg7DQgHgvsGSWwqgC
 PdSakNIxBT2mUe7XctB7jjL1tXy2VoFMLvfdgRslomIwD6wSsp/e+GW+P0wIgP2eKl
 h6CunBkP6JH6xnwczWm3drJxcZafnx/hUxu42p344EhLoKGX/SOGcOq9DLqSX2o5jX
 hVrSZXXxOYELw==
Message-ID: <sashiko-outbox-252842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206201457.19052-3-muniquefeitoz4@gmail.com>
References: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
 <20261206201457.19052-1-muniquefeitoz4@gmail.com>
 <20261206201457.19052-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 20:39:26 +0000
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
- [Medium] drm/nouveau: nv50_display_read_hw_or_state() leaks inherited
  OR on mode error
- [Medium] drm/nouveau: nv50_head_read_hw_mode() defaults pre-GF119 sync
  to positive
--

commit c6590e582c0b884cf50a3558c1facb209d769429
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/dispnv50: read back hardware mode timings on probe

This patch reconstructs the CRTC mode, head atom state, timestamping
constants, and vblank state from firmware hardware timings during probe,
and programs head usage bounds at init on Volta through Ada.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 98a5188f65234..4b6ee9ad5d996 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> @@ -2696,6 +2697,132 @@ nv50_display_fini(struct drm_device *dev, bool ru=
ntime, bool suspend)
>  		cancel_work_sync(&drm->hpd_work);
>  }
> =20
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
Can this overwrite firmware negative sync polarities with positive sync
on pre-GF119 GPUs?

On NV50 through GF116, nv50_head_state() leaves hw.sync_valid false, so
mode.flags has no sync polarity flags set.  nv50_head_atomic_check_mode()
then sets armh->or.nhsync and armh->or.nvsync to 0.

On a later DPMS off/on cycle or commit reusing the inherited mode blob,
sor507d_ctrl(), dac507d_ctrl(), or pior507d_ctrl() programs positive sync
polarity onto the hardware, risking sync loss or corrupted output until a
full modeset with a probed mode runs.

[ ... ]

> @@ -2758,11 +2885,20 @@ nv50_display_read_hw_or_state(struct drm_device *=
dev, struct nv50_disp *disp,
>  	if (drm_WARN_ON(dev, !found_conn))
>  		return;
> =20
> +	if (!armh->state.active) {
> +		ret =3D nv50_head_read_hw_mode(crtc, armh);
> +		if (ret) {
> +			drm_warn(dev, "Failed to read back hw mode for %s: %d\n",
> +				 crtc->name, ret);
> +			return;
> +		}
> +		armh->state.active =3D true;
> +		armh->state.enable =3D true;
> +		pm_runtime_get_noresume(dev->dev);
> +	}

[Severity: Medium]
Does this leak the inherited OR when nv50_head_read_hw_mode() fails?

The commit message says the inherited OR is released on failure, but this
returns without calling nvif_outp_release(&outp->outp).  Since
armh->state.active and outp->crtc stay unset, DRM treats the output as
inactive and never runs an atomic disable to release it.

The OR stays acquired in NVKM (and reserved in disp->rm.assigned_sors on
GSP), causing later DP MST nv50_mstm_enable() calls to fail with -EBUSY
and SST enables to skip nvif_outp_acquire_*() because
nvif_outp_acquired() remains true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206201457.1905=
2-1-muniquefeitoz4@gmail.com?part=3D2
