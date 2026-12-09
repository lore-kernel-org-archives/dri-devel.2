Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EEC606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 01:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3BAOCCk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E093010E3BB;
	Wed,  9 Dec 2026 01:26:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6191610E3BB
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 01:26:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 32BB2611B9;
 Wed,  9 Dec 2026 01:26:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE8B61F0092B;
 Wed,  9 Dec 2026 01:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796779590;
 bh=U8bWrD9hXzHmxwuV0EuYSwINIfc84egq58aVVd716vk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=c3BAOCCk864LeIxo+GdVngapRfviEzN/8/iZcfwyklsVmrwTqd2zSg8LrGxt5m/Ya
 NBzmLnSwRWDf3qSW/Hxbeu8pTM2vJ8u6YzThF8h93yClgwyt8CLffX1JfUOlNRlntJ
 EknWtESX7ztt0ZgUGiTAJK0cJtojoJh2l8EHLrnlji2KbPiM6OfCeqepxPZUU69jmZ
 Mh+iZvQj9DnJavooGvCXLo7awWho4tzIahXMhpUwpOTqdOKCamInbGk9bXlHVkQN5A
 1KNqal4FE3FX3PElfe4i5fDCuSpcLoUJrIadaHUq1NkdLDVIwxc8mlPyL2Cise+OOY
 4MLF6twlQV2vg==
Message-ID: <sashiko-outbox-257801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/sti: avoid overflow and divide-by-zero in HQVDP
 scaling
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209010924.24-1-shxzhaosr@163.com>
References: <20261209010924.24-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 01:26:30 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/sti: inverted zero width_load check in
  sti_hqvdp_check_hw_scaling()
--

commit 161352148e9a4c0bc429826fec87efd9414a4388
Author: Shirong Zhao <shxzhaosr@163.com>

drm/sti: avoid overflow and divide-by-zero in HQVDP scaling

This commit rejects non-positive scaling dimensions in
sti_hqvdp_check_hw_scaling(), computes the horizontal width load in
64-bit arithmetic, and rewrites the scaling check as a multiplication
to avoid 32-bit overflow and divide-by-zero.

> diff --git a/drivers/gpu/drm/sti/sti_hqvdp.c b/drivers/gpu/drm/sti/sti_hq=
vdp.c
> index 360d213f2094f..8d9d9e7a0a860 100644
> --- a/drivers/gpu/drm/sti/sti_hqvdp.c
> +++ b/drivers/gpu/drm/sti/sti_hqvdp.c

[ ... ]

> @@ -737,15 +738,25 @@ static bool sti_hqvdp_check_hw_scaling(struct sti_h=
qvdp *hqvdp,
>  				       int src_w, int src_h,
>  				       int dst_w, int dst_h)
>  {
> -	unsigned long lfw;
> +	u64 budget, width_load;
>  	unsigned int inv_zy;
> =20
> -	lfw =3D mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
> -	lfw /=3D max(src_w, dst_w) * mode->clock / 1000;
> +	if (src_w <=3D 0 || dst_w <=3D 0 || dst_h <=3D 0)
> +		return false;
> +
> +	/*
> +	 * Compute in 64 bits: the product can exceed INT_MAX for a huge
> +	 * crtc_w, and a zero result means there is no scaling budget.
> +	 */
> +	width_load =3D div_u64(mul_u32_u32(max(src_w, dst_w), mode->clock), 100=
0);
> +	if (!width_load)
> +		return false;

[Severity: Low]
Is the !width_load check inverted?  In the formula above
sti_hqvdp_check_hw_scaling(), width_load is the denominator
(MaxNbCycles * Cp), not the scaling budget, so a zero result means a
tiny horizontal load rather than no scaling budget.

For a low-clock mode where max(src_w, dst_w) * mode->clock < 1000 (for
example, src_w =3D dst_w =3D 48 and mode->clock =3D 20 kHz), width_load
truncates to zero and rejects the commit with -EINVAL while a faster
21 kHz mode passes.

Keeping width_load in kHz via mul_u32_u32(max(src_w, dst_w), mode->clock)
and comparing against (u64)mode->htotal * (clk_get_rate(hqvdp->clk) / 1000)
avoids truncation to zero and removes the need for the !width_load check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209010924.24-1=
-shxzhaosr@163.com?part=3D1
