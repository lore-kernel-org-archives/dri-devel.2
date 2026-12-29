Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F490606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gargEdov
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2AD110F4F3;
	Tue, 29 Dec 2026 10:33:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CE7D10F4F3;
 Tue, 29 Dec 2026 10:33:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5E333600FD;
 Tue, 29 Dec 2026 10:33:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF1A1F000D9;
 Tue, 29 Dec 2026 10:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798540393;
 bh=RQGdlJSs143ep/rKc4vYpcC1JNc5vbsIosr7h7m4z24=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gargEdovm8vPZNf3yDYF1A8GBSqRrpRPZ3tB4S9Ccal6MICbxY7jwpF+JPC5HPBhN
 KWcWm21e60WL+tMWsHymuU/u8eHCWC2HvmSrQDYOHv+VHg/dCpAJCs8ZaCah9gzSVz
 QGHXUjbJvh/USzOPucn3lLs9vgnZHHHSk/ubg0dErv/psqAFWQkTxBVeNboUCOgika
 JmlvK69SEQ669efd+Wruew1RItxVH0t3d7eLVD7Y1sPL+wSr+QZIV22ZMABYfVm+Kj
 O4Y+aMbkkbVFwtePpPjEViF2rD4u1SgPIKysOPNqq+pqOFE3VGBsadO2UH/S+ooffT
 Fk2HdfdArbLFQ==
Message-ID: <sashiko-outbox-291356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/pxp: Avoid PXP termination timeout during queue
 creation
To: "Ziyu Zhang" <ziyuzhang201@gmail.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229051805.47099-1-ziyuzhang201@gmail.com>
References: <20261229051805.47099-1-ziyuzhang201@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:33:12 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/pxp: Fixes trailer cites f8caa80154c4 instead of
  72d479601d67
--

commit 2d65c975236840b3ba30610ac56da0f9767374dc
Author: Ziyu Zhang <ziyuzhang201@gmail.com>

> drm/xe/pxp: Avoid PXP termination timeout during queue creation
>
> xe_exec_queue_create_ioctl() holds vm->lock for reading across
> xe_exec_queue_create(), which calls xe_pxp_exec_queue_add() ->
> pxp_start() and waits up to 500 ms for pxp->termination. Concurrently,
> pxp_events_work() reinitializes pxp->termination and calls
> pxp_invalidate_queues() before pxp_terminate_hw(). Killing a
> preempt-fence compute queue takes vm->lock for writing, stalling the
> ordered pxp->events.wq until the 500 ms timeout expires:
>
>   xe_exec_queue_create_ioctl       pxp_events_work
>   --------------------------       ---------------
>   down_read(&vm->lock)
>   xe_exec_queue_create()
>     xe_pxp_exec_queue_add()
>       wait_for_completion_timeout(
>           &pxp->termination)
>                                    pxp_prep_for_termination()
>                                    pxp_invalidate_queues()
>                                      xe_exec_queue_kill(q)
>                                        down_write(&vm->lock) /* blocks */
>                                    pxp_terminate_hw()        /* never */
>
> Move xe_pxp_exec_queue_add() out of xe_exec_queue_create() into
> xe_exec_queue_create_ioctl() right after releasing vm->lock (for both
> VM_BIND and regular queues, since VM_BIND extensions do not reject
> DRM_XE_EXEC_QUEUE_SET_PROPERTY_PXP_TYPE). On failure, jumping to
> put_exec_queue drops the queue via xe_exec_queue_destroy(), which
> handles the published LRC BO back-pointers and safely removes an
> unlinked q->pxp.link.
>
> Fixes: f8caa80154c4 ("drm/xe/pxp: Add PXP queue tracking and session star=
t")
> Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>

[Severity: Low]
Should the Fixes tag point to 72d479601d67 ("drm/xe/pxp/uapi: Add userspace
and LRC support for PXP-using queues") instead?

Commit f8caa80154c4 ("drm/xe/pxp: Add PXP queue tracking and session start")
only defined xe_pxp_exec_queue_add() without calling it.  The call site in
xe_exec_queue_create() moved by this patch was added in the later uapi
commit:

  Fixes: 72d479601d67 ("drm/xe/pxp/uapi: Add userspace and LRC support for =
PXP-using queues")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229051805.4709=
9-1-ziyuzhang201@gmail.com?part=3D1
