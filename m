Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3AF606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 04:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxpZiu/K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0A6610E30D;
	Wed, 16 Dec 2026 04:52:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C448710E30D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 04:52:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A2FCA60CC9;
 Wed, 16 Dec 2026 04:52:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C321F00936;
 Wed, 16 Dec 2026 04:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797396762;
 bh=JDNsV6G/OBmsxIOtlYwuOfkt78wM4grFuJEVPyI+EE8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LxpZiu/K0epg+9L4cqZifY6HV8f1UdUwzCun4/GqK0+JuJKB4LVGNWsr4AZ+N3Erm
 U/o09hqV7qx8HKV30k2l9eZNr1WD0z5eUleQOOGbenESF/LQnz/qvkBbksAh1DxxEL
 6JcutDWHJkmrN30azitxWXg9qX1Nq04FNgATX45aIPVmpY5z+GLZFOnwdhBrcFecx3
 3Dz7X2DxU79yg+6/ZvvrcB92Dnrm/Z0Q/Y8fPqaKXYU2LJ77cWmGopZwtyEaQ92oy3
 Sv5uQ6z7jFSU5YL/5rdn3tm+2X7U++OGYfM4N5qLiqEU9hh0TplqUrbrtRSByVunyN
 sznNNVHoBrnOA==
Message-ID: <sashiko-outbox-272108@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/sched: Use READ_ONCE() in spsc_queue_peek()
To: "Yi Lu" <cod2643377464@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216043606.505-1-cod2643377464@163.com>
References: <20261216043606.505-1-cod2643377464@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 04:52:41 +0000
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/sched: commit message misstates spsc_queue_peek() locking
  and race
--

commit f1ca15c1b1ab3d5de2b5234b7bf85957655c14d1
Author: Yi Lu <amatri@whu.edu.cn>

drm/sched: Use READ_ONCE() in spsc_queue_peek()

This commit changes spsc_queue_peek() to read queue->head with READ_ONCE()
instead of a plain load.

> When the scheduler worker pops the last job of an entity and subsequently
> calls drm_sched_rq_pop_entity() or drm_sched_can_queue(), it invokes
> spsc_queue_peek() without serializing against a concurrent producer
> calling drm_sched_entity_push_job(). That concurrent WRITE_ONCE() and
> plain load on queue->head constitutes a KCSAN data race, and callers
> dereference fields such as next_job->submit_ts and s_job->credits
> directly through the returned pointer.

[Severity: Low]
Is this race description still accurate on current mainline?

Since commit 2ab510e63197 ("drm/sched: Fix virtual runtime race"),
drm_sched_entity_pop_job() and drm_sched_entity_push_job() both hold
entity->lock across queue and run-queue updates, serializing
drm_sched_rq_pop_entity() against drm_sched_entity_push_job().

drm_sched_can_queue() runs under rq->lock in drm_sched_rq_select_entity()
on entities in rq->rb_tree_root.  Empty entities are removed and reinserted
under rq->lock after spsc_queue_push() updates queue->head, so rq->lock
serializes empty-to-non-empty transitions and s_job->credits publication.

Using READ_ONCE(queue->head) is still worthwhile for the lockless
spsc_queue primitive itself and for older kernels, so updating the commit
message to match the current locking would keep it accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216043606.505-=
1-cod2643377464@163.com?part=3D1
