Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC18606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cv7O8gjO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA57F10E7C9;
	Tue, 29 Dec 2026 07:17:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBB8C10E7C9
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:17:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7244540F31;
 Tue, 29 Dec 2026 07:17:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4323E1F000D9;
 Tue, 29 Dec 2026 07:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798528673;
 bh=pPOTX8oxw45I1BpexjAI9YbgUlZoihofwkU8jJPgcFs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cv7O8gjOdYRPFaysp8ycGRyDtJR/hmwxnIWqbux+aHUm6Wp0Z8M5j3MdNuG7B9sfr
 09CLswWq3fHRacdP22CiEK3yDDwbPD8Iqu/4CZXwOO9SBLlxSGmJhoPfP6gDXmZjht
 7Y3c9iHi1zHnWp3uEozIxIUOzh7z23ef8HgkCUXOidsj4Z2kMa8cAd3kMf/FNpQUXm
 +fTJ6P1uMFJr6V68F9D0a0HEVEVKckFgeVOhDB/Bpb29JhG4FVUdC4hGtzfJBSzkid
 lwWmmbJwbFCiaFTRbs+B6lMiO7E2VtmwDr6J+dcj39l4Sg/L1FOkjeGY9ctyTjaJ+g
 /y5K+kEuPw20w==
Message-ID: <sashiko-outbox-291240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/fourcc: Add Rockchip RFBC format modifier
To: "Chaoyi Chen" <kernel@airkyi.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vop-rfbc-v1-1-ac9acbfbecc5@rock-chips.com>
References: <20261229-vop-rfbc-v1-0-ac9acbfbecc5@rock-chips.com>
 <20261229-vop-rfbc-v1-1-ac9acbfbecc5@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 07:17:52 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/fourcc: undocumented magic bitfield in
  DRM_FORMAT_MOD_ROCKCHIP_RFBC
- [Low] drm/fourcc: missing layout, alignment, and pitch spec for RFBC
  modifier
- [Low] drm/fourcc: RFBC comment misstates 4:4:4 subsampling as 4:2:4
--

commit e64d6341dce15caca42553dca1468b322670d28d
Author: Chaoyi Chen <chaoyi.chen@rock-chips.com>

drm/fourcc: Add Rockchip RFBC format modifier

This commit adds the Rockchip vendor ID and the
DRM_FORMAT_MOD_ROCKCHIP_RFBC format modifier to drm_fourcc.h for
exchanging Rockchip Framebuffer Compression buffers between video
decoders and display controllers.

> diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fourcc.h
> index 2c9f56df64c0b..2eecb219a5d4a 100644
> --- a/include/uapi/drm/drm_fourcc.h
> +++ b/include/uapi/drm/drm_fourcc.h

[ ... ]

> @@ -2028,6 +2029,29 @@ drm_fourcc_canonicalize_nvidia_format_mod(__u64 mo=
difier)
>  #define AMD_FMT_MOD_CLEAR(field) \
>  	(~((__u64)AMD_FMT_MOD_##field##_MASK << AMD_FMT_MOD_##field##_SHIFT))
> =20
> +/*
> + * Rockchip Framebuffer Compression (RFBC) modifiers
> + *
> + * Rockchip uses a proprietary image compression format for hardware
> + * video decoders and display controllers.
> + *
> + * It reduces memory bandwidth while writing and reading frames in memor=
y.
> + *
> + * The underlying storage is 3 components, 8-bit or 10-bit per component=
 YCbCr
> + * 4:2:0, 4:2:2 or 4:2:4, single plane:
> + * - DRM_FORMAT_YUV420_8BIT
> + * - DRM_FORMAT_YUV420_10BIT
> + * - DRM_FORMAT_YUYV
> + * - DRM_FORMAT_Y210
> + * - DRM_FORMAT_VUY888
> + * - DRM_FORMAT_VUY101010

[Severity: Low]
Should "4:2:4" be "4:4:4"?  DRM_FORMAT_VUY888 and DRM_FORMAT_VUY101010
are non-subsampled 4:4:4 formats (hsub =3D 1, vsub =3D 1 in drm_fourcc.c).

> + *
> + * Data is compressed in 64x4 pixel superblocks.
> + *
> + */

[Severity: Low]
Does this comment document enough of the RFBC memory layout for
interoperable buffer exchange?

drm_fourcc.h is the authoritative layout specification for modifiers,
but this omits how the header and compressed payload are arranged in
plane 0 (header size per superblock, payload offset and alignment,
sparse vs dense storage), required dimension and address alignments, and
the expected pitches[0] and offsets[0] values in drm_mode_fb_cmd2.

Documenting pitches[0] is especially important because
framebuffer_check() enforces pitches[0] >=3D width * cpp for
DRM_FORMAT_YUYV, DRM_FORMAT_VUY888, and DRM_FORMAT_Y210, while skipping
that check for DRM_FORMAT_YUV420_8BIT, DRM_FORMAT_YUV420_10BIT, and
DRM_FORMAT_VUY101010 (which have cpp =3D=3D 0).

> +#define DRM_FORMAT_MOD_ROCKCHIP_RFBC \
> +	fourcc_mod_code(ROCKCHIP, (1ULL << 52) | 0x1)

[Severity: Medium]
Should the bit layout of (1ULL << 52) | 0x1 be defined with named
constants and field masks rather than magic values?

This freezes the UAPI value 0x0d10000000000001ULL under a generic
parameterless macro name with no documented category bits, option masks,
or reserved-bit rules.  Rockchip decoder hardware already exposes
multiple non-linear and FBC modes (such as tiling and sparse mode in
rkvdec-vdpu383-regs.h), so binding the bare DRM_FORMAT_MOD_ROCKCHIP_RFBC
name prevents turning it into a parameterized macro later without
breaking UAPI source compatibility and leaves future modifiers without a
defined bitfield partition.

Either define and document the Rockchip modifier bitfield layout
(category, block-size/option constants, and zero-reserved bits) or use a
sequential modifier value with the specific variant in the macro name.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vop-rfbc-v=
1-0-ac9acbfbecc5@rock-chips.com?part=3D1
