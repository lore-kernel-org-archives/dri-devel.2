Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170E8606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghUvhSzz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B08410E5E6;
	Sat, 19 Dec 2026 05:46:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98BA810E5E2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:46:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B075600FD;
 Sat, 19 Dec 2026 05:46:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3CF31F000D9;
 Sat, 19 Dec 2026 05:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797659175;
 bh=BJca6LRFw+NydRJIrglEDhW1FTkyUAC2otm9MwjI7fc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ghUvhSzzX7gArDK4afFEVc2mCH/C5MMVOTkhUhnWjD7Sv89yvV9pv/Ty7QdDdcuH8
 xmIh/S14MQS1aesehF0qpzPFG/R63G5QgqLaJVJrpfZH+5VPgbv79T3orxSLqcZhO0
 4pKu983+HwMHJLH10pEy4q+3IM13mLp8eSI7GOkERh7i2PLS3Wk0W3VBebUTpBMKUo
 RFQ/+H8dGYFHMpuc95EnzGlXv/dmycTd+9mJMHtbwuvNLGHysuoqbUC9q0STS+CKh7
 9Rn4vf6qmPaXLzuSsZYSXbElEMwy4O65EbUzq1PbbD3F8WnGNZ9P/Uy14FmpCMbIW1
 0FpBtep1rfQ6A==
Message-ID: <sashiko-outbox-279063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] drm/imagination: Don't hold queues.lock across
 drm_sched_stop() on reset
To: "Ryan Brue" <ryanbrue.dev@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-3-eb74ddfaa7a7@gmail.com>
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
 <20261218-rbrue-suez-pvr-pre-reset-lock-v2-3-eb74ddfaa7a7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 05:46:15 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/imagination: AB-BA deadlock in pvr_queue_destroy() on
  reset_sem
--

commit 3541286454166a2cea8c3f993c87e642bd8daada
Author: Ryan Brue <ryanbrue.dev@gmail.com>

drm/imagination: Don't hold queues.lock across drm_sched_stop() on reset

This commit moves drm_sched_stop() outside queues.lock during hard reset by
collecting queues onto a resetting list protected by reset_sem, and takes
reset_sem for reading in pvr_queue_destroy() to keep queues alive across
reset.

> diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/im=
agination/pvr_queue.c
> index 6cf8081e2a1b8..09ec3692f6ffc 100644
> --- a/drivers/gpu/drm/imagination/pvr_queue.c
> +++ b/drivers/gpu/drm/imagination/pvr_queue.c

[ ... ]

> @@ -1472,12 +1484,19 @@ void pvr_queue_kill(struct pvr_queue *queue)
>   */
>  void pvr_queue_destroy(struct pvr_queue *queue, bool cleanup_queue_entit=
y)
>  {
> +	struct pvr_device *pvr_dev;
> +
>  	if (!queue)
>  		return;
> =20
> -	mutex_lock(&queue->ctx->pvr_dev->queues.lock);
> +	pvr_dev =3D queue->ctx->pvr_dev;
> +
> +	/* A hard reset uses the queue without queues.lock held. */
> +	down_read(&pvr_dev->reset_sem);
> +	mutex_lock(&pvr_dev->queues.lock);
>  	list_del_init(&queue->node);
> -	mutex_unlock(&queue->ctx->pvr_dev->queues.lock);
> +	mutex_unlock(&pvr_dev->queues.lock);
> +	up_read(&pvr_dev->reset_sem);
> =20
>  	drm_sched_fini(&queue->scheduler);
>  	if (cleanup_queue_entity)

[Severity: High]
Can taking reset_sem for reading here cause an ABBA deadlock with
drm_unplug_srcu?

pvr_ioctl_create_context() holds drm_unplug_srcu via drm_dev_enter() across
pvr_context_create().  If init_fw_objs() fails after queues are created
(e.g. invalid static_context_state from userspace), the unwind path calls
pvr_queue_destroy() and takes reset_sem while drm_unplug_srcu is held.

Conversely, pvr_power_reset() holds reset_sem for writing and calls
pvr_device_lost() -> drm_dev_unplug() -> synchronize_srcu(&drm_unplug_srcu)
when a hard reset fails at err_device_lost:

CPU0                              CPU1
----                              ----
lock(&drm_unplug_srcu)
                                  lock(&pvr_dev->reset_sem)
lock(&pvr_dev->reset_sem)
                                  lock(&drm_unplug_srcu)

 *** DEADLOCK ***

CPU0: pvr_ioctl_create_context() -> pvr_context_create() ->
      pvr_context_destroy_queues() -> pvr_queue_destroy()
CPU1: pvr_power_reset() -> pvr_device_lost() -> drm_dev_unplug() ->
      drm_dev_synchronize_unplug()

Both the ioctl thread and the GPU reset thread then hang in uninterruptible
sleep, wedging reset_sem and blocking device unplug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rbrue-suez=
-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com?part=3D3
