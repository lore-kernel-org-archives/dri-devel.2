Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE210606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efAZ+HYj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C76110E873;
	Tue, 29 Dec 2026 19:02:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9F2F10E873
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 19:01:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E81D0602BE;
 Tue, 29 Dec 2026 19:01:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6F51F000D9;
 Tue, 29 Dec 2026 19:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798570918;
 bh=q8RAmdO62gX4FWOG75BltTKtrsodQw+GC8SFFd0JKwo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=efAZ+HYjm082Tar8u97pjxJFNKlMk+LRQ+WNR1nMtW+RrwMU08LXsY21aJOggZuOc
 iWGwV8/hCdS1/3qGmLjKsVpFXSxI76c+Jz0feoPT6G+3epIYnZIur4OZuB4ix6RSJo
 bqJLHwkm1/HPAbcr1BCTpiuUJXDSuPJLmRpyod8oCdjFEqjpVcItzees50ZPPkNw8C
 k/0okhuDxyHwZPDqcJfbJf8LFndWrRnKWBow+Zfmct5dS/rQyEcBQwgt3eewTtkCb+
 BiMcOxB8wCGySrE33tX6HtgMjt3LjTBrBor3YV1ZvKoFmUwAB1pLUbTrUvcvi/Mg6B
 9uMGTJMtRmk2Q==
Message-ID: <sashiko-outbox-291958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/4] drm/virtio: stop the queues before deleting them
 on suspend
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229184237.3310076-3-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
 <20261229184237.3310076-3-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 19:01:58 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/virtio: extra qlock contention in
  virtio_gpu_queue_has_room() wait loop
--

commit 9cd0a161ca386e5212ec2b558f84c109bca1f14c
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: stop the queues before deleting them on suspend

This commit stops the cursor and control virtqueues under their locks during
suspend so workers cannot enqueue commands while the queues are being reset
or deleted, and reopens them on resume.  It also protects lockless virtqueue
kicks with RCU and checks for free queue space under qlock while waiting.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index 9899b91db3af0..81d60cb18eed3 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vq.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vq.c

[ ... ]

> +/* The virtqueue can be deleted and replaced while a caller sleeps. */
> +static bool virtio_gpu_queue_has_room(struct virtio_gpu_queue *vgvq,
> +				      unsigned int num_elem)
> +{
> +	bool ret;
> +
> +	spin_lock(&vgvq->qlock);
> +	ret =3D vgvq->stopped || vgvq->vq->num_free >=3D num_elem;
> +	spin_unlock(&vgvq->qlock);
> +
> +	return ret;
> +}

[ ... ]

> @@ -484,11 +546,20 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_=
gpu_device *vgdev,
>  again:
>  	spin_lock(&vgdev->ctrlq.qlock);
> =20
> +	if (vgdev->ctrlq.stopped) {
> +		spin_unlock(&vgdev->ctrlq.qlock);
> +		drm_dev_exit(idx);
> +		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
> +		return -ENODEV;
> +	}
> +
> +	vq =3D vgdev->ctrlq.vq;
>  	if (vq->num_free < elemcnt) {
>  		spin_unlock(&vgdev->ctrlq.qlock);
>  		virtio_gpu_notify(vgdev);
>  		wait_event(vgdev->ctrlq.ack_queue,
> -			   vq->num_free >=3D elemcnt || vgdev->vqs_released);
> +			   virtio_gpu_queue_has_room(&vgdev->ctrlq, elemcnt) ||
> +			   vgdev->vqs_released);

[Severity: Medium]
Can taking vgvq->qlock inside virtio_gpu_queue_has_room() introduce extra
qlock contention when the virtqueues saturate?

wait_event() evaluates its condition before sleeping, after
prepare_to_wait_event(), and again on wakeup, adding at least three extra
qlock round-trips per sleep/wake cycle before virtio_gpu_queue_ctrl_sgs()
and virtio_gpu_queue_cursor() immediately re-acquire qlock.

Because wait_event() uses non-exclusive waiters, wake_up() in
virtio_gpu_dequeue_ctrl_func() wakes all blocked submitters at once.  Under
saturated multi-threaded workloads, woken threads contend on ctrlq.qlock
with dequeue reclamation and virtio_gpu_notify().

Since virtgpu_freeze() already calls synchronize_rcu() before clearing vq
and deleting the virtqueues, could virtio_gpu_queue_has_room() check
stopped and vq->num_free under rcu_read_lock() instead of taking qlock?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229184237.3310=
076-1-wahidzk0091@gmail.com?part=3D2
