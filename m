Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFCA606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 03:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldIgUNKI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8177510E11D;
	Thu, 31 Dec 2026 03:19:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F01D10E11D
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 03:19:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E964A43E6B;
 Thu, 31 Dec 2026 03:19:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9DA71F000DA;
 Thu, 31 Dec 2026 03:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798687141;
 bh=OOTpIj2LQjn+fy0dcb3UFSvdpG6YrK9Xh/ar+sjaTek=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ldIgUNKIcbPU4dog1MRl5z5PQYEexUVk0Gi0bmMoS5R77bayC3kVJ+D5yoMsUS9Aw
 pygK8y2FJYCW1yMZwZ+B7x9jzdmyUfXhyBXedUUraHHt+omsyE12UJkcx0GhA+WMpp
 YzzbbwfoyYJ2tKxkhm29+GIxWdmVTklln1/DO6dNFGxaYCHKGEo+ugP2r396DNaTdM
 reCkXU5IHuhHnOIlTbB/MQctQSlH6Y9XQom/cubnL8YPDQ7vK8AYHXWWQnvnSOZrfx
 S7x/3FEG8pYxj1aWyD+fFr/LAGxFosonC4U28WgmV/KA9M0j12BYuv59y7z9txpY8C
 eECE8L0/8PNAQ==
Message-ID: <sashiko-outbox-293523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau/disp: use trained link config for DP SST
 watermarks
To: liupeng <liupeng01@kylinos.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231030750.17890-1-liupeng01@kylinos.cn>
References: <20261231030750.17890-1-liupeng01@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 03:19:01 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: nv50_sor_dp_watermark_sst() zero check bypassed
  on failed train
--

commit 3cf3471a090b82acd3a732f026e1685590471d45
Author: liupeng <liupeng01@kylinos.cn>

drm/nouveau/disp: use trained link config for DP SST watermarks

This commit updates nv50_sor_dp_watermark_sst() to compute DP SST
watermarks and blanking symbols from the trained link configuration in
outp->dp.lt rather than the sink's advertised maximums, and adds an
early return if link_bw or link_nr is zero.

> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/no=
uveau/dispnv50/disp.c
> index 9966c02ffeccb..c4f7d62869911 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
> @@ -1618,8 +1618,10 @@ static bool
>  nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
>  			  struct nv50_head *head, struct nv50_head_atom *asyh)
>  {
> +	const u32 link_bw =3D outp->dp.lt.bw;
> +	const u32 link_nr =3D outp->dp.lt.nr;
>  	bool enhancedFraming =3D outp->dp.dpcd[DP_MAX_LANE_COUNT] & DP_ENHANCED=
_FRAME_CAP;
> -	u64 minRate =3D outp->dp.link_bw * 1000;
> +	u64 minRate =3D (u64)link_bw * 1000;

[ ... ]

> @@ -1645,22 +1647,23 @@ nv50_sor_dp_watermark_sst(struct nouveau_encoder =
*outp,
>  	u64 NumBlankingLinkClocks;
>  	u32 MinHBlank;
> =20
> +	if (!link_bw || !link_nr)
> +		return false;

[Severity: Medium]
Does this guard catch failed link training from nouveau_dp_train()?

nv50_sor_atomic_enable() ignores the return value of nouveau_dp_train()
and calls nv50_sor_dp_watermark_sst() unconditionally.  In
nouveau_dp_train(), outp->dp.lt.nr and outp->dp.lt.bw are written
before each attempt and left set if all attempts fail:

drivers/gpu/drm/nouveau/nouveau_dp.c:nouveau_dp_train() {
    ...
	for (int nr =3D outp->dp.link_nr; nr; nr >>=3D 1) {
		for (int rate =3D 0; rate < outp->dp.rate_nr; rate++) {
			if (outp->dp.rate[rate].rate * nr >=3D min_rate) {
				outp->dp.lt.nr =3D nr;
				outp->dp.lt.bw =3D outp->dp.rate[rate].rate;
				outp->dp.lt.mst =3D mst;
				if (nouveau_dp_train_link(outp, false))
					goto done;
			}
		}
	}

	ret =3D false;
    ...
}

When training fails after trying at least one candidate (for example
with an unplugged sink or a bad cable), both fields keep the last
failed configuration.  This check is bypassed, so watermarks for that
failed link are still submitted to GSP-RM via nvif_outp_dp_sst().

Clearing outp->dp.lt.nr and outp->dp.lt.bw on failure in
nouveau_dp_train(), or skipping nv50_sor_dp_watermark_sst() when
nouveau_dp_train() returns false, would avoid configuring an untrained
link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231030750.1789=
0-1-liupeng01@kylinos.cn?part=3D1
