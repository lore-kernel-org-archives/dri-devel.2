Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43514606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc0nvCxv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A941410E11A;
	Thu, 24 Dec 2026 01:46:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A46110E11A
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:46:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 486DC60098;
 Thu, 24 Dec 2026 01:46:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83171F000D9;
 Thu, 24 Dec 2026 01:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798076770;
 bh=YdrH1b6tipJNJjoiUuaX3yH6phQz5GuFJ5WbiPlsEEQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Mc0nvCxvRIrbB7ePrTXz86Zz79qUgCHl/nu5w5ZoRK2c7GTUqrrreI1r7ntqzqJV2
 Fo4sN0ug/y8YWOV3D+ieN3oPKTKgbiJ76wNqdA5Q3voULkP4pOfzNs3cDmBUPhn5Qv
 Q7gsVb54hOghrS3ngZf842cZYjpkvC+eP3j5WiuhycpYP2GWjukbl+ep7XIRPFUpvE
 lurbTMrzn0O7/Jnn0teuUWlQMK4JrKz1Cz3vjZtHGpyVkBU8SZxC6yTs50opDs6z+9
 iJx4mM+uKupcFxnpndsJqdWEcC4B3I347q6oP1wq+MKu+1jJBWoOs7BUyA0gH/0J2j
 badGty351E9hg==
Message-ID: <sashiko-outbox-286734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dma-buf/sw_sync: Use dma_fence_get_rcu() when signaling
 timeline
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261224013552.137142-1-muniquefeitoz4@gmail.com>
References: <20261224013552.137142-1-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 01:46:09 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dma-buf/sw_sync: sync_timeline_signal() leaves dead signaled
  pt in tree/list
- [Low] dma-buf/sw_sync: missing Fixes trailers for bug fixes
- [Low] dma-buf/sw_sync: commit message misstates
  sw_sync_debugfs_release() change
--

commit 428e31a5dd0ea16b96ba839a65db51c64fc5c994
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

> dma-buf/sw_sync: Use dma_fence_get_rcu() when signaling timeline
>
> A thread dropping the last reference to a sync_pt decrements
> pt->base.refcount to zero and enters timeline_fence_release(), where it
> waits to acquire obj->lock before removing the point from obj->pt_list.
>
> If sync_timeline_signal() (or sw_sync_debugfs_release()) acquires
> obj->lock first, it still sees the dead sync_pt on obj->pt_list.
> Calling dma_fence_get() unconditionally triggers a refcount_t
> addition-on-zero / use-after-free warning and crash.
>
> Use dma_fence_get_rcu() in sync_timeline_signal() and
> sw_sync_debugfs_release() to skip points whose refcount has already
> reached zero, and release the acquired references outside obj->lock.

[Severity: Low]
Is this description of sw_sync_debugfs_release() accurate?  Before this
patch, sw_sync_debugfs_release() did not call dma_fence_get(); it called
dma_fence_set_error() and dma_fence_signal_locked() directly under
obj->lock.

This patch also introduces the signalled list, rb_erase(), and deferred
dma_fence_put() in sw_sync_debugfs_release().  That fixes a recursive
obj->lock deadlock when a callback drops the last reference, avoids
signaling zero-refcount fences, and removes errored fences from
<debugfs>/sync/info on timeline release.

> Verified with the syzbot reproducer under KASAN in QEMU/KVM (crashed in
> 0.006s unpatched; completed 100/100 epochs / 100,000 rounds with zero
> errors after the fix).
>
> Reported-by: syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dcba1a1f459230395a076
> Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>

[Severity: Low]
This fixes bugs in both sync_timeline_signal() and
sw_sync_debugfs_release().  Should it include:

  Fixes: e531fdb5cd5e ("dma-buf/sw_sync: Avoid recursive lock during fence =
signal")
  Fixes: ea4d5a270b57 ("dma-buf/sw_sync: force signal all unsignaled fences=
 on dying timeline")

> diff --git a/drivers/dma-buf/sw_sync.c b/drivers/dma-buf/sw_sync.c
> index ce43af7e735ea..07c00e7eb7766 100644
> --- a/drivers/dma-buf/sw_sync.c
> +++ b/drivers/dma-buf/sw_sync.c
> @@ -221,7 +221,8 @@ static void sync_timeline_signal(struct sync_timeline=
 *obj, unsigned int inc)
>  		if (!timeline_fence_signaled(&pt->base))
>  			break;
> =20
> -		dma_fence_get(&pt->base);
> +		if (!dma_fence_get_rcu(&pt->base))
> +			continue;
> =20
>  		list_move_tail(&pt->link, &signalled);
>  		rb_erase(&pt->node, &obj->pt_tree);

[Severity: Medium]
Can continuing without unlinking pt here leave a dead, already-passed
sync_pt on obj->pt_list and obj->pt_tree after obj->lock is dropped?

While that zero-refcount pt stays linked with seqno <=3D obj->value,
reading <debugfs>/sync/info can signal it concurrently with
dma_fence_release():

CPU0                              CPU1
dma_fence_put(&pt->base)
  /* refcount hits 0 */
  dma_fence_release()
                                  sync_timeline_signal()
                                    spin_lock_irq(&obj->lock)
                                    obj->value +=3D inc
                                    dma_fence_get_rcu() -> NULL
                                    /* pt left on pt_list/pt_tree */
                                    spin_unlock_irq(&obj->lock)
    if (!list_empty(&cb_list))    sync_print_obj()
                                    spin_lock(&obj->lock)
                                    sync_print_fence(&pt->base)
                                      dma_fence_signal_locked()  <-- race
    timeline_fence_release()
      spin_lock_irqsave(&obj->lock)

dma_fence_signal_locked() overwrites the cb_list/timestamp union while
dma_fence_release() reads cb_list without holding fence->lock.

Leaving a node with seqno <=3D obj->value in obj->pt_tree also breaks the
signed 32-bit ordering invariant in sync_pt_create(), which can
permanently misorder newly inserted fences or make a later
SW_SYNC_IOC_INC wrap past INT_MAX and stop signaling live fences behind
the stale entry.  A stuck live fence can then hit WARN_ON in
dma_fence_set_error() on timeline release or deadlock recursively on
obj->lock if signaled via sync_print_obj().

When dma_fence_get_rcu() fails in sync_timeline_signal() (and
sw_sync_debugfs_release()), unlinking pt with list_del_init(&pt->link)
and rb_erase(&pt->node, &obj->pt_tree) under obj->lock avoids this;
timeline_fence_release() already guards removal with
!list_empty(&pt->link) under obj->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224013552.1371=
42-1-muniquefeitoz4@gmail.com?part=3D1
