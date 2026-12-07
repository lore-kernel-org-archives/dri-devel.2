Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE5F606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxmFPguo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B28C310E45F;
	Mon,  7 Dec 2026 00:37:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 794E810E45F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 00:37:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5D9A444069;
 Mon,  7 Dec 2026 00:37:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EBE71F00936;
 Mon,  7 Dec 2026 00:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796603849;
 bh=if5PahtE5ci17M6sgJmBCRXdaEKAv1bT5qkucvt6ojQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZxmFPguovfd59kNwV/zqCKbTQ0/Pfu+J71bgbRIdBTjNSfHEb4Bl3MdmKItHt4899
 AwxKHWKs4UqjZtapt1GoBAplaRWpEAVnfseNYj5MZleTHXdWwDQ+P6rsTaCmBR10B6
 FM2RXRyfIgoeophrX9EaDYlXKe3rCmdqN4wZleUHbK9BJWud/E4kLdF1DG4yinreOF
 GDWd/zAniWQeBjGSnNkPmjHdIC/mTm7s2HlvKtUzBReZpP6U4qkowh9AZ9FSxAclei
 x7+RtirVg60u7QJ6fr8Up5Es11LNmklxEk/WDkwprZxWAPaF2VjDKCExF4sHRyFoK0
 LDPMsXIan16Cg==
Message-ID: <sashiko-outbox-253070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261207001617.7384-2-muniquefeitoz4@gmail.com>
References: <20261206223828.18686-1-muniquefeitoz4@gmail.com>
 <20261207001617.7384-1-muniquefeitoz4@gmail.com>
 <20261207001617.7384-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 00:37:28 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau/disp: duplicated PIXEL_DEPTH decoding across head
  and IOR state
--

commit 70b0caeadd55d27b1ce4178b6c06f99d356dc27b
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing readback

This commit adds the NVIF_HEAD_V0_STATE method and nvif_head_state() to
expose head timings, pixel clock, interlaced state, sync polarities, and
pixel depth to the DRM layer, along with a peek mode for
nvif_outp_inherit_*() and a lightweight nvkm_head_func.timing() callback.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c b/drivers/gp=
u/drm/nouveau/nvkm/engine/disp/nv50.c
> index 03a5f88a4b993..0625f2c17f5e8 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> @@ -90,6 +90,24 @@ nv50_pior_power(struct nvkm_ior *pior, bool normal, bo=
ol pu, bool data, bool vsy
>  	nv50_pior_power_wait(device, poff);
>  }
> =20
> +u8
> +nv50_ior_depth(u32 ctrl)
> +{
> +	switch ((ctrl & 0x000f0000) >> 16) {
> +	case 1: return 16;
> +	case 2: return 18;
> +	case 3: return 20;
> +	case 4:
> +	case 5: return 24;
> +	case 6: return 30;
> +	case 7: return 32;
> +	case 8: return 36;
> +	case 9: return 48;
> +	default:
> +		return 0;
> +	}
> +}
> +
>  void
>  nv50_pior_depth(struct nvkm_ior *ior, struct nvkm_ior_state *state, u32 =
ctrl)
>  {

[Severity: Low]
Could this pixel depth decoding be shared instead of duplicated across
four files?

gf119_head_state() repeats this 1..9 to 16..48 bpp switch,
gv100_head_state() repeats the same sequence shifted by 1 (0..8), and
gb202_head_state() repeats gv100_head_state() with cases 9 and 10 added.

Extracting a small shared helper or lookup table in head.h, similar to
nvkm_head_clk_hz(), would avoid the repeated switch boilerplate and keep
the mappings in sync across generations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207001617.7384=
-1-muniquefeitoz4@gmail.com?part=3D1
