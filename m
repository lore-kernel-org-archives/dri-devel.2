Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2355606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 10:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiDiiZLV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E89110E82B;
	Sun, 27 Dec 2026 10:36:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91B7F10E82B
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 10:36:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2E0B3439CD;
 Sun, 27 Dec 2026 10:36:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38241F000D9;
 Sun, 27 Dec 2026 10:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798367802;
 bh=jaK4l+akZuwDB2SktGnPqO5pvmUr86BwKdywHP/2xpo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QiDiiZLV5GgCNBVjiqeox4sjMgoaE5nI/h3CSDMZonWxzWeLQbUjh+fZeee4P7/k5
 7edeniVL4jH/PSTevDRGVkCDByb3n/zrikyow5OVH0NC0Hf0x3SVoYpOdwP4Iz3bZD
 jv0VcKAxEvLym9fzTvC17dvbj2CfdbMsPMMAqMiuw0fGY7t6t/5Nd/OQGmYcqpx7t/
 mpyxs5wQm7HacukkcNfTUqq+CsNtZMl5m+sfKR924bvy8AdRgTnnxmgq0zUNgnXoCQ
 4YfO6uNUk/V+vpBQGKLF1kAX+kwqRf/X5aO8xwZsGAKZ7OwMA4kwQr5HAAretUuL5s
 VnamJKOjSrspA==
Message-ID: <sashiko-outbox-289536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/exynos: g2d: Replace
 create_singlethread_workqueue with alloc_ordered_workqueue
To: "George Karagounis" <taterraster@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261227102456.7865-3-mail@taterr.org>
References: <20261227102456.7865-1-mail@taterr.org>
 <20261227102456.7865-3-mail@taterr.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 10:36:41 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/exynos: g2d_probe() keeps WQ_MEM_RECLAIM after dropping
  __WQ_LEGACY
--

commit 8acfd6a2820f9902d249134d7684159ae328f91c
Author: George Karagounis <taterraster@gmail.com>

drm/exynos: g2d: Replace create_singlethread_workqueue with alloc_ordered_w=
orkqueue

This commit replaces create_singlethread_workqueue() with
alloc_ordered_workqueue() passing WQ_MEM_RECLAIM in g2d_probe().

> diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/ex=
ynos/exynos_drm_g2d.c
> index 280c1a41342ac..a470ee58fead5 100644
> --- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
> +++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
> @@ -1464,7 +1464,7 @@ static int g2d_probe(struct platform_device *pdev)
> =20
>  	g2d->dev =3D dev;
> =20
> -	g2d->g2d_workq =3D create_singlethread_workqueue("g2d");
> +	g2d->g2d_workq =3D alloc_ordered_workqueue("g2d", WQ_MEM_RECLAIM);
>  	if (!g2d->g2d_workq) {
>  		dev_err(dev, "failed to create workqueue\n");
>  		ret =3D -EINVAL;

[Severity: Medium]
Should g2d->g2d_workq drop WQ_MEM_RECLAIM instead of keeping it?

create_singlethread_workqueue() sets __WQ_LEGACY | WQ_MEM_RECLAIM, and
check_flush_dependency() ignores workqueues with __WQ_LEGACY set.
Dropping __WQ_LEGACY while keeping WQ_MEM_RECLAIM is not a no-op: it
newly arms the flush-dependency WARN_ONCE check on g2d->g2d_workq.

g2d->g2d_workq only serves userspace 2D blits and does not participate in
memory reclaim, so keeping WQ_MEM_RECLAIM also keeps an unnecessary
rescuer kthread.  On async completion, g2d_runqueue_worker() runs
g2d_free_runqueue_node() -> g2d_unmap_cmdlist_gem() -> exynos_drm_gem_put().

If userspace already closed an imported PRIME dma-buf handle,
exynos_drm_gem_destroy() synchronously invokes drm_prime_gem_destroy()
and exporter callbacks.  Flushing any !WQ_MEM_RECLAIM workqueue from that
path will now emit a WARN_ONCE splat that __WQ_LEGACY used to suppress.

Passing 0 in alloc_ordered_workqueue("g2d", 0) and updating the commit
message avoids both the warning and the unused rescuer thread.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227102456.7865=
-2-mail@taterr.org?part=3D2
