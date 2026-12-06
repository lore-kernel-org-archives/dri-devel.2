Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA7F606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyzMDQoP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A2D010E2DB;
	Sun,  6 Dec 2026 08:53:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FAC810E2DB
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:53:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1A456402F9;
 Sun,  6 Dec 2026 08:53:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E33851F0093B;
 Sun,  6 Dec 2026 08:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796547216;
 bh=pKyD8ZG6FjmZ47MdM8rkTmAM1JstC9+QkZ24yxKBdB4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RyzMDQoPEQyEq1z2jAVmnOvF2Bdj8X7VKBt5yC7nbfViF1+2HClcoFk1F7O42ocb4
 RsNEl4kcgPU1FxT+mA2SyrHl9CBc0a+oRuSvBxNbw+tfPtLfqqWPYmmHRgdUIX4c7R
 Azpt/Xir9OqyLKcu9DELsSujudLHXNy3zXFY+cLVvWiEqDPehTC83c2XFDz6DAMk5X
 BLoSmEQ1mHh1Vf1Xp+QjD5wWzkvKs2GAcvM/8+qG20WnNWp4e7UlAbIY5hXlkJSAoC
 TNrtRgE9u/sCmKKnAhcyqWwmnhJ3zJdzN3LGRt4Zkf+W2mx+QlAYVx6zK+7SPV1zXa
 ByXDepJrVP7mQ==
Message-ID: <sashiko-outbox-252299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206083134.6503-2-muniquefeitoz4@gmail.com>
References: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
 <20261206083134.6503-1-muniquefeitoz4@gmail.com>
 <20261206083134.6503-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:53:35 +0000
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
- [Medium] drm/nouveau: 32-bit hz in NVIF_HEAD_V0_STATE truncates 35-bit
  GB20x pixel clocks
- [Medium] drm/nouveau: nvkm_uhead_mthd_state() leaks unmasked
  ADJ1000DIV1001 bit into hz
- [Medium] drm/nouveau: nvkm_uhead_mthd_state() triggers WARN_ON on
  valid PIXEL_DEPTH
- [Low] drm/nouveau: unlocked head->arm access in
  nvkm_uhead_mthd_state()
--

commit e5531904317b6dc97d82a06286a52ba8457c1f53
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback

This commit adds the NVIF_HEAD_V0_STATE method and nvif_head_state() helper
to expose hardware head timings and pixel clock from nvkm_head_func.state()
to the DRM client layer.

> diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h b/drivers/gpu/dr=
m/nouveau/include/nvif/head.h
> index 3ec36999e9560..699ac6f6c316b 100644
> --- a/drivers/gpu/drm/nouveau/include/nvif/head.h
> +++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
> @@ -18,6 +18,19 @@ nvif_head_id(struct nvif_head *head)
>  	return head->object.handle;
>  }
> =20
> +struct nvif_head_state {
> +	u32 hz;

[Severity: Medium]
Can a 32-bit hz field here and in struct nvif_head_state_v0 truncate
Blackwell (GB20x) pixel clocks?

On Blackwell, headca7d_mode() programs 35-bit pixel clocks using
NVCA7D_HEAD_SET_PIXEL_CLOCK_FREQUENCY_HI for bits 34:31, while
gb202_head_state() only reads the low 31 bits:

drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c:gb202_head_state() {
	...
	/* Bit 31 is ADJ1000DIV1001, not a HERTZ bit. We don't have enough bits
	 * to add the full clock in hz on Blackwell (35 bits), but state->hz
	 * is unused and obsolete under GSP so this is fine.
	 */
	state->hz =3D nvkm_rd32(device, 0x68200c + hoff) & 0x7fffffff;
	...
}

Exposing head->arm.hz through NVIF_HEAD_V0_STATE invalidates that assumptio=
n:
any active GB20x mode at or above 2^31 Hz (~2.147 GHz) will read back a
truncated clock, corrupting mode->clock and vblank timestamping constants.
Widening hz to 64 bits in nvkm_head_state, nvif_head_state, and
nvif_head_state_v0 and reading the high register in gb202_head_state() would
avoid locking the interface to 32 bits.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/uhead.c
> index f072cec160402..4181713fabb6f 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
> @@ -71,6 +71,30 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head, voi=
d *argv, u32 argc)
>  	return 0;
>  }
> =20
> +static int
> +nvkm_uhead_mthd_state(struct nvkm_head *head, void *argv, u32 argc)
> +{
> +	union nvif_head_state_args *args =3D argv;
> +
> +	if (argc !=3D sizeof(args->v0) || args->v0.version !=3D 0)
> +		return -ENOSYS;
> +
> +	if (!head->func->state)
> +		return -EOPNOTSUPP;
> +
> +	head->func->state(head, &head->arm);

[Severity: Medium]
Can calling head->func->state() on an untouched firmware-configured head
trigger a spurious WARN_ON(1) during probe?

nvkm_uhead_mthd_state() ignores head->arm.or.depth, but gf119_head_state(),
gv100_head_state(), and gb202_head_state() all decode PIXEL_DEPTH and hit
WARN_ON(1) in their default branch for valid hardware encodings outside
18/24/30-bit 4:4:4:

drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c:gv100_head_state() {
	...
	data =3D nvkm_rd32(device, 0x682004 + hoff);
	switch ((data & 0x000000f0) >> 4) {
	case 5: state->or.depth =3D 30; break;
	case 4: state->or.depth =3D 24; break;
	case 1: state->or.depth =3D 18; break;
	default:
		state->or.depth =3D 18;
		WARN_ON(1);
		break;
	}
	...
}

When UEFI GOP or VBIOS boots with a valid 4:2:2 or 36/48-bit 4:4:4 mode
(for example on a 4K60 HDMI 2.0 TV), reading back head state at probe time
will emit a kernel warning splat or panic under panic_on_warn.

> +	args->v0.hz      =3D head->arm.hz;

[Severity: Medium]
Does head->arm.hz leak the unmasked ADJ1000DIV1001 bit into args->v0.hz on
GF119 through AD10x GPUs?

In HEAD_SET_PIXEL_CLOCK_FREQUENCY (cl907d.h and clc37d.h), bits 30:0 hold
HERTZ and bit 31 is the ADJ1000DIV1001 flag, but gf119_head_state() and
gv100_head_state() read the raw 32-bit register directly into state->hz
without masking bit 31 or applying the 1000/1001 adjustment.

If firmware configures a 1000/1001-adjusted mode such as 59.94 Hz before
nouveau loads, nvif_head_state() returns a clock inflated by 2,147,483,648 =
Hz,
which corrupts mode->clock and vblank timestamping constants in callers like
nv50_head_read_hw_mode().

> +	args->v0.htotal  =3D head->arm.htotal;
> +	args->v0.hsynce  =3D head->arm.hsynce;
> +	args->v0.hblanke =3D head->arm.hblanke;
> +	args->v0.hblanks =3D head->arm.hblanks;
> +	args->v0.vtotal  =3D head->arm.vtotal;
> +	args->v0.vsynce  =3D head->arm.vsynce;
> +	args->v0.vblanke =3D head->arm.vblanke;
> +	args->v0.vblanks =3D head->arm.vblanks;

[Severity: Low]
Can nvkm_uhead_mthd_state() race with nvkm_uhead_mthd_scanoutpos() on the
shared head->arm struct?

In commit "drm/nouveau/dispnv50: read back hardware mode timings on probe",
nv50_display_read_hw_state() loops over all non-MST encoders without skippi=
ng
an already-inherited head.  If firmware boots in clone mode with two ORs on
the same head and drm.vblankoffdelay=3D0, the first encoder enables the vbl=
ank
IRQ before the second calls nvif_head_state():

nv50_display_read_hw_state()
  nv50_head_read_hw_mode() [encoder 1]
    drm_crtc_vblank_on()          /* enables vblank IRQ if vblankoffdelay=
=3D0 */
  nv50_head_read_hw_mode() [encoder 2, same head]
    nvif_head_state()
      nvkm_uhead_mthd_state()
        head->func->state(head, &head->arm)
        <hardirq>
          nv50_head_vblank_handler()
            ...
              nvkm_uhead_mthd_scanoutpos()
                head->func->state(head, &head->arm)  <-- data race

Neither path shares a lock, so both concurrently overwrite and read head->a=
rm
(a KCSAN data race, and unsafe if nvif_head_state() is called during active
vblanks or modesets).  Passing an explicit armed/assembly flag to
head->func->state() would let callers use a stack-local struct nvkm_head_st=
ate
instead of mutating head->arm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206083134.6503=
-1-muniquefeitoz4@gmail.com?part=3D1
