Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B05606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hC72F3Sl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C36EB112AC6;
	Fri,  4 Dec 2026 07:03:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F91D112AC6
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 07:02:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4919461332;
 Fri,  4 Dec 2026 07:02:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE0C01F000C2;
 Fri,  4 Dec 2026 07:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796367778;
 bh=HiHSH5YJgP0rq/AiBlGIadCYJrs8BGz8aCJB/GaXDqQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hC72F3Slbg2dUEDwJ8wR59omfaFWWFuFEZNyO6fsnA438ZQbvywjKetzYPE8o0lPx
 uoLq4upAd+4lVu4SnSAg4xQueZT6HvfS6ndBaNUcBpsalnNKutU89RRQZ9UCudwKuw
 Iaqb+olSeGtCBxEtH12ZSGx1SLIKadjwMFrAN8HCfq7R4vgTiQwGZvViWYdAKsNS70
 loUVcp/Q0JQdeh+hJTkyIweu03PN8T0YnkRxOCJZoO0WALYhs7hauILkRiyWAHDE2/
 YCrgQRjRrdvDZv+dYNDyobRr+Th2P7y5lP4+P7StBQ4l8Cz6b9cNhGe+HPza26q3oh
 5Ouu1prIo+76A==
Message-ID: <sashiko-outbox-249285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] accel/rocket: Reset the core at unbind
To: "Arun Iyengar" <aiyengar1990@gmail.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261204-rocket-fixes-v2-4-e9f9bb6f1304@gmail.com>
References: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
 <20261204-rocket-fixes-v2-4-e9f9bb6f1304@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:02:57 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	T_PDS_OTHER_BAD_TLD autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/rocket: leak pending jobs when rocket_job_fini() resets
  before teardown
- [Medium] accel/rocket: race with rocket_job_timedout() skips unbind
  reset on arm64
--

commit 109a7ae7b99b893c05622e30ed45ea57de24766e
Author: Arun Iyengar <aiyengar1990@gmail.com>

accel/rocket: Reset the core at unbind

This commit resets the NPU core via core->reset.work before calling
drm_sched_fini() in rocket_job_fini(), and adds a core->removing flag so
rocket_job_run() rejects new jobs with -ENODEV during unbind.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 8bc0b80d9190b..2d636f983ced0 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -554,6 +558,15 @@ int rocket_job_init(struct rocket_core *core)
> =20
>  void rocket_job_fini(struct rocket_core *core)
>  {
> +	/*
> +	 * drm_sched_fini() leaves the job on the NPU. Reset the core on the
> +	 * timeout queue, serialised with timeouts; that cancels pending jobs.
> +	 */
> +	WRITE_ONCE(core->removing, true);
> +	atomic_set(&core->reset.pending, 1);
> +	queue_work(core->reset.wq, &core->reset.work);
> +	flush_work(&core->reset.work);

[Severity: Medium]
Can a concurrent rocket_job_timedout() overwrite core->reset.pending and
cause the unbind reset to be skipped?

rocket_job_fini() writes core->removing and core->reset.pending with
relaxed operations outside core->reset.wq, while rocket_job_timedout()
runs rocket_reset() on that same ordered workqueue.  On arm64,
core->reset.pending =3D 1 can become visible before core->removing =3D true:

CPU0                    CPU1                      CPU2
rocket_job_fini()       rocket_job_timedout()
                          rocket_reset()
  WRITE_ONCE(removing, true)
  atomic_set(pending, 1)
                          atomic_set(pending, 0)
                          drm_sched_start()
                                                  rocket_job_run()
                                                    READ_ONCE(removing) =3D=
=3D 0
                                                    rocket_job_hw_submit()
  queue_work(reset.work)
  flush_work(reset.work)
                        rocket_reset_work()
                          rocket_reset()
                            !atomic_read(pending)
                            return;  <-- skips unbind reset

Because rocket_reset_work() does not set core->reset.pending itself, it
exits early once CPU1 has cleared it.  rocket_core_fini() then disables
runtime PM and clears core->iommu_group while CPU2's job is still running,
so a completion IRQ before devres frees the interrupt calls
iommu_detach_group(NULL, NULL).

Setting core->reset.pending inside rocket_reset_work() and skipping
drm_sched_start() when core->removing is set would avoid this race.

> +
>  	drm_sched_fini(&core->sched);

[Severity: Medium]
Does calling drm_sched_fini() right after flush_work(&core->reset.work)
leak pending struct rocket_job objects?

rocket_reset() calls drm_sched_stop(&core->sched, NULL) and then
drm_sched_start(&core->sched, 0), which marks canceled jobs done on
sched->pending_list and queues sched->work_free_job asynchronously on
sched->submit_wq.

flush_work(&core->reset.work) does not wait for sched->submit_wq, so
drm_sched_fini() immediately cancels work_free_job via
drm_sched_wqueue_stop() before rocket_job_free() can run.  Any job popped
by work_run_job in that window and rejected with -ENODEV by
rocket_job_run() stays on pending_list in the same way.

Because rocket_sched_ops has no .cancel_job callback, drm_sched_fini()
logs "Tearing down scheduler while jobs are pending!" and permanently
leaks each pending struct rocket_job along with its GEM BOs and rocket_vm
reference.  Implementing .cancel_job in rocket_sched_ops would let
drm_sched_fini() clean up the remaining jobs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-rocket-fix=
es-v2-0-e9f9bb6f1304@gmail.com?part=3D4
