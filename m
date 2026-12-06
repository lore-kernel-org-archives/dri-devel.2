Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69863606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 23:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maV+/DQm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDB2F10E440;
	Sun,  6 Dec 2026 23:00:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC29E10EF88
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 23:00:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7336D44660;
 Sun,  6 Dec 2026 23:00:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4391E1F0092B;
 Sun,  6 Dec 2026 23:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796598026;
 bh=Qpk8UWCqEVu/+k2quIJiGe3ahLJPd+sQYvryvUZWy/M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=maV+/DQm+wt3MjT0J6+5Kto6LPCEk4ra2x4vXeMLdczXvOSXSPLx9YrXFBylebWR6
 rUle3YuNUhd+sSB7KhvrFjaKJk9dX1ZIXzihhW+pwns3oyFDSzlv403QB7v+VcuV60
 Jh92vgSHb4Jwv39hr5SeJLtvH/gJ6aPQWoOJYORdlNwzwimvHDxNNTC39AZhxA10zp
 vD9r6g9G5ZKUNw0UydpJcbFljYazBs2e66HxuegWcX78+Nn0PJRNKfVX97VTITm25D
 edOJJQiXUXbyzyuHVoNYsvVgFfyESu4B9+KvEM9ZSJHWvNGuZIUDucUmshx6xXnBe9
 A0yhvhMCJowVA==
Message-ID: <sashiko-outbox-252989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261206223828.18686-2-muniquefeitoz4@gmail.com>
References: <20261206215645.7569-1-muniquefeitoz4@gmail.com>
 <20261206223828.18686-1-muniquefeitoz4@gmail.com>
 <20261206223828.18686-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:00:25 +0000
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
- [Medium] drm/nouveau: incomplete pre-GF119 PIXEL_DEPTH decode and
  WARN_ON(1)
- [Medium] drm/nouveau: nv50_sor_state() omits PIXEL_DEPTH decode on
  GT200
--

commit 055437a43e4a3726e363b2f537d9aaa591cddd88
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback

This commit adds the NVIF_HEAD_V0_STATE method and nvif_head_state() to
expose hardware head timings, pixel clock, scanout structure, sync
polarities, and output pixel depth to the DRM client layer.  It also splits
out nvkm_head_func.timing() for scanoutpos, widens head state hz to 64
bits, and adds sync polarity, pixel depth, and peek support to
nvif_outp_inherit_*().

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c b/drivers/gp=
u/drm/nouveau/nvkm/engine/disp/nv50.c
> index 03a5f88a4b993..96664363dc4f9 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> @@ -132,6 +132,23 @@ nv50_pior_state(struct nvkm_ior *pior, struct nvkm_i=
or_state *state)
>  	}
> =20
>  	state->head =3D ctrl & 0x00000003;
> +	state->sync_valid =3D true;
> +	state->nhsync =3D !!(ctrl & BIT(12));
> +	state->nvsync =3D !!(ctrl & BIT(13));
> +	switch ((ctrl & 0x000f0000) >> 16) {
> +	case 6:
> +		state->depth =3D 30;
> +		break;
> +	case 5:
> +		state->depth =3D 24;
> +		break;
> +	case 2:
> +		state->depth =3D 18;
> +		break;
> +	default:
> +		state->depth =3D 0;
> +		break;
> +	}
>  	nv50_pior_depth(pior, state, ctrl);
>  }

[Severity: Medium]
Should this decode the remaining valid pre-GF119 PIXEL_DEPTH encodings as
well?  NV837D_PIOR_SET_CONTROL_PIXEL_DEPTH and
NV887D_SOR_SET_CONTROL_PIXEL_DEPTH also define encodings 1, 3, 4, 7, 8, and
9 (16/20/24/32 bpp 4:2:2 and 36/48 bpp 4:4:4), which currently fall through
to state->depth =3D 0 here and in the duplicated switch in g94_sor_state().

Both functions also still call nv50_pior_depth(), which hits WARN_ON(1) on
those same six valid encodings when reading assembly state in
nv50_disp_super_1().  A shared helper for pre-GF119 pixel depth decoding
could handle all valid encodings in nv50_pior_state(), g94_sor_state(), and
nv50_pior_depth() without duplicating the switch.

> @@ -246,6 +263,9 @@ nv50_sor_state(struct nvkm_ior *sor, struct nvkm_ior_=
state *state)
>  	}
> =20
>  	state->head =3D ctrl & 0x00000003;
> +	state->sync_valid =3D true;
> +	state->nhsync =3D !!(ctrl & BIT(12));
> +	state->nvsync =3D !!(ctrl & BIT(13));
>  }

[Severity: Medium]
Should nv50_sor_state() also decode PIXEL_DEPTH (bits 19:16) into
state->depth?  gt200_disp wires SOR readback through g84_sor_new() ->
nv50_sor_state(), and GT200 (0x837d) defines
NV837D_SOR_SET_CONTROL_PIXEL_DEPTH in bits 19:16 of SOR_SET_CONTROL.

Leaving state->depth unset here causes GT200 SOR outputs to always report
depth =3D=3D 0 from nvif_outp_inherit_*(), losing the firmware-programmed p=
ixel
depth.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206223828.1868=
6-1-muniquefeitoz4@gmail.com?part=3D1
