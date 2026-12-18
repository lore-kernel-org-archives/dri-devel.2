Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F5E606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAVz2ccR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5B1410E453;
	Fri, 18 Dec 2026 08:48:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BFB310E453
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:48:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ACBD361933;
 Fri, 18 Dec 2026 08:48:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516931F000D9;
 Fri, 18 Dec 2026 08:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583682;
 bh=zvggnsTLt5vKAunrBcgPqwN7BMvjuH1qJ02zht+Ltpc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gAVz2ccR9AvWQ9nHl02Hpp85nclw6hMxBcM5ez0UTI/yUU2SC0TO3B6T7zn9CJQre
 KQ8Q2MdoBhkjEYliPEpG/kfgtzXDKSEFTYJSSimloztsrtHTfAS5w6SRPMzsEy+c80
 JqpI6jQeu+J3jqmrK2orc39iHfqj56QCjeSa4uqHRKopD5J00QP4/HEIBl1p8FHNXH
 mqSsIwBQT81s5ThA9tBZnuXO2lf2Vbd1Qwf2KtnvR76ftWnelWTo9JpJfrNyUUNL/Y
 RvD3+8712EaAYMCJvy+IEl40aAgtJ8KwooJNuORyY+s8/g+P6YcJ/be4TxAX61YXag
 5vURz+DW7pRqg==
Message-ID: <sashiko-outbox-277036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/nouveau/kms/nv50-: leave the output LUT off for
 an identity ramp
To: =?utf-8?b?emVsb244OCAoSG9uZXN0UmVwYWlyIFNvZnR3YXJlKQ==?=
 <zelon88@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218082219.85184-1-zelon88@gmail.com>
References: <20261218082219.85184-1-zelon88@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:48:01 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/nouveau: identity LUT bypass breaks C8 scanout on
  NV50/G84 heads
- [Medium] drm/nouveau: overly loose 0x101 LUT tolerance in
  nv50_head_lut_is_identity()
- [Medium] drm/nouveau: identity LUT bypass masks undiagnosed LUT buffer
  corruption
--

commit 0ecc6e00fde27b637d64e08db56ce8bf47ca8bd4
Author: zelon88 (HonestRepair Software) <zelon88@gmail.com>

drm/nouveau/kms/nv50-: leave the output LUT off for an identity ramp

This commit adds nv50_head_lut_is_identity() and updates
nv50_head_atomic_check_lut() to leave the output LUT disabled when a
GAMMA_LUT blob is within 0x101 of linear on heads without olut_identity.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.c b/drivers/gpu/drm/no=
uveau/dispnv50/head.c
> index 6a3a93de0cbfe..8611cdfbf79a1 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/head.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/head.c

[ ... ]

> @@ -221,6 +223,33 @@ nv50_head_atomic_check_view(struct nv50_head_atom *a=
rmh,
>  	asyh->set.view =3D true;
>  }
> =20
> +/*
> + * Whether every entry of a gamma ramp is within one 8-bit step of the
> + * identity line.  X builds its ramp from a 256-entry colormap, so even =
its
> + * identity ramp reaches us as a staircase, up to 0.83 of a step off.
> + */
> +static bool
> +nv50_head_lut_is_identity(const struct drm_property_blob *blob)
> +{
> +	const struct drm_color_lut *lut =3D blob->data;
> +	int size =3D drm_color_lut_size(blob);
> +	int i;
> +
> +	if (size < 2)
> +		return false;
> +
> +	for (i =3D 0; i < size; i++) {
> +		int want =3D DIV_ROUND_CLOSEST(i * 0xffff, size - 1);
> +
> +		if (abs(lut[i].red - want) > 0x101 ||
> +		    abs(lut[i].green - want) > 0x101 ||
> +		    abs(lut[i].blue - want) > 0x101)
> +			return false;
> +	}
> +
> +	return true;
> +}
> +
>  static int
>  nv50_head_atomic_check_lut(struct nv50_head *head,
>  			   struct nv50_head_atom *asyh)

[Severity: Medium]
Does this 0x101 per-channel tolerance silently drop legitimate non-identity
GAMMA_LUT ramps?

Because red, green, and blue are checked independently without requiring
equal channels (unlike amdgpu_dm's __is_lut_linear()), a white-point
adjustment shifting red by +0x101 and blue by -0x101 is treated as identity
and ignored.  Even for neutral ramps, dispnv50 supports 10bpc output and
14-bit LUTs in head907d_olut_load(), where 0x101 spans more than four
10-bit output steps and 64 hardware LUT steps, so subtle calibration ramps
are bypassed instead of programmed.

> @@ -273,6 +302,18 @@ nv50_head_atomic_check_lut(struct nv50_head *head,
>  			  size, crtc->base.id, crtc->name);
>  		return -EINVAL;
>  	}
> +
> +	/*
> +	 * An identity ramp changes nothing: where the head can scan out
> +	 * without an output LUT, leave it off rather than load the ramp into
> +	 * the next of the head's two LUT buffers.
> +	 */
> +	if (olut && !head->func->olut_identity &&
> +	    nv50_head_lut_is_identity(olut)) {
> +		asyh->olut.handle =3D 0;
> +		return 0;
> +	}
> +
>  	asyh->olut.handle =3D disp->core->chan.vram.handle;
>  	asyh->olut.buffer =3D !asyh->olut.buffer;

[Severity: Medium]
Can disabling the output LUT here break DRM_FORMAT_C8 scanout on NV50 and
G84 heads?

On head507d and head827d, head->func->olut_identity is false and
base507c/base827c have no per-window input LUT (wndw->func->ilut is NULL),
so nv50_wndw_atomic_check_lut() leaves asyh->wndw.olut clear and
base507c_xlut_set() programs USE_CORE_LUT.  head507d_olut() then sets up
the core LUT in LORES mode when asyh->base.cpp =3D=3D 1 to serve as the C8
palette.  If a C8 client loads a linear grayscale palette, returning early
with asyh->olut.handle =3D 0 clears asyh->olut.visible in
nv50_head_atomic_check() and disables the core LUT while I8 scanout is
active, breaking indexed-color output and triggering EVO invalid-state
errors.  Skipping this bypass when asyh->base.cpp =3D=3D 1 would preserve C8
scanout.

[Severity: Medium]
Does bypassing the output LUT across all NV50 through Volta heads mask the
underlying LUT buffer corruption while leaving non-identity ramps broken?

Any non-identity gamma ramp, such as a night-light tool or calibration
profile, still toggles asyh->olut.buffer and hits the same color
corruption.  The cursor-movement trigger also comes from
nv50_head_atomic_check() setting check_lut whenever memcmp(&armh->wndw,
&asyh->wndw, sizeof(asyh->wndw)) is non-zero, which flips asyh->olut.buffer
even when color_mgmt_changed is false and asyh->wndw.olut did not change.
Diagnosing why one LUT buffer corrupts scanout, or avoiding redundant LUT
reloads on cursor visibility changes, would address the problem without
introducing a global heuristic across unaffected GPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218082219.8518=
4-1-zelon88@gmail.com?part=3D1
