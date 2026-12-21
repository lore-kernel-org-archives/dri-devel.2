Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89193606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jww8XHEi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02B4B10EB3A;
	Mon, 21 Dec 2026 13:49:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6C7B10EB3A;
 Mon, 21 Dec 2026 13:49:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9510144486;
 Mon, 21 Dec 2026 13:49:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A83C1F000D9;
 Mon, 21 Dec 2026 13:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797860986;
 bh=Zw9fwUBo/Ce03Di9IAz4snA+A/1fB5SPT20WuL1a1jI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jww8XHEifPI8fgPhOvfSPAVOzbsMVgF8qmHh4VgQGS5ROLbDvMqcPqWEC0B1w50pb
 JthtbtxJ06f9ZqavXYFe6CvZ6P7QE4LT8F3EQTrhQXarJg7c6CDq7df4gmUPj9NWSn
 9i/ZwB9IllKJJwJF4u0uZrj1qj/G5vOQVPj1Y7K/sEHa5FQgoe9TyOuXTY0Usq1OOA
 akxb7B+1cPVYcUJI2xmjhJ2hdvw5d4/OtGmdaey/ID//bnvPqeLC9npcDVHuKehsqB
 RcUjU5Fxbgo5UlXIMV54XnrXv0OcQJGC7attAMcqJvK03nYWWQoM5Z6j2tzGoWH8Km
 twLcsjdn7DvBw==
Message-ID: <sashiko-outbox-281736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/xe: Re-arm TLB invalidation timeout on timeout_wq
To: "Rahul Kumar Rai" <learn.rahul.rai@gmail.com>,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-fix-tlb-inval-reset-order-v1-1-345ba3e9df51@gmail.com>
References: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
 <20261221-fix-tlb-inval-reset-order-v1-1-345ba3e9df51@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:49:45 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: Fixes trailer cites 44ece2251859 instead of a3753a331989
--

commit 99c8aec63d26b696823caa8ddeafc8130fd6cb24
Author: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

> drm/xe: Re-arm TLB invalidation timeout on timeout_wq
>
> xe_gt_tlb_inval_init_early() sets tlb_inval->timeout_wq to gt->ordered_wq
> so that fence_tdr is serialized with gt_reset_worker() and
> gt_wedge_worker(), and every other caller in xe_tlb_inval.c queues or
> modifies fence_tdr on timeout_wq. xe_tlb_inval_reset_timeout(), called
> when a G2H ack arrives with TLB_INVALIDATION_SEQNO_INVALID, passes
> system_wq instead.
>
> After such an ack, fence_tdr runs on system_wq and can overlap
> gt_reset_worker(). That lets fence_tdr signal -ETIME fences before
> do_gt_reset() completes and capture a devcoredump mid-reset, violating
> the serialized gt_reset expectation documented on __xe_devcoredump().
> Re-arm on tlb_inval->timeout_wq to match xe_tlb_inval_done_handler() and
> keep fence_tdr serialized with GT resets.
>
> Note that xe_tlb_inval_reset() still uses cancel_delayed_work() rather
> than cancel_delayed_work_sync(); teardown draining in tlb_inval_fini()
> is left unchanged here.
>
> This bug was found by reading the code and has not been reproduced on
> hardware. xe_tlb_inval.o was built with W=3D1, CONFIG_DRM_XE=3Dm, and
> CONFIG_DRM_XE_DEBUG=3Dy on x86_64 with no warnings, and the change has not
> been run. This patch and message were drafted with help from an AI
> coding assistant.
>
> Fixes: 44ece2251859 ("drm/xe: Do not forward invalid TLB invalidation seq=
nos to upper layers")
> Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

[Severity: Low]
Should the Fixes tag cite a3753a331989 ("drm/xe: Replace use of system_wq
with tlb_inval->timeout_wq") instead of 44ece2251859 ("drm/xe: Do not
forward invalid TLB invalidation seqnos to upper layers")?

When the latter commit was added, struct xe_tlb_inval had no timeout_wq
member and all fence_tdr callsites used system_wq, so backporting this
patch to a tree without timeout_wq would fail to build.  It was the
timeout_wq conversion that missed xe_tlb_inval_reset_timeout():

  Fixes: a3753a331989 ("drm/xe: Replace use of system_wq with tlb_inval->ti=
meout_wq")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-fix-tlb-in=
val-reset-order-v1-0-345ba3e9df51@gmail.com?part=3D1
