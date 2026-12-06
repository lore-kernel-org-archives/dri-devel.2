Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68B4606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anCRVIlT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4781010E374;
	Sun,  6 Dec 2026 18:28:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0021810E374
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 18:28:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 01AD860D0E;
 Sun,  6 Dec 2026 18:28:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D26F1F0092B;
 Sun,  6 Dec 2026 18:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796581703;
 bh=SxQN6scPzYtuzTVqKbaaCCXvrDUD5d5a7l78ri9/9dQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=anCRVIlTT30aspvu2IoVPk08ycS+lYwRUnp0NdQazCB02XhWydS5s9zvbfBHCNntM
 bF4XFS9keZUS306BiexPK4NOV9I+ZiuiUwrGopfKtkFf/kh7B/L6RPbkLELUwyiOFy
 rGTcA/lU++mbKnsRgEBLvSsoHLPUz9GmaMkWNwCL34GSZdza/J/rh3wGC+2heSVTul
 2Kfb+dqQryJ1ZbdOjyqeYzlm/nscHV4Iikns6E2gHCDP0eShe7s3XbBhZjVA1SHTNs
 vJgRuOXZJKlOMYmao9IbCcDasVj8mcMg25nOvtLw7gJhz1V1QiYpIyrkFBfGdv6lqo
 vt/tM4+Nc65oA==
Message-ID: <sashiko-outbox-252703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] drm/nouveau/dispnv50: read back hardware mode
 timings on probe
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206180008.3847-3-muniquefeitoz4@gmail.com>
References: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
 <20261206180008.3847-1-muniquefeitoz4@gmail.com>
 <20261206180008.3847-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:28:23 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/nouveau/dispnv50: nvif_outp_release() on readback failure
  breaks live ORs
- [Medium] drm/nouveau: nv50_head_read_hw_mode() hardcodes positive sync
  on pre-GF119
- [Medium] drm/nouveau: nv50_head_read_hw_mode() treats
  PIXEL_DEPTH_DEFAULT as 6 bpc
- [Medium] drm/nouveau: corec37d_init()/corec57d_init() hardcode 4 heads
--

commit de1998ee80da0488657a2c7b5d0c80afda2ea93c
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/dispnv50: read back hardware mode timings on probe

This commit reads back active hardware mode timings, sync polarities, and
output pixel depth when inheriting firmware display outputs on probe, and
initializes HEAD_SET_HEAD_USAGE_BOUNDS on Volta through Ada core channels.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c b/drivers/gpu/dr=
m/nouveau/dispnv50/corec37d.c
> index 83eec2f091f02..b73fe740b2e06 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
> @@ -129,9 +129,11 @@ corec37d_init(struct nv50_core *core)
>  {
>  	struct nvif_push *push =3D &core->chan.push;
>  	const u32 windows =3D 8; /*XXX*/
> +	const u32 heads =3D 4; /*XXX*/
>  	int ret, i;
> =20
> -	if ((ret =3D PUSH_WAIT(push, 2 + windows * 5)))
> +	ret =3D PUSH_WAIT(push, 2 + windows * 5 + heads * 2);
> +	if (ret)
>  		return ret;
> =20
>  	PUSH_MTHD(push, NVC37D, SET_CONTEXT_DMA_NOTIFIER, core->chan.sync.handl=
e);
> @@ -153,6 +155,17 @@ corec37d_init(struct nv50_core *core)
>  			  NVDEF(NVC37D, WINDOW_SET_WINDOW_USAGE_BOUNDS, UPSCALING_ALLOWED, FA=
LSE));
>  	}
> =20
> +	/* Head usage bounds must be in place before anything that uses the
> +	 * cursor or output LUT is pushed, which can happen from a commit that
> +	 * doesn't modeset (eg. on a head inherited from firmware).
> +	 */
> +	for (i =3D 0; i < heads; i++) {
> +		PUSH_MTHD(push, NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS(i),
> +			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, CURSOR, USAGE_W256_H256) |
> +			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, OUTPUT_LUT, USAGE_1025) |
> +			  NVDEF(NVC37D, HEAD_SET_HEAD_USAGE_BOUNDS, UPSCALING_ALLOWED, TRUE));
> +	}

[Severity: Medium]
Can pushing HEAD_SET_HEAD_USAGE_BOUNDS(i) for hardcoded heads 0..3 fault
on GPUs with fused-off heads?

Both gv100_head_new() and r535_disp_oneinit() skip absent heads, and
gv100_disp_init()/tu102_disp_init() leave their capability registers
uninitialized.  Programming usage bounds for a missing head may trigger
a core channel exception or GSP-RM error during probe or resume.

Iterating core->disp->disp->head_mask with for_each_set_bit() (which is
already populated before core->func->init() runs) and sizing PUSH_WAIT()
with hweight_long() would avoid this.  corec57d_init() has the same
hardcoded loop.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 98a5188f65234..e35c4c67540cb 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c

[ ... ]

> +	mode.flags |=3D hw.nhsync ? DRM_MODE_FLAG_NHSYNC : DRM_MODE_FLAG_PHSYNC;
> +	mode.flags |=3D hw.nvsync ? DRM_MODE_FLAG_NVSYNC : DRM_MODE_FLAG_PVSYNC;

[Severity: Medium]
Does this mark every pre-GF119 inherited mode as positive sync regardless
of the firmware-programmed polarity?

NV50 through GF116 GPUs use nv50_head_state(), which never populates
state->or.nhsync or state->or.nvsync, leaving both false.

On a display booted with negative sync, a subsequent DPMS off/on cycle or
commit reusing the inherited mode programs positive sync in
dac507d_ctrl(), sor507d_ctrl(), or pior507d_ctrl(), risking sync loss or
corrupted output.

[ ... ]

> +	switch (hw.depth) {
> +	case 30:
> +		armh->or.bpc =3D 10;
> +		armh->or.depth =3D NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH=
_BPP_30_444;
> +		break;
> +	case 24:
> +		armh->or.bpc =3D 8;
> +		armh->or.depth =3D NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH=
_BPP_24_444;
> +		break;
> +	case 18:
> +		armh->or.bpc =3D 6;
> +		armh->or.depth =3D NV907D_HEAD_SET_CONTROL_OUTPUT_RESOURCE_PIXEL_DEPTH=
_BPP_18_444;
> +		break;
> +	default:
> +		armh->or.bpc =3D 8;
> +		armh->or.depth =3D 0;
> +		break;
> +	}

[Severity: Medium]
Will treating hw.depth =3D=3D 18 as 6 bpc / BPP_18_444 misclassify outputs
booted with PIXEL_DEPTH_DEFAULT?

gf119_head_state() maps both PIXEL_DEPTH_DEFAULT (0) and unrecognized
encodings to 18 (gv100_head_state() and gb202_head_state() also fall back
to 18 for unknown encodings):

drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c:gf119_head_state() {
	...
	switch ((data & 0x000003c0) >> 6) {
	case 6: state->or.depth =3D 30; break;
	case 5: state->or.depth =3D 24; break;
	case 2: state->or.depth =3D 18; break;
	case 0: state->or.depth =3D 18; break; /*XXX: "default" */
	default:
		state->or.depth =3D 18;
		break;
	}
	...
}

On GF119 through GP10x outputs booted with PIXEL_DEPTH_DEFAULT, attaching
a 24-bpp plane without a modeset makes nv50_head_atomic_check_dither()
enable 6-bpc dithering on 8/10-bpc displays.  Enabling CRC capture also
flushes BPP_18_444 in head907d_or(), downgrading active scanout to 18-bit.

[ ... ]

> @@ -2758,11 +2883,22 @@ nv50_display_read_hw_or_state(struct drm_device *=
dev, struct nv50_disp *disp,
>  	if (drm_WARN_ON(dev, !found_conn))
>  		return;
> =20
> +	if (!armh->state.active) {
> +		ret =3D nv50_head_read_hw_mode(crtc, armh);
> +		if (ret) {
> +			/* Don't leave the OR acquired by the inherit above
> +			 * behind, nothing will ever release it.
> +			 */
> +			nvif_outp_release(&outp->outp);
> +			return;
> +		}
> +		armh->state.active =3D true;
> +		armh->state.enable =3D true;
> +		pm_runtime_get_noresume(dev->dev);
> +	}

[Severity: Medium]
Can calling nvif_outp_release() here blank other firmware-active displays
and corrupt IOR state while heads are still scanning out?

On bare-metal NVKM, nvkm_outp_release() calls nvkm_outp_route(), which
unroutes every IOR where ior->arm.outp !=3D ior->asy.outp and clears
ior->arm.outp.  Other firmware-active encoders not yet visited by
nv50_display_read_hw_state() still have ior->asy.outp =3D=3D NULL.

On GM200+, gm200_sor_route_set() then zeroes their SOR crossbar registers,
blanking those active displays and causing their subsequent
nvif_outp_inherit_*() calls to fail with -ENODEV.  For DP outputs,
nvkm_dp_release() also runs nvkm_dp_disable() on the live head.

On GSP-RM, r535_dp_release() runs before DPCD probing (outp->dp.rates =3D=3D
0), triggering WARN_ON(!outp->dp.rates) and tearing down the live DP link.
r535_outp_release() then clears the in-use SOR from disp->rm.assigned_sors
while leaving NVKM_OUTP_USER set in outp->acquired.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206180008.3847=
-1-muniquefeitoz4@gmail.com?part=3D2
