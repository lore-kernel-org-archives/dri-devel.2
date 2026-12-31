Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A260606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dyq6QGxf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3A6D10E825;
	Thu, 31 Dec 2026 20:39:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30C6E10E825
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:39:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DF3654109D;
 Thu, 31 Dec 2026 20:39:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF80C1F000CA;
 Thu, 31 Dec 2026 20:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798749567;
 bh=v4tSFagMZU53LIRsqnT2p9hzmk2YuTdSk14BP8ylrQ0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Dyq6QGxfp7oUJjj/Tc8TlN/1U1cWrEOHylrlL7wLncqv67yUUFdAdLi3l8XPNLfNL
 xDV7sedPWDY0sVaLxVjgPoggiEGnc8f4T9RUmK2+POBAuCXHhYg+/Sx6wV2UQDLr91
 mzKKCLa8LEItRyP89BStBEBogKcVY9941tRVjHZolR+hX0hD1zkT2UegXs/pe5TMSa
 QOXWLsUdNyUAT3cvT8Aq5ZkNJOuytLewASlXcFzHGNRaAdAatKPY9D+XCpTFmM6Bn+
 iuuMkOBjYgzD1tDRWQ6IWdj2fbK04SevEMS97c+s7vXsC9pcYMi3Mguu79Y/qmlxHE
 U8rHo/dlhjQRw==
Message-ID: <sashiko-outbox-294247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/sched: stop workqueues after cancelling timeout work
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231202943.3226501-1-0xbeac@gmail.com>
References: <20261231202943.3226501-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:39:27 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/sched: drm_sched_fini() allows workers to re-arm work_tdr
  after cancel
--

commit 319015cfe85a64904578da1d0df7a2fed4663ba0
Author: Yuansheng Yang <0xbeac@gmail.com>

drm/sched: stop workqueues after cancelling timeout work

This commit adds a second call to drm_sched_wqueue_stop() in
drm_sched_fini() after cancel_delayed_work_sync(&sched->work_tdr) to stop
work_run_job and work_free_job if a running timeout handler re-queued them.

> diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/sch=
eduler/sched_main.c
> index 1ebda48059c13..0046e889150a1 100644
> --- a/drivers/gpu/drm/scheduler/sched_main.c
> +++ b/drivers/gpu/drm/scheduler/sched_main.c
> @@ -1220,6 +1220,7 @@ void drm_sched_fini(struct drm_gpu_scheduler *sched)
> =20
>  	/* Confirm no work left behind accessing device structures */
>  	cancel_delayed_work_sync(&sched->work_tdr);
> +	drm_sched_wqueue_stop(sched);
> =20
>  	/* Avoid memory leaks if supported by the driver. */
>  	if (sched->ops->cancel_job)

[Severity: High]
Can work_free_job or work_run_job re-arm sched->work_tdr after
cancel_delayed_work_sync() returns?

cancel_delayed_work_sync() re-enables work_tdr when it returns.  When a
running timeout handler calls drm_sched_start(), work_free_job and
work_run_job are already queued on submit_wq before work_tdr finishes, so
they can execute before the second drm_sched_wqueue_stop() cancels them:

CPU0                        CPU1
drm_sched_fini()
                            drm_sched_job_timedout()
  cancel_delayed_work_sync()
                              drm_sched_start()
                                drm_sched_wqueue_start()
  /* work_tdr re-enabled */
                            drm_sched_free_job_work()
                              drm_sched_get_finished_job()
                                drm_sched_start_timeout()
                                  mod_delayed_work(..., &sched->work_tdr, .=
..)
  drm_sched_wqueue_stop()
  ...
  /* driver frees sched */
                            drm_sched_job_timedout()  <-- use-after-free

Since drm_sched_wqueue_stop() does not cancel work_tdr again, the timer
stays armed across drm_sched_cancel_remaining_jobs() (which walks
pending_list unlocked) and after sched is freed, causing use-after-free
and timer-wheel corruption.

Permanently disabling work_run_job, work_free_job, and work_tdr with
disable_work_sync() and disable_delayed_work_sync() would prevent the
workers and timeout handler from re-arming each other during teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231202943.3226=
501-1-0xbeac@gmail.com?part=3D1
