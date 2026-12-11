Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A63F606A338
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ma1m6pRm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86E52112BB1;
	Fri, 11 Dec 2026 07:10:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70D77112BAD;
 Fri, 11 Dec 2026 07:10:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9865862557;
 Fri, 11 Dec 2026 07:10:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 312FB1F00A11;
 Fri, 11 Dec 2026 07:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796973031;
 bh=6W2gVYUWh0ByCtXTCMCASZhE9O6QXScN/IgczpoIdL4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ma1m6pRmJDgDEgZt83IiiXoTcAh199J2QEhQVd4WsFQEYJcyCA0KEJZTcGwABXBHk
 AHYUgDDf0n4g1YeuytODvgZobdVjfJVlauMZIscVAYNMMkMxecXD6p/NzU6cu8wvMQ
 qP09OGTCSY70HK3OLjkEW+jE9la+5mxODMrruiX43YTC1avbTdlc0+23uL6Rnwtnx5
 ZIWbEHhoxnrQTqmRfbHrsY1HuDDeDnErejEv9pHP/hxMneSWrgpGq8YScZPskjyrQ3
 /o0mztq+K25sgUfWj+oUGwD9ReA9pe+LDSfr6ha24MecyMg+2tproyHwgfTV5V4Ti1
 nORmhOGN3mWuA==
Message-ID: <sashiko-outbox-262737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 17/29] drm/xe: Add Kconfig.profile options for BO
 defrag configuration
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-18-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-18-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:10:30 +0000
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
- [Low] drm/xe: __xe_bo_defrag_remove() missing xe_bo_defrag_supported()
  guard
--

commit d81b8224067ed716ab998081a6e472edad325060
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add Kconfig.profile options for BO defrag configuration

This commit adds Kconfig.profile options for the BO defragmentation size
limit and worker intervals, and disables defragmentation when the size
limit is set below 2M.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 9b21ca2b08016..5a38298d00bc7 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -1479,6 +1504,9 @@ static void xe_bo_defrag_remove(struct xe_bo *bo)
>  {
>  	xe_bo_assert_held(bo);
> =20
> +	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
> +		return;
> +
>  	if (list_empty(&bo->defrag_link))
>  		return;

[Severity: Low]
Should this xe_bo_defrag_supported() guard also be in
__xe_bo_defrag_remove()?

xe_ttm_bo_destroy() calls __xe_bo_defrag_remove() directly on every BO
destruction, unconditionally taking the device-global xe->mem.defrag.lock
even when defrag is compiled out (XE_BO_DEFRAG_SIZE_LIMIT < 2M) or
unsupported on VF CCS platforms.

Similarly, xe_bo_defrag_kick(), xe_bo_defrag_suspend(),
xe_bo_defrag_resume(), and xe_bo_defrag_fini() lack early
xe_bo_defrag_supported() checks and still acquire xe->mem.defrag.lock or
flush workqueues on PM and teardown paths when defrag is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D17
