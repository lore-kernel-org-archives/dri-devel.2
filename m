Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB0F606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qifo31L3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0405C112AD9;
	Fri,  4 Dec 2026 07:03:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36657112AD9
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 07:03:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AEC106120E;
 Fri,  4 Dec 2026 07:03:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 498091F000C2;
 Fri,  4 Dec 2026 07:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796367804;
 bh=v73BGf47YJIKpgR1fIpBBrrl5Nzr25jMRQ7Gd3ASYsw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Qifo31L3hwIHF+OpY/0VbkVAaV8lYLZayV8bw2Aar9REsLD49olhu6xzzYHzVg8PB
 j+K04VsG53ZxiUsZ5TJQCpwp6ibPiTHuBU7ctUVYB6rQeUdaRGXjrLEX1hsoSBSl9A
 r4zKSwBhxcagk0aphMKLEFIZch2z3bB7ckGjol4ZF1DIFx/KHd1I3dIA0wfZE9bab9
 qTFZLMWLsETlWt60TcFVf9/k7JO2NJQpi/mwgCh01sXvmqfju1iet8W0gnueWoJip0
 WWLcYPXl+yKjyJCowHnZGsVy7LJdES6J0/LseJHVN0RZIvJEzvvmCnGeHcGwxYp9p4
 r/lUPIPFeaT6w==
Message-ID: <sashiko-outbox-249286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] accel/rocket: Stop the scheduler before
 releasing the IOMMU group
To: "Arun Iyengar" <aiyengar1990@gmail.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261204-rocket-fixes-v2-3-e9f9bb6f1304@gmail.com>
References: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
 <20261204-rocket-fixes-v2-3-e9f9bb6f1304@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:03:23 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: rocket_reset() restarts scheduler during
  rocket_job_fini()
--

commit 6fe140dbccf88903c67a0f0dcdcf14ada0be91e3
Author: Arun Iyengar <aiyengar1990@gmail.com>

accel/rocket: Stop the scheduler before releasing the IOMMU group

This commit moves rocket_job_fini() before runtime PM teardown and
iommu_group_put() in rocket_core_fini().

> diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/ro=
cket_core.c
> index d4c06ad4ba957..e51b64845a8b6 100644
> --- a/drivers/accel/rocket/rocket_core.c
> +++ b/drivers/accel/rocket/rocket_core.c
> @@ -100,11 +100,11 @@ int rocket_core_init(struct rocket_core *core)
> =20
>  void rocket_core_fini(struct rocket_core *core)
>  {
> +	rocket_job_fini(core);
>  	pm_runtime_dont_use_autosuspend(core->dev);
>  	pm_runtime_disable(core->dev);
>  	iommu_group_put(core->iommu_group);
>  	core->iommu_group =3D NULL;
> -	rocket_job_fini(core);
>  }

[Severity: Medium]
Can a concurrent job timeout restart the scheduler during rocket_job_fini()
and cause a use-after-free on core->reset.wq?

CPU0                                CPU1
rocket_core_fini()
  rocket_job_fini()
    drm_sched_fini()
      drm_sched_wqueue_stop()
        pause_submit =3D true
      cancel_delayed_work_sync(
        &sched->work_tdr) [waits]
                                    drm_sched_job_timedout()
                                      rocket_job_timedout()
                                        rocket_reset()
                                          drm_sched_start()
                                            pause_submit =3D false
                                            queue work_run_job
      destroy_workqueue(submit_wq)
        drm_sched_run_job_work()
          drm_sched_job_begin()
            mod_delayed_work(
              work_tdr on reset.wq)
          rocket_job_run() [succeeds]
    cancel_work_sync(&reset.work)
    destroy_workqueue(reset.wq)
                                    delayed_work_timer_fn()
                                      <-- use-after-free on reset.wq

Because runtime PM and core->iommu_group stay active during rocket_job_fini=
(),
rocket_reset() completes and calls drm_sched_start() unconditionally, clear=
ing
pause_submit and queueing work_run_job.

When destroy_workqueue(sched->submit_wq) drains work_run_job after
cancel_delayed_work_sync(&sched->work_tdr) returns, rocket_job_run() starts=
 a
new job on hardware and re-arms sched->work_tdr on core->reset.wq.

rocket_job_fini() then destroys core->reset.wq without canceling work_tdr,
leaving the armed timer pointing at a freed workqueue.  That live job can a=
lso
hit a NULL pointer dereference in rocket_job_handle_irq() once
rocket_core_fini() clears core->iommu_group.

Note that commit "accel/rocket: Reset the core at unbind" does not close th=
is
completely because rocket_reset() still calls drm_sched_start() and
drm_sched_get_finished_job() uses non-sync cancel_delayed_work(), which can
still leave work_tdr running against a freed sched->submit_wq.

Skipping drm_sched_start() in rocket_reset() once teardown begins would
prevent the scheduler from restarting during unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-rocket-fix=
es-v2-0-e9f9bb6f1304@gmail.com?part=3D3
