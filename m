Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59971606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TI6t4Pi7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8ECF910E11F;
	Tue, 29 Dec 2026 10:38:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36D6910E11F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:38:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 08BE040B79;
 Tue, 29 Dec 2026 10:38:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2451F000D9;
 Tue, 29 Dec 2026 10:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798540685;
 bh=StjDOgUQGQGf/kJKpj76t8PQsnXWSW8A3P+i9bfiniQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TI6t4Pi77fTtxdtovmxpG8DORte/SF88aDTNLLbptCkfi+sZ00zw+PYZZOExVqF6o
 P44LjFKdUKMhobsG6M/kTfRVjgiw+hj7oierIXZGO7wxevSD3j1w/5CEh5fDKls0jw
 P3ICqJU+Jx1VGFL1bMHgxscPrhNkPnVp9AQxSA7OqxBnLn/DO71Vv+4H8Ah3NRpuCu
 LZPK+cNK5CSnr35UYGljN4mO7iXhbUgVSu71IuxJQB6+sLPBQi92MzhJyLlHyT+i8Z
 rZk6ZD6YmuvqDGtpBpv+q7zTagleNzRYtKbTpC1Qtft5+7jZn3khtqlA/4Lb1NmaqL
 Hu4pCohscOiyw==
Message-ID: <sashiko-outbox-291368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/imagination: Avoid deadlocks between GPU reset and
 the watchdog
To: "Pei Wang" <wang-p23@mails.tsinghua.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228210402.70242-1-wang-p23@mails.tsinghua.edu.cn>
References: <20261228210402.70242-1-wang-p23@mails.tsinghua.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:38:05 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/imagination: disable_irq() before reset_sem starves KCCB
  waiters
- [Medium] drm/imagination: TOCTOU in pvr_watchdog_worker() triggers
  redundant hard reset
--

commit 99f88f74c7b8c8ae8af307944a008996876e0735
Author: Pei Wang <wang-p23@mails.tsinghua.edu.cn>

drm/imagination: Avoid deadlocks between GPU reset and the watchdog

This commit changes pvr_power_fw_disable() to use non-blocking
cancel_delayed_work() during resets, guards watchdog KCCB stall polling
with down_read_trylock(&pvr_dev->reset_sem), and moves disable_irq()
before down_write(&pvr_dev->reset_sem) for hard resets.

> diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/im=
agination/pvr_power.c
> index c7c160913d7cc..62ddbee42653d 100644
> --- a/drivers/gpu/drm/imagination/pvr_power.c
> +++ b/drivers/gpu/drm/imagination/pvr_power.c
> @@ -96,7 +96,10 @@ pvr_power_fw_disable(struct pvr_device *pvr_dev, bool =
hard_reset, bool rpm_suspe
>  	int err;
> =20
>  	if (!hard_reset) {
> -		cancel_delayed_work_sync(&pvr_dev->watchdog.work);
> +		if (rpm_suspend)
> +			cancel_delayed_work_sync(&pvr_dev->watchdog.work);
> +		else
> +			cancel_delayed_work(&pvr_dev->watchdog.work);
> =20
>  		err =3D pvr_power_request_idle(pvr_dev);
>  		if (err)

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
redundant hard reset after a soft reset has already recovered the GPU?

Because pvr_power_fw_disable() now uses non-blocking cancel_delayed_work()
during a soft reset, an in-flight watchdog worker can race with a
firmware-requested soft reset:

kworker (watchdog)                IRQ thread (soft reset)
pvr_watchdog_worker()
  down_read_trylock(&reset_sem)
  stalled =3D true
  up_read(&reset_sem)
                                  pvr_power_reset(pvr_dev, false)
                                    down_write(&reset_sem)
                                    cancel_delayed_work(&watchdog.work)
                                    /* soft reset recovers GPU */
                                    up_write(&reset_sem)
  pvr_power_reset(pvr_dev, true)
    down_write(&reset_sem)        <-- redundant hard reset

The unnecessary hard reset runs pvr_queue_device_post_reset() ->
pvr_queue_start(), marking contexts with unfinished jobs as permanently
faulty and defeating the soft reset.  A reset generation counter or a
stall re-check under reset_sem would avoid acting on a stale observation.

[ ... ]

> @@ -521,17 +527,20 @@ pvr_power_reset(struct pvr_device *pvr_dev, bool ha=
rd_reset)
>  	 */
>  	WARN_ON(pvr_power_get_clear(pvr_dev));
> =20
> +	if (hard_reset)
> +		disable_irq(pvr_dev->irq);
> +
>  	down_write(&pvr_dev->reset_sem);
> =20
>  	if (pvr_dev->lost) {
> +		if (hard_reset)
> +			enable_irq(pvr_dev->irq);
>  		err =3D -EIO;
>  		goto err_up_write;
>  	}
> =20
>  	/* Disable IRQs for the duration of the reset. */
> -	if (hard_reset) {
> -		disable_irq(pvr_dev->irq);
> -	} else {
> +	if (!hard_reset) {
>  		/*
>  		 * Soft reset is triggered as a response to a FW command to the Host a=
nd is
>  		 * processed from the threaded IRQ handler. This code cannot (nor need=
s to)

[Severity: Medium]
Can calling disable_irq() before down_write(&pvr_dev->reset_sem) starve
active reset_sem readers waiting for KCCB completions?

pvr_fw_structure_cleanup() holds down_read(&pvr_dev->reset_sem) across
pvr_kccb_wait_for_completion(..., HZ, ...), which sleeps on kccb.rtn_q
until pvr_kccb_wake_up_waiters() runs in the threaded IRQ handler:

CPU0 (hard reset)                 CPU1 (object teardown)
                                  pvr_fw_structure_cleanup()
                                    down_read(&reset_sem)
                                    pvr_kccb_send_cmd(...)
                                    pvr_kccb_wait_for_completion(..., HZ)
pvr_power_reset(pvr_dev, true)
  disable_irq(pvr_dev->irq)       <-- blocks kccb.rtn_q wakeup IRQ
  down_write(&reset_sem)          <-- waits up to HZ for CPU1

Even when firmware is responsive, this stalls both the reader and the hard
reset for the full HZ timeout while keeping an IRQF_SHARED line masked.
Callers like pvr_free_list_release() then hit WARN_ON() on -ETIMEDOUT and
free firmware objects without cleanup acknowledgment.

Calling disable_irq() and enable_irq() before checking pvr_dev->lost also
touches the IRQ line on an already-lost device, including after free_irq()
if racing with pvr_remove().

Deferring firmware-requested soft resets in process_fwccb_command() to a
work item would avoid needing to invert disable_irq() and reset_sem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228210402.7024=
2-1-wang-p23@mails.tsinghua.edu.cn?part=3D1
