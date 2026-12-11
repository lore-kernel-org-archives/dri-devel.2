Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A84606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/f5Z8bq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 440ED10EDF2;
	Fri, 11 Dec 2026 02:08:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76F1710EDF2;
 Fri, 11 Dec 2026 02:08:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2E26042248;
 Fri, 11 Dec 2026 02:08:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66D61F0093B;
 Fri, 11 Dec 2026 02:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796954904;
 bh=hX2j8xv+lIDQaMNsJjlze7X8yA9atj6DVuDcrndxQn8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=c/f5Z8bq++/5RTgxpy8gmzJp6qasVtSCxLeFkrUFlVdyrnprqnDhgdEoxdKEPeCUB
 0hT5LL6vtbdf5mbGqJgGjJDyn/DQJRbY226KA84mU4iXeH5pzyiGi05BC5MxVf6XQG
 pzXSFM5YzMPOYhvo5lpoyrD3f55Bh8s6nrSP+NyUoByzxiI61Q+TJx1eJMyHDFdY3l
 sqgGRfjFbJNRKu2JplnW4NL64ML17ofJZM6d+sBU3Q67eYKAmvBNhMnSe/CsTO+1t9
 eGyn3Nw03qsqmRbVNXYSCISLWSwVZj7JrZ0tPl3Yl+XKELZj1v4d201SlRavTLLe6Z
 qUPvA1rjQwRsg==
Message-ID: <sashiko-outbox-262340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 16/30] drm/xe: Add defrag GT stats
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-17-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-17-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:08:23 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/xe: defrag_mb_moved MiB unit contradicts KiB doc in
  xe_gt_stats.c
- [Low] drm/xe: commit message claims four counters while diff adds five
--

commit ff53443061105616901e04489a8d27b60ab597f5
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add defrag GT stats

This commit adds root-GT statistics counters to track page defragmentation
worker activity and the volume of data moved.

> Introduce four primary-GT statistics counters: defrag_added_count
> (BOs queued onto the defrag list after being backed at a sub-optimal
> page order), defrag_success_count (BOs fully re-backed at the beneficial
> order), defrag_partial_success_count (BOs only partially re-backed at the
> beneficial order) defrag_failed_count (attempts that failed and left the
> BO on its original backing) and defrag_mb_moved.

[Severity: Low]
This says "four" counters, but five are listed here and added in the
diff (including defrag_mb_moved).

[ ... ]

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
Should defrag_mb_moved report KiB (defrag_kb_moved with *consumed >> 10)
or should the Xe GT Statistics overview comment in this file be updated?

That comment states that data volume counters use KiB, and all existing
data volume counters in stat_description follow the _kb convention.
Documentation/gpu/xe/xe_gt_stats.rst renders the overview directly above
enum xe_gt_stats_id, where defrag_mb_moved is documented in MiB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D16
