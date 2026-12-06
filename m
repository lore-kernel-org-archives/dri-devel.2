Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A0D606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 22:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpLRFc0g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C80410E437;
	Sun,  6 Dec 2026 22:15:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6DF510E204
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 22:15:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9C65260245;
 Sun,  6 Dec 2026 22:15:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 421321F0092B;
 Sun,  6 Dec 2026 22:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796595343;
 bh=ClfpCGYv5VZ8RkGqpYr1OP6Ub6DaUsaADK3oR1o2cTY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UpLRFc0gTWeBYzRrgL9lkii4hNcQ/rb4NSpiC5QJ3nyu/qvtzyaiabrABhT090s1m
 YblaWKFEYk/+ezn1JP7ln0zDcwDN7c67cgtzBHIelr3QQAKNEbSDLgAt2Rif3g8n8u
 iVI4Uhm+iqrnFM9Hq87EYs58CXZVv3mWfFRn6+UlYlzz7vddtFZLW2ZLAe0Di8EEMS
 Rdcvv8GhnCgOB72V602uYKsWSFDHol8jXJeXFakIJus1tchUtAkbm97PXBF8HzGuKO
 8YplCjM8trl1wQywrLY7Uu3N4cGcjFNvNbGe2VSKDDR7mZNwONcAYhQnrkWL+O8WvQ
 ViKh5S8YaEggg==
Message-ID: <sashiko-outbox-252950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206215645.7569-2-muniquefeitoz4@gmail.com>
References: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
 <20261206215645.7569-1-muniquefeitoz4@gmail.com>
 <20261206215645.7569-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:15:42 +0000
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
- [High] drm/nouveau: unupdated nvif_outp_inherit_*() callers break
  compilation
- [Medium] drm/nouveau: peek in nvkm_uoutp_mthd_inherit() leaks GSP-RM
  assigned_sors
--

commit d2192a08d44e3fb6dd56a21d9029ec09a4f3b360
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback

This commit adds NVIF_HEAD_V0_STATE and nvif_head_state() to expose
hardware head timings, pixel clock, sync polarities, and pixel depth to
the DRM layer.  It also adds a peek mode and sync polarities to
nvif_outp_inherit_*().

> diff --git a/drivers/gpu/drm/nouveau/include/nvif/outp.h b/drivers/gpu/dr=
m/nouveau/include/nvif/outp.h
> index bc122a5ba7df7..201ff1666f0bb 100644
> --- a/drivers/gpu/drm/nouveau/include/nvif/outp.h
> +++ b/drivers/gpu/drm/nouveau/include/nvif/outp.h
> @@ -71,10 +71,21 @@ int nvif_outp_load_detect(struct nvif_outp *, u32 loa=
dval);
>  int nvif_outp_acquire_dac(struct nvif_outp *);
>  int nvif_outp_acquire_sor(struct nvif_outp *, bool hda);
>  int nvif_outp_acquire_pior(struct nvif_outp *);
> -int nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, u8 *proto_out);
> -int nvif_outp_inherit_lvds(struct nvif_outp *outp, u8 *proto_out);
> -int nvif_outp_inherit_tmds(struct nvif_outp *outp, u8 *proto_out);
> -int nvif_outp_inherit_dp(struct nvif_outp *outp, u8 *proto_out);
> +struct nvif_outp_inherit_info {
> +	u8 proto;
> +	bool sync_valid;
> +	bool nhsync;
> +	bool nvsync;
> +};
> +
> +int nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, bool peek,
> +			      struct nvif_outp_inherit_info *info);
> +int nvif_outp_inherit_lvds(struct nvif_outp *outp, bool peek,
> +			   struct nvif_outp_inherit_info *info);
> +int nvif_outp_inherit_tmds(struct nvif_outp *outp, bool peek,
> +			   struct nvif_outp_inherit_info *info);
> +int nvif_outp_inherit_dp(struct nvif_outp *outp, bool peek,
> +			 struct nvif_outp_inherit_info *info);
> =20
>  void nvif_outp_release(struct nvif_outp *);

[Severity: High]
Does changing the signatures of nvif_outp_inherit_rgb_crt(),
nvif_outp_inherit_lvds(), nvif_outp_inherit_tmds(), and
nvif_outp_inherit_dp() here without updating their callers in
nv50_display_read_hw_or_state() break compilation?

In drivers/gpu/drm/nouveau/dispnv50/disp.c, all four call sites still pass
the old two-argument signature, breaking standalone builds and git bisect.
Commit "drm/nouveau/dispnv50: read back hardware mode timings on probe"
updates them later in the series, but they should be updated here.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/uoutp.c
> index 9887b3898505b..1ca15390b0717 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> @@ -423,14 +423,21 @@ nvkm_uoutp_mthd_inherit(struct nvkm_outp *outp, voi=
d *argv, u32 argc)
>  		return -EBUSY;
>  	}
> =20
> -	/* Mark the outp acquired by userspace now that we've confirmed it's al=
ready active */
> -	OUTP_TRACE(outp, "inherit %02x |=3D %02x %p", outp->acquired, NVKM_OUTP=
_USER, ior);
> -	nvkm_outp_acquire_ior(outp, NVKM_OUTP_USER, ior);
> +	if (!args->v0.peek) {
> +		/* Mark the outp acquired by userspace now that we've confirmed
> +		 * it's already active.
> +		 */
> +		OUTP_TRACE(outp, "inherit %02x |=3D %02x %p", outp->acquired, NVKM_OUT=
P_USER, ior);
> +		nvkm_outp_acquire_ior(outp, NVKM_OUTP_USER, ior);
> +	}
> =20
>  	args->v0.or =3D ior->id;
>  	args->v0.link =3D ior->arm.link;
>  	args->v0.head =3D ffs(ior->arm.head) - 1;
>  	args->v0.proto =3D ior->arm.proto_evo;
> +	args->v0.sync_valid =3D ior->arm.sync_valid;
> +	args->v0.nhsync =3D ior->arm.nhsync;
> +	args->v0.nvsync =3D ior->arm.nvsync;
> =20
>  	return ret;
>  }

[Severity: Medium]
Can calling nvkm_uoutp_mthd_inherit() with args->v0.peek set leak a bit in
disp->rm.assigned_sors on GSP-RM GPUs?

Earlier in nvkm_uoutp_mthd_inherit(), outp->func->inherit(outp) runs
unconditionally.  On GSP-RM GPUs, r535_outp_inherit() marks the SOR as
assigned before returning:

drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c:r535_outp_inherit() {
    ...
			ior->arm.proto_evo =3D proto;
			ior->arm.head =3D BIT(head->id);
			disp->rm.assigned_sors |=3D BIT(ior->id);
			return ior;
    ...
}

When peek is true and the caller declines to acquire the output, outp->ior
remains NULL so r535_outp_release() never runs to clear that bit.  Future
r535_outp_acquire() calls pass disp->rm.assigned_sors as sorExcludeMask,
permanently excluding that SOR from modeset assignments.

Setting disp->rm.assigned_sors only when acquiring the IOR rather than in
r535_outp_inherit() would avoid leaking it on peek or failed inherits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206215645.7569=
-1-muniquefeitoz4@gmail.com?part=3D1
