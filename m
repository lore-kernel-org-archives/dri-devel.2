Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563FC606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2382Snd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB82810E9B3;
	Mon,  7 Dec 2026 07:14:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CC1C10E9B3
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 07:14:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A71B743849;
 Mon,  7 Dec 2026 07:14:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1151F0093B;
 Mon,  7 Dec 2026 07:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796627648;
 bh=nOqr+PZW4uKkRSfPKrzfae40nZm5fGFavNl9TZmnZyg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d2382SndAAWTdW7VGZmRhYwwkNByQiFUimJ0SMC9iM6Rd9fK0dZEgUP2JyYCcPUck
 nQRRhKb/HyD3qZrryLOrUpSHgwvLfNlvRpIxO/wMGrCOWhf1zDHPKpBcEmiUN2oBHQ
 xSU1j5aQaHMpAUcR+GYfWww584T16Yk9d3fXraEMZ/+r4ptCD2jnn4uj1TnxfvwUBi
 2L+0zfHVNBfW5ZPp97ds6jqh/HmUKl5BKKDli1FFP//cW3FLI+SBFiL6Ojd8yfbMhB
 JZoL9/0CaW50v52axBdu2lT3Xai+499SNKeXo1SHJy2ZofD9JzzlaiDEd70AUd6FgI
 MC06hFqspaEaA==
Message-ID: <sashiko-outbox-253459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/virtio: release vbuf->objs on control queue
 submission failure
To: "Bin Luo" <luob87709@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261207065318.514-3-luob87709@gmail.com>
References: <20261207065318.514-1-luob87709@gmail.com>
 <20261207065318.514-3-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:14:07 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/virtio: missing Fixes trailer for commit a46991b334f6
--

commit 47fda7044f0a37b55cf4727dda04e875433bfea2
Author: Bin Luo <luob87709@gmail.com>

> drm/virtio: release vbuf->objs on control queue submission failure
>
> Callers of virtio_gpu_queue_ctrl_buffer() and
> virtio_gpu_queue_fenced_ctrl_buffer() that attach a GEM object array to
> vbuf->objs transfer ownership of that reference array to the submission
> path and do not free vbuf->objs on error.
>
> When virtio_gpu_queue_ctrl_sgs() aborts because drm_dev_enter() fails or
> vgdev->vqs_released is set during device unplug, it unlocks the
> reservation objects (if fenced) and calls free_vbuf(), but never calls
> virtio_gpu_array_put_free(vbuf->objs).  Similarly, when vmalloc_to_sgt()
> fails in virtio_gpu_queue_fenced_ctrl_buffer(), both vbuf and vbuf->objs
> are leaked.
>
> Under concurrent userspace submissions (such as
> DRM_IOCTL_VIRTGPU_TRANSFER_TO_HOST) during PCI unbind, leaking
> vbuf->objs pins the GEM objects past device removal and triggers:
>
>   Memory manager not clean during takedown.
>   WARNING: drivers/gpu/drm/drm_mm.c:965 at drm_mm_takedown+0x40/0x60
>   Call Trace:
>    drm_managed_release+0x155/0x450
>    drm_dev_put.part.0+0x94/0xe0
>    virtio_dev_remove+0xbf/0x1f0
>
> Fix this by saving vbuf->objs before freeing vbuf and releasing it with
> virtio_gpu_array_put_free() (after drm_dev_exit() where applicable) on
> all three error paths, and freeing vbuf in the !sgt error path.
>
> Found and reproduced on v7.4-rc4 in QEMU KVM under concurrent
> DRM_IOCTL_VIRTGPU_TRANSFER_TO_HOST traffic and PCI driver unbind/bind
> (46/46 cycles triggered drm_mm_takedown() before the fix; 0/119 cycles
> after).
>
> Fixes: b1df3a2b24a9 ("drm/virtio: add drm_driver.release callback.")
> Fixes: e1218b8c0cc1 ("drm/virtio: Use vmalloc for command buffer allocati=
ons.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
The vgdev->vqs_released abort path in virtio_gpu_queue_ctrl_sgs() was
introduced separately without releasing vbuf->objs.  Should this also
include:

  Fixes: a46991b334f6 ("drm/virtio: abort virtqueue wait on device removal =
to avoid hung task")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207065318.514-=
1-luob87709@gmail.com?part=3D2
