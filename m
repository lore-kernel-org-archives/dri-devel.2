Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9A8606A33F
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6VZbWJ4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFA5B11316F;
	Fri, 11 Dec 2026 02:23:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFB5C11316F;
 Fri, 11 Dec 2026 02:23:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8FEA84049C;
 Fri, 11 Dec 2026 02:23:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56E5B1F0092B;
 Fri, 11 Dec 2026 02:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955831;
 bh=eo1tGe/AMcl+DXTraMIWaH+Y2MWP8uB3apL005KSdno=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=L6VZbWJ4texNOra6eaHRFNDrpWQS8pmXJm/8WF5GYh9ACDAscyXq1msgEOrHIjAV7
 7Y8za/qThXItrzgAH2DTVdlzRlg/qtKVh/m3HIfyR61rBa044VerhmiI3T/YB8gGQz
 6ObjZoIL9huswrdyDG7Ivv3WFTZI18Rly2ZpzhVsqnpzZYvCxjDScOw7bzokRDFZ3r
 KQ9yXC0Vxhs5J1rY5xa1+7Z3T8zejBxupr+k64vocmgNAhDWO2VM9mcSLVK1JErGru
 0o+01B2i4arGSP/QNy0UGmlgwDBrhrZBlstqS/Ruc3o11CODnVMMVq+46oIQP5oc52
 QMRlJGelfwTuQ==
Message-ID: <sashiko-outbox-262368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 30/30] drm/xe: Make BO defrag tunables configurable
 via sysfs
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-31-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-31-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:23:50 +0000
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
- [Medium] drm/xe: xe_bo_defrag_worker() ignores mode and suspend inside
  per-BO loop
--

commit b44991598535899ca2206ee0ecdc803b7275c1eb
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Make BO defrag tunables configurable via sysfs

This commit exposes runtime sysfs tunables for BO defragmentation mode,
per-run size limit, and worker intervals, and reports those values in the
bo_defrag debugfs file.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 1d632e3e8f82c..396e764438c18 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -2751,7 +2899,7 @@ static void xe_bo_defrag_worker(struct work_struct =
*w)
>  	 * active work make progress; any remaining work is handled by a
>  	 * follow-up run scheduled below.
>  	 */
> -	while (defrag_bytes < XE_BO_DEFRAG_SIZE_LIMIT) {
> +	while (defrag_bytes < size_limit) {
>  		struct xe_bo *first, *bo;
>  		u64 consumed =3D 0;
>  		bool needs_more =3D false;
> @@ -2762,7 +2910,8 @@ static void xe_bo_defrag_worker(struct work_struct =
*w)
> =20
>  			/* Progress, reset interval */
>  			if (defrag_bytes)
> -				xe->mem.defrag.interval_ms =3D XE_BO_DEFRAG_INTERVAL_MS;
> +				xe->mem.defrag.interval_ms =3D
> +					xe->mem.defrag.interval_default_ms;
> =20
>  			do {
>  				first =3D list_first_entry_or_null(&xe->mem.defrag.list,

[Severity: Medium]
Should xe_bo_defrag_worker() check mem.defrag.mode and mem.defrag.suspended
on each iteration of the budget loop?

Both xe_bo_defrag_set_mode() (leaving XE_BO_DEFRAG_MODE_ON) and
xe_bo_defrag_suspend() block in cancel_delayed_work_sync().  Because the
loop never checks those flags, the worker keeps dequeuing BOs up to
size_limit (now up to 1 GiB) with __GFP_RETRY_MAYFAIL 2 MiB allocations.

Breaking out under the existing xe->mem.defrag.lock critical section when
mem.defrag.suspended is set or mem.defrag.mode !=3D XE_BO_DEFRAG_MODE_ON
would let the worker exit after the current BO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D30
