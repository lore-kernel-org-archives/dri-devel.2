Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3AD606A687
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z93Cwwpd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C32E10FC92;
	Tue,  8 Dec 2026 16:04:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C478710FC92
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:04:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 94F8643BCA;
 Tue,  8 Dec 2026 16:04:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 677ED1F0092B;
 Tue,  8 Dec 2026 16:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796745886;
 bh=8RMbN/dQq3VU8l2nD4ClqDkIrT22MhqpEyj1rJzObG0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Z93CwwpdR45cRtQV9o3enmejDjsAYaBl4nCUeQAv1yjy+njeLNBk6ZMkTrZeZsnd7
 9/l+twA2fPvZMKzYXvQogXF+LEW2IWnGl1oHS1uTqnFbov9EaLVlUwAMricQwc3FMn
 j5cXbLhVPeV6wj45ZL/0CGOhES4k30QNPZZWuM/NTjr6dpumGNUZicgvrumlXLqMG5
 A+mvwD1F2GT5y3vmYMkoJp2EJdqX8CgK+4a7JSCS0lB7w0Nr4EglUuybNqMyrmVGLR
 /3IqQMODjAfrNkmJdKQv/3dJ3mfnQZv9L4+wcxkThho1blAAoKPCW5UMm1eeoZkbWc
 J6HGHqz6+J3rg==
Message-ID: <sashiko-outbox-256984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/sti: guard against zero sizes in HQVDP scaling check
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206031426.18-1-shxzhaosr@163.com>
References: <20261206031426.18-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:04:46 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/sti: 32-bit overflow still divides by zero in
  sti_hqvdp_check_hw_scaling()
--

commit d18217fb53c441a40688bc1fa62ecd97f781e3a6
Author: Shirong Zhao <shxzhaosr@163.com>

drm/sti: guard against zero sizes in HQVDP scaling check

This commit adds zero and minimum-clock guards to
sti_hqvdp_check_hw_scaling() before dividing by
max(src_w, dst_w) * mode->clock / 1000 and dst_h.

> diff --git a/drivers/gpu/drm/sti/sti_hqvdp.c b/drivers/gpu/drm/sti/sti_hq=
vdp.c
> index 360d213f2094f..ad07ad06b06e5 100644
> --- a/drivers/gpu/drm/sti/sti_hqvdp.c
> +++ b/drivers/gpu/drm/sti/sti_hqvdp.c
> @@ -741,8 +741,12 @@ static bool sti_hqvdp_check_hw_scaling(struct sti_hq=
vdp *hqvdp,
>  	unsigned int inv_zy;
> =20
>  	lfw =3D mode->htotal * (clk_get_rate(hqvdp->clk) / 1000000);
> +	if (!max(src_w, dst_w) || mode->clock < 1000)
> +		return false;
>  	lfw /=3D max(src_w, dst_w) * mode->clock / 1000;

[Severity: High]
Can max(src_w, dst_w) * mode->clock still overflow 32-bit signed int and
divide lfw by zero?

Because * and / are left-associative and src_w, dst_w, and mode->clock are
all int, the product is evaluated in 32-bit signed arithmetic before / 1000.
Any overflow wrapping into (-1000, 1000) yields a zero divisor and still
triggers a kernel divide-by-zero oops.

sti_hqvdp_atomic_check() calls this helper before checking MAX_WIDTH, and
drm_atomic_plane_check() allows crtc_w up to INT_MAX.  On a 1080p60 mode
(148500 kHz), passing crtc_x =3D -0x40000000 and crtc_w =3D 0x40000000 pass=
es
both guards, wraps 0x40000000 * 148500 to 0, and divides lfw by zero.

Even within hardware limits (MAX_WIDTH =3D 8191, clocks up to 300 MHz), the
product can wrap negative and convert to a large unsigned long divisor,
forcing lfw to 0 and falsely rejecting valid scaling.

The mode->clock < 1000 check is also overly strict: since multiplication
happens before / 1000, sub-1MHz pixel clocks only produce a zero divisor
when max(src_w, dst_w) * mode->clock < 1000.

Computing the divisor in 64-bit unsigned arithmetic with
div_u64(mul_u32_u32(max(src_w, dst_w), mode->clock), 1000), checking it for
zero, and using div64_u64() alongside validating dimensions first would
handle both the overflow and all zero-divisor cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206031426.18-1=
-shxzhaosr@163.com?part=3D1
