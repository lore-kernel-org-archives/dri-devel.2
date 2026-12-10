Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30391606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBaZgHsX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 910411128BD;
	Thu, 10 Dec 2026 08:44:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66F8E1128B8;
 Thu, 10 Dec 2026 08:43:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0860243382;
 Thu, 10 Dec 2026 08:43:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBFE41F00A11;
 Thu, 10 Dec 2026 08:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796892237;
 bh=HJu0Cxb2D/ppenPoOlj5/LEMwdFPbZBUCG0jKYK0jxs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nBaZgHsXH0yV/CciNazuidYwMkYwLwNtEKv23Jg/573HH0Gp9yDU01Gd2NfWmJE1N
 khqpCesG+F5NtmCTXQiacfSNAFqV7d6atGE4UeL6nLa7V8Qhm0kIwIGjC+/IWscw53
 JR0fnX+4AnEJvAMCJhz/cIc+i0/fYMhibw3W8VE3gTxq7KcwsiQNYHabn8mF9g+4Db
 C2yqI2rFat0h5sJUjDOMJOkysfs033H2VzHoBkza2Ln6FHYTG/IBh1rKvVS6i9ev+N
 +gtDnBV9lTOdT0FVSY62QXeXlXYr5bunxqiTnf6zhw0MjC87pssJdFLlauGFF5IV7y
 azxwtjS8a+Igw==
Message-ID: <sashiko-outbox-260557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/13] drm/dp: Add a helper for the DP BW margin
 overhead
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-11-3565f5ad9bf3@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-11-3565f5ad9bf3@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:43:57 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/dp: wrong DRM_DP_OVERHEAD_* flag names in
  drm_dp_bw_margin_overhead() doc
--

commit 48ba92cea6f04778fa699a3e95f89a66ab1b4db5
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/dp: Add a helper for the DP BW margin overhead

This commit splits the SSC/REF_CLK and FEC margin overhead calculation out
of drm_dp_bw_overhead() into a new exported helper,
drm_dp_bw_margin_overhead().

> diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/di=
splay/drm_dp_helper.c
> index 2b6ce05556b0d..8dc873fa643e8 100644
> --- a/drivers/gpu/drm/display/drm_dp_helper.c
> +++ b/drivers/gpu/drm/display/drm_dp_helper.c
> @@ -4773,45 +4773,23 @@ int drm_dp_link_symbol_cycles(int lane_count, int=
 pixels, int dsc_slice_count,
>  EXPORT_SYMBOL(drm_dp_link_symbol_cycles);
> =20
>  /**
> - * drm_dp_bw_overhead - Calculate the BW overhead of a DP link stream
> - * @lane_count: DP link lane count
> - * @hactive: pixel count of the active period in one scanline of the str=
eam
> - * @dsc_slice_count: number of slices for DSC or '0' for non-DSC
> - * @bpp_x16: bits per pixel in .4 binary fixed point
> + * drm_dp_bw_margin_overhead - Calculate the margin BW overhead of a DP =
link stream
>   * @flags: DRM_DP_OVERHEAD_x flags
>   *
> - * Calculate the BW allocation overhead of a DP link stream, depending
> - * on the link's
> - * - @lane_count
> - * - SST/MST mode (@flags / %DRM_DP_OVERHEAD_MST)
> - * - symbol size (@flags / %DRM_DP_OVERHEAD_UHBR)
> + * Calculate the part of the BW allocation overhead of a DP link stream =
which
> + * only depends on the link's
>   * - FEC mode (@flags / %DRM_DP_OVERHEAD_FEC)
>   * - SSC/REF_CLK mode (@flags / %DRM_DP_OVERHEAD_SSC_REF_CLK)

[Severity: Low]
Should these flag names use the DRM_DP_BW_OVERHEAD_ prefix instead of
DRM_DP_OVERHEAD_?  The macros defined in include/drm/display/drm_dp_helper.h
and checked in drm_dp_bw_margin_overhead() are DRM_DP_BW_OVERHEAD_FEC and
DRM_DP_BW_OVERHEAD_SSC_REF_CLK, so the doc names nonexistent flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vlk-64036-=
dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com?part=3D11
