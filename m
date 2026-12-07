Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E05B606A699
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjmTa+sA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74CF210EA49;
	Mon,  7 Dec 2026 19:47:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E058210F66A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:46:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 966BC413B3;
 Mon,  7 Dec 2026 19:46:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680631F00A14;
 Mon,  7 Dec 2026 19:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796672814;
 bh=RjYesL1DzeHcBdGNFnFeYEOSXF7oWeRCWCRN9Y/YYn0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RjmTa+sAdYWSk2SYVp1k0NWywfymRDSDt6e0iS7AY9UccqwwJWtIEPLZKSBprAJtL
 XuufQsxRAj7gSBN3eMJBYYnvRmbFOau0SDNRBOxNWZU0GvnwMSN8eWfc2RBrBjQEn2
 dAuZp3yXsm6S3bwPzKaISw/VzpOe2mIbcrOqHPM3LX3cdFxAS8xlMtczA2sLEZ+QDR
 hQ3Tn37tvyF0lSuR5wr8a4ppstjWnGqQLOIKFIDUOHQdVfm0sBGb+dgzCibQ/6TjGN
 1Nd5IzF0zhY8R35sXBsHk7iTKc40cCA8faNRKBEBeJxst0VuxalXKkCEnvAe1+WB6n
 9smZqSlmpWEhg==
Message-ID: <sashiko-outbox-254931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261207185448.18860-2-muniquefeitoz4@gmail.com>
References: <20261207170313.11255-1-muniquefeitoz4@gmail.com>
 <20261207185448.18860-1-muniquefeitoz4@gmail.com>
 <20261207185448.18860-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:46:54 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau: head state sets depth_valid=3Dfalse on unknown
  PIXEL_DEPTH
--

commit 67e25dcb5406014dfca314055a0bee39848666c2
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback

This commit adds the NVIF_HEAD_V0_STATE method and nvif_head_state() to
expose hardware head timings, pixel clock, scanout structure, sync
polarities, and output pixel depth to the DRM client layer.  It also
splits out a lightweight nvkm_head_func.timing() callback for scanout
position queries and adds a peek mode with OR state fields to
nvif_outp_inherit_*().

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/gv100.c
> index 0608266188d3e..2a00539e6f767 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
> @@ -282,22 +282,42 @@ gv100_head_state(struct nvkm_head *head, struct nvk=
m_head_state *state)

[ ... ]

>  	data =3D nvkm_rd32(device, 0x682004 + hoff);
> -	switch ((data & 0x000000f0) >> 4) {
> -	case 5: state->or.depth =3D 30; break;
> -	case 4: state->or.depth =3D 24; break;
> -	case 1: state->or.depth =3D 18; break;
> -	default:
> -		state->or.depth =3D 18;
> -		WARN_ON(1);
> -		break;
> +	state->or.sync_valid =3D true;
> +	state->or.nhsync =3D !!(data & 0x00000004);
> +	state->or.nvsync =3D !!(data & 0x00000008);
> +	{
> +		u32 enc =3D (data & 0x000000f0) >> 4;
> +		u8 depth =3D enc <=3D 8 ? nvkm_disp_pixel_depth(enc + 1) : 0;
> +
> +		state->or.depth =3D enc =3D=3D 3 ? 0 : depth ?: 18;
> +		state->or.depth_valid =3D !!depth;
>  	}
>  }

[Severity: Low]
Should state->or.depth_valid be set to true when enc is unrecognized?

In nvkm_ior_state_depth(), enc > 9 sets depth =3D 0 with depth_valid =3D tr=
ue
so only enc =3D=3D 0 leaves depth_valid false.  Here, enc > 8 sets
depth_valid =3D false, even though Volta through Ada have no default pixel
depth encoding and newer display classes add encodings 9 and 10.

When nvkm_uhead_mthd_state() exposes depth =3D 0 with depth_valid =3D false,
nv50_head_read_hw_mode() in commit "drm/nouveau/dispnv50: read back
hardware mode timings on probe" silently accepts the mode as 8bpc instead
of returning -EINVAL, causing a pixel-format mismatch on inherited state.

gf119_head_state() (for enc > 9) and gb202_head_state() (for enc > 10)
have the same issue.  Setting depth_valid =3D true with depth =3D 0 for
unrecognized encodings in all three (leaving depth_valid =3D false only for
enc =3D=3D 0 in gf119_head_state()) would match nvkm_ior_state_depth().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207185448.1886=
0-1-muniquefeitoz4@gmail.com?part=3D1
