Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE42606A696
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 21:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5j6ICSz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22F6510E63E;
	Mon, 28 Dec 2026 21:09:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7863B10E63E
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 21:09:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2FCB640312;
 Mon, 28 Dec 2026 21:09:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045B91F000DA;
 Mon, 28 Dec 2026 21:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798492168;
 bh=qrHupV2FgQQXtU470sl76g/1DzZX5XFzdl29eQ5H3zs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=i5j6ICSzsjCypXMbyoI01eA6Jy3ywm17bg9VzxHqniUwS/y4qLI7ZShMKb/DiJccO
 ezQAcBGjBRrVkrpqzNgp1KQ8M3k7BDiq7Jr+k9nCHJc7FYAc8mCE6o2paId3cFM6Ba
 NNvXw5d3tjqYDgfeGXXafhkocOeh5feP+K2Utg6TAyJUNuegIwga8nbQpnTWcrO5iK
 v1HCm204XOPcu2izHSI9uTgi803OTvxkUY4ziTn/eu+RGzFBPnvmWbDPmon/OuxDT5
 e00yha8gXrKe8yG9s9kqVmukrGsvxr4y3ldDCQ3T5XXdtsBSMJmaie7hQOaGz2Yk+M
 g8BTv3P23IAEg==
Message-ID: <sashiko-outbox-290881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/imagination: Avoid deadlocks between GPU reset and
 the watchdog
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228205319.69717-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261228205319.69717-1-wang-p23@mails.tsinghua.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 21:09:27 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/imagination: disable_irq() before reset_sem starves KCCB
  waiters
- [Medium] drm/imagination: TOCTOU in pvr_watchdog_worker() triggers
  redundant hard reset
--

commit b07546fb9bc577b8f821741006435f0ab2649768
Author: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

drm/imagination: Avoid deadlocks between GPU reset and the watchdog

This commit replaces cancel_delayed_work_sync() with non-blocking
cancel_delayed_work() during soft reset, guards watchdog stall checks
with down_read_trylock(&pvr_dev->reset_sem), and moves disable_irq()
ahead of down_write(&pvr_dev->reset_sem) on hard resets.

> diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/im=
agination/pvr_power.c
> index c7c160913d7cc..62ddbee42653d 100644
> --- a/drivers/gpu/drm/imagination/pvr_power.c
> +++ b/drivers/gpu/drm/imagination/pvr_power.c

[ ... ]

> @@ -217,10 +220,13 @@ pvr_watchdog_worker(struct work_struct *work)
>  	if (pm_runtime_get_if_in_use(from_pvr_device(pvr_dev)->dev) <=3D 0)
>  		goto out_requeue;
> =20
> -	if (!READ_ONCE(pvr_dev->fw_dev.initialised))
> +	if (!down_read_trylock(&pvr_dev->reset_sem))
>  		goto out_pm_runtime_put;
> =20
> -	stalled =3D pvr_watchdog_kccb_stalled(pvr_dev);
> +	stalled =3D !pvr_dev->lost &&
> +		  READ_ONCE(pvr_dev->fw_dev.initialised) &&
> +		  pvr_watchdog_kccb_stalled(pvr_dev);
> +	up_read(&pvr_dev->reset_sem);
> =20
>  	if (stalled) {
>  		drm_err(from_pvr_device(pvr_dev), "FW stalled, trying hard reset");

[Severity: Medium]
Can releasing reset_sem before calling pvr_power_reset() trigger a
redundant hard reset after a concurrent soft reset has already recovered
the GPU?

Because pvr_power_fw_disable() now uses non-blocking
cancel_delayed_work() during a soft reset, an in-flight watchdog worker
that already observed stalled =3D=3D true can race with a firmware-requested
soft reset:

kworker                           irq thread
pvr_watchdog_worker()
  down_read_trylock(&reset_sem)
  stalled =3D true
  up_read(&reset_sem)
                                  pvr_power_reset(pvr_dev, false)
                                    down_write(&reset_sem)
                                    cancel_delayed_work(&watchdog.work)
                                    ... soft reset recovers GPU ...
                                    up_write(&reset_sem)
  pvr_power_reset(pvr_dev, true)
    down_write(&reset_sem)
    ... runs redundant hard reset <-- marks active contexts faulty

The redundant hard reset calls pvr_queue_start(), which flags contexts
with unfinished jobs as permanently faulty via
atomic_set(&queue->ctx->faulty, 1) and defeats the soft reset.

Tracking a reset generation counter or re-checking the stall under
reset_sem would let the stale watchdog reset bail out.

> @@ -521,17 +527,20 @@ pvr_power_reset(struct pvr_device *pvr_dev, bool ha=
rd_reset)
>  	 */
>  	WARN_ON(pvr_power_get_clear(pvr_dev));
> =20
> +	if (hard_reset)
> +		disable_irq(pvr_dev->irq);
> +
>  	down_write(&pvr_dev->reset_sem);

[Severity: Medium]
Can calling disable_irq() before down_write(&pvr_dev->reset_sem) starve
active reset_sem readers waiting on KCCB completions?

pvr_fw_structure_cleanup() holds reset_sem for reading across
pvr_kccb_wait_for_completion(), which sleeps on kccb.rtn_q for up to HZ
and is only woken by pvr_kccb_wake_up_waiters() in
pvr_device_irq_thread_handler():

CPU0                              CPU1
pvr_fw_structure_cleanup()
  down_read(&reset_sem)
  pvr_kccb_send_cmd(...)
                                  pvr_power_reset(pvr_dev, true)
                                    disable_irq(pvr_dev->irq)
  pvr_kccb_wait_for_completion()
    wait_event_timeout(rtn_q, HZ)
                                    down_write(&reset_sem) <-- waits HZ

Because pvr_dev->irq is already masked before down_write() blocks, the
completion IRQ cannot be delivered even when the firmware is responsive.
Both the reader and the hard reset stall for the full second while the
IRQF_SHARED line stays masked for all co-sharing devices.

If the command does not finish before the timeout,
pvr_fw_structure_cleanup() returns -ETIMEDOUT and triggers WARN_ON() in
pvr_free_list_release() and pvr_hwrt_dataset_release(), tearing down
firmware objects without firmware cleanup acknowledgment.

Deferring firmware-requested soft resets from process_fwccb_command() to
a work item instead of running pvr_power_reset() synchronously in the
threaded IRQ handler would avoid needing to call disable_irq() before
reset_sem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228205319.6971=
7-1-wang-p23@mails.tsinghua.edu.cn?part=3D1
