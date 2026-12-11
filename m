Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6246606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBRCaFHA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F43211316B;
	Fri, 11 Dec 2026 02:15:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A507113164;
 Fri, 11 Dec 2026 02:15:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6CDD84052B;
 Fri, 11 Dec 2026 02:15:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32C671F0092B;
 Fri, 11 Dec 2026 02:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955311;
 bh=7YaISChzHl4Te5LBwZn0brlMzS/EVOyTxZvEt16+cAU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GBRCaFHA9M9NysP/UkYz59qLegYGaVEPlYDg34BumbaKG6zCWEY27iR+xRFXcBjF9
 QctBpUZU4/GZ33ES08KdtuipZ84/WOei0kJ+v0lZxNjLAN8av0mJSLBi/pahYYWHwM
 4++OmfJfT56H6/ZwcZm1VZCbgM6z5iaBgbAf92THhTCbo5WBR4rsSYmkmd+ERteV6b
 pRWqtVXzSw+Rkv6tzZ0p04Hpjg3q+11uWVHQLMTJK4MjseUizv+8m2YG+ZRA9uN4NL
 cVUPpPEchP3QHcKthyHG/QLZjLkcOOJiM6SRW6Uzc2f4nZ4G417YgIEZpWzNldf1aR
 JVjtQxXYuTDtA==
Message-ID: <sashiko-outbox-262351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 17/30] drm/xe: Add Kconfig.profile options for BO
 defrag configuration
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-18-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-18-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:15:10 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/xe: XE_BO_DEFRAG_SIZE_LIMIT comment contradicts < 2M disable
  behavior
- [Low] drm/xe: __xe_bo_defrag_remove() missing xe_bo_defrag_supported()
  guard
--

commit dd45c9d7d72aacb722ca81b3f13b6be940bb6fbb
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add Kconfig.profile options for BO defrag configuration

This commit adds Kconfig.profile options for the BO defragmentation size
limit and worker intervals, and disables defragmentation when the size
limit is below 2M.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 434167275f169..4f7f81ff3997d 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -61,17 +61,34 @@
>   * Only pages a move truly reallocates are charged; pages harvested from=
 the old
>   * backing are free, so an object larger than the budget is upgraded in
>   * budget-sized slices across runs.
> + *
> + * Set to 0 to disable defrag completely, otherwise must be 2M aligned.
>   */
> +#ifdef CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT
> +#define XE_BO_DEFRAG_SIZE_LIMIT			CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT
> +#else
>  #define XE_BO_DEFRAG_SIZE_LIMIT			SZ_32M
> +#endif
> +
> +/* Defrag is compiled in only with a size limit of at least 2M. */
> +#define XE_BO_DEFRAG_ENABLED		(XE_BO_DEFRAG_SIZE_LIMIT >=3D SZ_2M)

[Severity: Low]
Does this comment contradict the behavior right below it?

XE_BO_DEFRAG_ENABLED disables defrag for any value below SZ_2M, and
xe_bo_defrag_init_early() only enforces 2M alignment when it is true, so
values between 1 and SZ_2M - 1 also disable defrag rather than requiring
2M alignment.

[ ... ]

> @@ -1454,6 +1479,9 @@ static void xe_bo_defrag_remove(struct xe_bo *bo)
>  {
>  	xe_bo_assert_held(bo);
> =20
> +	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
> +		return;
> +
>  	if (list_empty(&bo->defrag_link))
>  		return;

[Severity: Low]
Should this xe_bo_defrag_supported() check also be in
__xe_bo_defrag_remove()?  xe_ttm_bo_destroy() calls
__xe_bo_defrag_remove() directly, so when defrag is disabled every BO
destruction still takes the device-global xe->mem.defrag.lock spinlock.

Similarly, xe_bo_defrag_kick(), xe_bo_defrag_suspend(),
xe_bo_defrag_resume(), and xe_bo_defrag_fini() still take
xe->mem.defrag.lock or flush work even when xe_bo_defrag_supported() is
false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D17
