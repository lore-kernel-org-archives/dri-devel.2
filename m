Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA2D606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 20:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQj/kKa8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB92810E6F0;
	Mon, 21 Dec 2026 20:14:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2633F10E6F0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 20:14:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 97BAA43A91;
 Mon, 21 Dec 2026 20:14:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6109B1F000D9;
 Mon, 21 Dec 2026 20:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797884061;
 bh=i5A211dAJaAb2hsEVVMoD2AODCJQSAJkQRQcrTCv5Jk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TQj/kKa8riqpBpa7g6Bnu9oJuuSh0LjQE/rSXyRz9TViXXfN6RY8JZ5+24lD3ShSl
 DZRjaznBL9ttZhhnJUkZKtJBFsvcz+Qvp3GXrI2p3BV66hjrta8LvuBldLfxaxditA
 GmJbJhS/DtAh4iXPPotg25xUjAkBCyK2ZHnRGPywYFlJWOMHYcB6MMLLB/vUVxOHGB
 v9BFB5fHu/UZjYptxsvPfZBmFX1LRcXmcLZWX8yuptJN0APvK29aNS1MGNJoEXQnMb
 P+JH9ton2zfcO2W24uNTe5MOmzl1iX9ogyzBzfh9zOoU5PwO/xAcljfZUcFiuzWDrU
 xYh+GTndeXxJg==
Message-ID: <sashiko-outbox-283208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/amdxdna: Use correct dpm_clk_tbl layout on AIE4
To: "David Zhang" <yidong.zhang@amd.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221184744.38017-2-yidong.zhang@amd.com>
References: <yidong.zhang@amd.com>
 <20261221184744.38017-1-yidong.zhang@amd.com>
 <20261221184744.38017-2-yidong.zhang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:14:21 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/amdxdna: undisclosed UAPI clock rename in
  aie4_query_clock_metadata()
--

commit b83cdbcb221299f04c40b6ac5af3dfe90372abb3
Author: Nishad Saraf <nishad.saraf@amd.com>

accel/amdxdna: Use correct dpm_clk_tbl layout on AIE4

This commit swaps the .hclk and .npuclk fields in dpm_clk_tbl[] on AIE4
so that .hclk holds the AIE clock and .npuclk holds the MP-NPU clock,
matching AIE2.

> diff --git a/drivers/accel/amdxdna/aie4_pci.c b/drivers/accel/amdxdna/aie=
4_pci.c
> index 3222cc8b92550..ddf21a68af647 100644
> --- a/drivers/accel/amdxdna/aie4_pci.c
> +++ b/drivers/accel/amdxdna/aie4_pci.c
> @@ -889,9 +889,9 @@ static int aie4_query_clock_metadata(struct amdxdna_c=
lient *client,
> =20
>  	aie_update_counters(ndev);
>  	snprintf(clock->mp_npu_clock.name, sizeof(clock->mp_npu_clock.name),
> -		 "MP-NPU Clock");
> +		 "NPU H Clock");
>  	clock->mp_npu_clock.freq_mhz =3D ndev->aie.npuclk_freq;
> -	snprintf(clock->h_clock.name, sizeof(clock->h_clock.name), "H Clock");
> +	snprintf(clock->h_clock.name, sizeof(clock->h_clock.name), "AIE Clock");
>  	clock->h_clock.freq_mhz =3D ndev->aie.hclk_freq;
> =20
>  	buf_sz =3D min_t(u32, args->buffer_size, sizeof(*clock));

[Severity: Medium]
Should aie4_query_clock_metadata() change the userspace-visible clock name
strings?

The commit message only describes aligning dpm_clk_tbl[] with AIE2 (labeling
.npuclk as MP-NPU clock) and does not mention changing the
DRM_AMDXDNA_QUERY_CLOCK_METADATA output.  Userspace querying clock metadata=
 on
AIE4 will now get "NPU H Clock" in mp_npu_clock and "AIE Clock" in h_clock.

This diverges from aie2_get_clock_metadata() and npu3_set_dpm(), and confli=
cts
with include/uapi/drm/amdxdna_accel.h, which documents mp_npu_clock as MP-N=
PU
clock and h_clock as H clock.  Either drop the rename to match AIE2, or
explain it in the commit message and update the UAPI documentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221184744.3801=
7-2-yidong.zhang@amd.com?part=3D1
