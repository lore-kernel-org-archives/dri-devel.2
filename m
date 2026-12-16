Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053BA606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOZVPW9s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6944B10E172;
	Wed, 16 Dec 2026 06:07:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8020A10E172;
 Wed, 16 Dec 2026 06:07:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 958DD601D4;
 Wed, 16 Dec 2026 06:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321721F00936;
 Wed, 16 Dec 2026 06:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797401272;
 bh=5ab4CH+5AzVgRlAe1it1JZ2qm8S3r0x4CXjYkqda4Jg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eOZVPW9s04K0biT9GrH0bAcXv1DA9LL+/V443z149++c5y1DuFXd6uGxehRfbjGuh
 gOC+TSOCmkL2zsLaK7zQVy8yhJlAc5eecrrYTFGUtWWwEtmV6yPE7cypXe5CIKsWl1
 wZ9pja8lTrk3RuK98AWXKL5+rUCV7PRTlWeLAYloh1FvqimqBOwDTZ0OjxbZhSKJMW
 SXCBUNgsjH13JMFCaAIfEfMIvDh7Ql8/5UvJoHqF9jzZQ9qoWjkjGxCSO3jKsbp8VQ
 M352/mN90qSLD1u6jEExX7DHkN5nkZXrMqHvTsUxvjsS5pUfcD19SkW0xhv3HseBh8
 KiNRIAJ+2/AZA==
Message-ID: <sashiko-outbox-272251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 17/29] drm/xe: Add Kconfig.profile options for BO
 defrag configuration
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-18-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-18-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:07:51 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: __xe_bo_defrag_remove() and defrag PM helpers lack
  supported guard
--

commit 2085e203665fdca3417f4a79e465a628ad4bc7c4
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add Kconfig.profile options for BO defrag configuration

This commit exposes Kconfig.profile options for the BO defragmentation size
limit and worker intervals, and disables defragmentation when the size limit
is configured below 2M.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 85e7aa8c00a2a..21cf80a1a19e7 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1491,6 +1516,9 @@ static void xe_bo_defrag_remove(struct xe_bo *bo)
>  {
>  	xe_bo_assert_held(bo);
> =20
> +	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
> +		return;
> +
>  	if (list_empty(&bo->defrag_link))
>  		return;

[Severity: Low]
Should the xe_bo_defrag_supported() guard live in __xe_bo_defrag_remove()
instead of only xe_bo_defrag_remove()?

xe_ttm_bo_destroy() calls __xe_bo_defrag_remove() directly, so every BO
destruction still acquires the device-global xe->mem.defrag.lock spinlock
even when defragmentation is disabled at compile time or unsupported on VF
CCS platforms.  Because no BO is ever added to xe->mem.defrag.list when
xe_bo_defrag_supported() is false, guarding __xe_bo_defrag_remove() avoids
that spinlock acquisition on every BO free.

Similarly, xe_bo_defrag_kick(), xe_bo_defrag_suspend(),
xe_bo_defrag_resume(), and xe_bo_defrag_fini() lack early
xe_bo_defrag_supported() guards and still acquire xe->mem.defrag.lock or
execute workqueue barriers when defragmentation is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D17
