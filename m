Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6037606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2QuUMXG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10C7610EE0C;
	Sun,  6 Dec 2026 16:21:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 763C510EE3A
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:21:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 451C6440E8;
 Sun,  6 Dec 2026 16:21:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 183D31F00A07;
 Sun,  6 Dec 2026 16:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796574097;
 bh=OvZK1uEXGf62XmviPAmCDUFzbE4LCkOlUwxfWHE3hqg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=A2QuUMXGWr3WAkWWY6hbCENqvaSh8ofAVRtWZXSTZpne3O618s5vN/fBVCUlP9YMB
 vxWYvGYL7xq1Z2UbOj2o+LXbulaGhkQfsyDJ478J6UIPQBonFC2DdEhzVVQux7iRUR
 OSonwKK/5apSgUt/ry6B39zlW+T+c9r8+zWcyv56ArW3t8Rd1OyCoed3n2If3H7cNy
 e/6Zh/XobS2o6fkFxVmAvxX6mydQyw6EiBBAU4MLd0wC0IRoBswKNiZsW4jPNzyPbG
 pmbkAHTJOAdrPXNaqTuiwINFv99Gq3jhc5JB2wR7W4ZLledjGM+ZZw41L75D+s4AtK
 Z0c1St88+eoUA==
Message-ID: <sashiko-outbox-252528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206160245.108965-2-muniquefeitoz4@gmail.com>
References: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
 <20261206160245.108965-1-muniquefeitoz4@gmail.com>
 <20261206160245.108965-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:21:36 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/nouveau: 64-bit divisions of head->asy.hz break 32-bit
  builds in nv50.c
- [Medium] drm/nouveau: gb202_head_state() truncates 35-bit clocks and
  skips 1000/1001
- [Low] drm/nouveau: unsynchronized in-place RMW of state->hz in
  head_state()
--

commit ff76bc42641d6d9d5bea300dd94ace67648f2a1f
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback

This patch adds NVIF_HEAD_V0_STATE and nvif_head_state() to expose head
timing and pixel clock readback from nvkm to the DRM layer, widens
nvkm_head_state.hz to 64 bits, and applies the ADJ1000DIV1001 bit in
gf119_head_state() and gv100_head_state().

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/gb202.c
> index d0360610f9fad..96c62063dd154 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> @@ -119,7 +119,6 @@ gb202_head_state(struct nvkm_head *head, struct nvkm_=
head_state *state)
>  	case 1: state->or.depth =3D 18; break;
>  	default:
>  		state->or.depth =3D 18;
> -		WARN_ON(1);
>  		break;
>  	}
>  }

[Severity: Medium]
Should gb202_head_state() also read the upper 4 clock bits and apply
BIT(31) ADJ1000DIV1001 now that nvkm_head_state.hz is 64-bit and exposed
via NVIF_HEAD_V0_STATE?

Blackwell splits its 35-bit pixel clock across 0x68200c + hoff (bits 30:0
and bit 31 ADJ1000DIV1001) and NVCA7D_HEAD_SET_PIXEL_CLOCK_FREQUENCY_HI
at 0x6820c0 + hoff (bits 3:0, as programmed in headca7d_mode()), but
gb202_head_state() still reads only 0x68200c + hoff & 0x7fffffff.

On GB20x, modes with pixel clocks >=3D 2^31 Hz are silently truncated and
1000/1001-adjusted modes lose the scaling factor.  The comment above that
read claiming state->hz is unused under GSP is also now stale.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/gf119.c
> index 83a1323600ae7..c8123382b53c4 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> @@ -438,7 +438,10 @@ gf119_head_state(struct nvkm_head *head, struct nvkm=
_head_state *state)
>  	data =3D nvkm_rd32(device, 0x640420 + hoff);
>  	state->vblanks =3D (data & 0xffff0000) >> 16;
>  	state->hblanks =3D (data & 0x0000ffff);
> -	state->hz =3D nvkm_rd32(device, 0x640450 + hoff);
> +	data =3D nvkm_rd32(device, 0x640450 + hoff);
> +	state->hz =3D data & 0x7fffffff;
> +	if (data & BIT(31))
> +		state->hz =3D DIV_ROUND_CLOSEST_ULL(state->hz * 1000, 1001);

[Severity: Low]
Can this two-step update of state->hz race and apply the 1000/1001
scaling twice on fractional refresh modes?

head->func->state(head, &head->arm) runs without a common lock or IRQ
disablement during pageflips and can be preempted by the vblank hardirq
(and also runs concurrently from nv50_disp_super_1()):

drm_crtc_next_vblank_start()
  ... -> nvkm_uhead_mthd_scanoutpos()
    gf119_head_state(head, &head->arm)
      state->hz =3D data & 0x7fffffff;
      <hardirq>
        nv50_head_vblank_handler()
          ... -> nvkm_uhead_mthd_scanoutpos()
            gf119_head_state(head, &head->arm)
              state->hz =3D data & 0x7fffffff;
              state->hz =3D DIV_ROUND_CLOSEST_ULL(state->hz * 1000, 1001);
      state->hz =3D DIV_ROUND_CLOSEST_ULL(state->hz * 1000, 1001);
        <-- divides already-scaled state->hz by 1001 again

When BIT(31) is set, the interrupted store turns head->arm.hz into a
value-changing data race under KCSAN and corrupts head->arm.hz (though
no runtime caller reads head->arm.hz after probe).  gv100_head_state()
has the same pattern.

Computing the adjusted clock in a local u64 before a single store to
state->hz avoids the in-place read-modify-write.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h b/drivers/gp=
u/drm/nouveau/nvkm/engine/disp/head.h
> index 5976498da9094..bc244b56bf9d6 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
> @@ -20,7 +20,7 @@ struct nvkm_head {
>  		u16 vsynce;
>  		u16 vblanke;
>  		u16 vblanks;
> -		u32 hz;
> +		u64 hz;
> =20
>  		/* Prior to GF119, these are set by the OR. */
>  		struct {

[Severity: High]
Does widening hz to u64 break 32-bit builds in
drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c?

Four callers in nv50.c still divide head->asy.hz by 1000 with /
(nv50_disp_super_3_0(), nv50_disp_super_2_2_dp(), nv50_disp_super_2_2(),
and nv50_disp_super_2_1()), emitting undefined __udivdi3 or
__aeabi_uldivmod references on 32-bit architectures.

Using div_u64(head->asy.hz, 1000) at those sites avoids the 64-bit
division link failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206160245.1089=
65-1-muniquefeitoz4@gmail.com?part=3D1
