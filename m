Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A057D606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFiHEGYt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F1F310E166;
	Wed, 16 Dec 2026 05:59:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B10D611205F;
 Wed, 16 Dec 2026 05:58:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6694143315;
 Wed, 16 Dec 2026 05:58:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3C51F00936;
 Wed, 16 Dec 2026 05:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797400735;
 bh=vb6BdpaqgQAeNgZOmNEW5Z1WfmUldRHhrJdwvglx5uw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZFiHEGYt60HyHPHa+wj34oB74By98FeFC4gvpue/npH+gY4wDW0NIBTWB23Kp7/8G
 owtI1RDG7CGfOz1HWpIKo4SABwrbufz/nvNMshbUVuathM7JNzmcKuwRryiQ8IuNyB
 gVlbAy6uuKu+q8ZoD9EmS9h7ODGmVaQJnVB3jFoTpYAincmU00MTk7jFGCB0YJzBNv
 YN94EQ/UXHfh/xzLCnocD93x4zhZSWFzseCaJhHePCZ3FP4j47pv/idu666p08wChz
 j3WBYB7qamtaW+WpFUJWPZOIepLAGy7yJxXaiYi0kigy92TuCpxRZr7h35ySGNlE20
 B1xtJRDxZLhJg==
Message-ID: <sashiko-outbox-272227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 16/29] drm/xe: Add defrag GT stats
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261216054429.1443990-17-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
 <20261216054429.1443990-17-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:58:54 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: defrag_mb_moved MiB unit contradicts KiB doc in
  xe_gt_stats.c
--

commit 603cc80dca1a50110bfe35e1cc8f3fc109975445
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add defrag GT stats

This commit adds five root-GT debugfs statistics counters to track page
defragmentation worker activity, including defrag_mb_moved for the amount
of backing memory re-allocated in MiB.

> diff --git a/drivers/gpu/drm/xe/xe_gt_stats.c b/drivers/gpu/drm/xe/xe_gt_=
stats.c
> index 2a40924660eea..5ab0a9fa09dc7 100644
> --- a/drivers/gpu/drm/xe/xe_gt_stats.c
> +++ b/drivers/gpu/drm/xe/xe_gt_stats.c
> @@ -161,6 +161,11 @@ static const char *const stat_description[__XE_GT_ST=
ATS_NUM_IDS] =3D {
>  	DEF_STAT_STR(PRL_2M_ENTRY_COUNT, "prl_2m_entry_count"),
>  	DEF_STAT_STR(PRL_ISSUED_COUNT, "prl_issued_count"),
>  	DEF_STAT_STR(PRL_ABORTED_COUNT, "prl_aborted_count"),
> +	DEF_STAT_STR(DEFRAG_ADDED_COUNT, "defrag_added_count"),
> +	DEF_STAT_STR(DEFRAG_SUCCESS_COUNT, "defrag_success_count"),
> +	DEF_STAT_STR(DEFRAG_PARTIAL_SUCCESS_COUNT, "defrag_partial_success_coun=
t"),
> +	DEF_STAT_STR(DEFRAG_FAILED_COUNT, "defrag_failed_count"),
> +	DEF_STAT_STR(DEFRAG_MB_MOVED, "defrag_mb_moved"),
>  };

[Severity: Low]
Should defrag_mb_moved report KiB like the other data volume counters, or
should DOC: Xe GT Statistics in this file be updated?

DOC: Xe GT Statistics states that data volume counters use KiB, and all
existing data volume counters use the _kb suffix.  Because
Documentation/gpu/xe/xe_gt_stats.rst renders that overview directly above
enum xe_gt_stats_id, the MiB description for XE_GT_STATS_ID_DEFRAG_MB_MOVED
contradicts it on the same page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054429.1443=
990-1-matthew.brost@intel.com?part=3D16
