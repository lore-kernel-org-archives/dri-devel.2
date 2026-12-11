Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FFC606A6AE
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHuy9TmY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 526501128D3;
	Fri, 11 Dec 2026 07:08:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 881C91128D3;
 Fri, 11 Dec 2026 07:08:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 44AEE459E9;
 Fri, 11 Dec 2026 07:08:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09FA31F0093B;
 Fri, 11 Dec 2026 07:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796972915;
 bh=bxExBqZdXNW1LfcaFFK+sMs7SR7Mtu9C4Fcl+yoEzXg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eHuy9TmYbNrSCWcV32xS4J0j0B1OzaVRi2nTEyqCGX+VKZ1/nX+Y9+wqus8VW2OiM
 m/rlZUc9oLE3ZEzjDA7YMQ/nSSq5Ex/F5UaM+5/7iVPGvBXHz9B2ssJ5Ybk7wn3c2E
 e3lUs3+LkxfH6X+G9J8+qx9KJCuWvzdMeKBeuMwLTeoca4ipTAm27hV3D0GfGeVR1P
 pmLqpDE9Nh9Qr+CB1JrQn1aucdcICI2wPOtIRBIQ8NZHffPMIK7j0a6KmkF+3uehWF
 PESXkLhhNaYdTwHgKO6GbBsbAgJpxYUUKV1REr91+VSRmNZMhu7Le2LPxhHxF9iKBh
 Oui96f+Rr/Azg==
Message-ID: <sashiko-outbox-262732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 16/29] drm/xe: Add defrag GT stats
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211065042.961733-17-matthew.brost@intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-17-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:08:34 +0000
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
- [Low] drm/xe: defrag_mb_moved MiB unit contradicts KiB doc in
  xe_gt_stats.c
--

commit 7c2cde2a07767a7ff9e621806358f00455c389f9
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add defrag GT stats

This commit adds five root-GT statistics counters to track page
defragmentation attempts, outcomes, and data moved.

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
Should defrag_mb_moved report KiB to match the other data volume counters,
or should the Xe GT Statistics overview comment in this file be updated?

The overview comment states that "data volume counters use KiB", and
every existing data volume counter uses KiB with a _kb suffix.  Because
Documentation/gpu/xe/xe_gt_stats.rst renders that overview directly above
enum xe_gt_stats_id, documenting XE_GT_STATS_ID_DEFRAG_MB_MOVED in MiB
(incremented by *consumed >> 20 in xe_bo_defrag_one()) contradicts the
overview on the same page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211065042.9617=
33-1-matthew.brost@intel.com?part=3D16
