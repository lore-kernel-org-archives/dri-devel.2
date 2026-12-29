Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F984606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeS+Aaub
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70F0C10EEC3;
	Tue, 29 Dec 2026 07:04:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BB9B10EEC3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:04:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 08CF843818;
 Tue, 29 Dec 2026 07:04:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDDDE1F000DA;
 Tue, 29 Dec 2026 07:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798527884;
 bh=5s/ECSJYYB8s2yNfKagJu+bZt/2oRw4UTItljHz1mmg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HeS+AaubcOhqtMgOsWkny4fe2sne06U0MegRBNMQO24AYlmtXqK8taPACaELLwgfm
 aA7qG5NQ17/22Au1gmrlkv6YpdAB3WWbugfnX7bKQBmaFKotq6QbZ7VWBWjZHVltWK
 k8pU8oo/OLmhn407XRZrASaVp/rGNF0z47YAJjtKOTbZD/MhcbZ+Rl/+mlUZnobKHT
 C6Jsxm5dbHtpYr57BrqjibmGA3jSlBrbH9bIVGU5R6WbpQiUU5WL2Fo9M14JATBvI/
 dcFiOqIJpGPPZ2KTEdcpuhcIw4ih36QgktuX4QahA7wzgOBcyDS/YH6VJX4eS0oeBi
 BH9Xhxdtsy9yQ==
Message-ID: <sashiko-outbox-291230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/ttm/pool: update allocated_pages before freeing pages
To: "George Sleen" <gsleen@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229064839.30896-1-gsleen@gmail.com>
References: <20261229064839.30896-1-gsleen@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 07:04:44 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/ttm: preemptible overcount in ttm_pool_type_give() risks
  shrink livelock
- [Low] drm/ttm: 32-bit num_pages truncation in ttm_pool_shrink()
  corrupts counter
- [Low] drm/ttm: unconditional atomic_long_sub(0) on empty pools in
  ttm_pool_shrink()
--

commit 997802dcb60667bb248ef837f922b27bd881c4d7
Author: George Sleen <gsleen@gmail.com>

drm/ttm/pool: update allocated_pages before freeing pages

This commit subtracts isolated pages from allocated_pages before freeing
them in ttm_pool_shrink() and ttm_pool_type_fini(), and increments
allocated_pages before adding pages to the LRU list in
ttm_pool_type_give().

> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_poo=
l.c
> index 2f6c666868d5f..b95213448f2c6 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -336,11 +336,11 @@ static void ttm_pool_type_give(struct ttm_pool_type=
 *pt, struct page *p)
>  	}
> =20
>  	INIT_LIST_HEAD(&p->lru);
> +	atomic_long_add(num_pages, &allocated_pages[nid]);
>  	rcu_read_lock();
>  	list_lru_add(&pt->pages, &p->lru, nid, NULL);
>  	rcu_read_unlock();
> =20
> -	atomic_long_add(num_pages, &allocated_pages[nid]);
>  	mod_lruvec_page_state(p, NR_GPU_ACTIVE, -num_pages);
>  	mod_lruvec_page_state(p, NR_GPU_RECLAIM, num_pages);
>  }

[Severity: Medium]
Can moving atomic_long_add() ahead of list_lru_add() livelock the shrinker?

ttm_pool_type_give() runs in preemptible context, so a task can be
preempted between incrementing allocated_pages[nid] and inserting the
page into pt->pages.  If a higher-priority SCHED_FIFO task preempts it on
the same CPU while all lists on nid are empty, direct reclaim spins:

ttm_pool_type_give()
  atomic_long_add(num_pages, &allocated_pages[nid])
  <preempted by real-time task>
    ...
      ttm_pool_shrinker_scan()
        do ttm_pool_shrink(...)
        while (num_freed < sc->nr_to_scan &&
               atomic_long_read(&allocated_pages[sc->nid]))
          <-- spins forever on empty lists

Because ttm_pool_shrinker_scan() has no zero-progress exit and
ttm_pool_shrink() does not sleep on an empty list, the preempted task
never gets to finish list_lru_add().  ttm_pool_free() has the same
unbounded loop when allocated_pages[nid] exceeds pool_node_limit[nid].

Exiting the shrink loops after a full zero-progress pass over
shrinker_list would avoid the livelock.

[ ... ]

> @@ -466,6 +477,7 @@ static unsigned int ttm_pool_shrink(int nid, unsigned=
 long num_to_free)
> =20
>  	num_pages =3D list_lru_walk_node(&pt->pages, nid, pool_move_to_dispose_=
list, &dispose, &num_to_free);
>  	num_pages *=3D 1 << pt->order;
> +	atomic_long_sub(num_pages, &allocated_pages[nid]);
> =20
>  	ttm_pool_dispose_list(pt, &dispose);
>  	up_read(&pool_shrink_rwsem);

[Severity: Low]
Can num_pages truncate on 32-bit unsigned int before being subtracted
from allocated_pages[nid]?

list_lru_walk_node() returns unsigned long and allocated_pages[nid] is
atomic_long_t, while ttm_pool_shrink() still uses unsigned int for
num_pages and its return type.  Previously ttm_pool_dispose_list()
subtracted per entry, so truncation only affected the return value.

If a call isolates 2^32 or more base pages on one node, num_pages wraps
and leaves allocated_pages[nid] permanently inflated, causing later
shrink loops to spin on empty lists.  Widening num_pages and the return
type to unsigned long, as in ttm_pool_type_fini(), avoids the wrap.

[Severity: Low]
Should atomic_long_sub() be skipped when list_lru_walk_node() isolates no
pages?

Because shrinker_list round-robins across many pool types, most calls to
ttm_pool_shrink() find an empty list.  atomic_long_sub(0, ...) still
executes a locked atomic write on x86_64, bouncing the shared
allocated_pages[] cacheline against concurrent callers.

The same happens for empty nodes in ttm_pool_type_fini().  Guarding
atomic_long_sub() with if (num_pages) avoids these unnecessary atomic
writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229064839.3089=
6-1-gsleen@gmail.com?part=3D1
