Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD836606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rh83is8Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A53A10E8D0;
	Thu, 24 Dec 2026 01:46:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89C8F10E8D0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:46:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0EE3760098;
 Thu, 24 Dec 2026 01:46:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870C31F000D9;
 Thu, 24 Dec 2026 01:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798076810;
 bh=grSNpIrDNl7XpwFEnhHRTYt29XGut/YefRgcNaqhoBI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Rh83is8YhpA3AL0kzPFLDuDxbd+zmZhnYlLiq13MphrQy/pUASRsU1J0CnrE1D2m8
 kBWjgAu2t4LQsB4kzMFQkx+9bUOLzCZiVE9JlfhfRSmPz/+V1SseMH0gL59ycrLfvU
 yC2gPBjslrRqYlEiyepcXJPgRrfMv6Q1lpkFpLHzqOSV1xb2PSViJwYXHIC9NDi+ul
 vOX3qsk7F0aSGgIqjXRNK66mKB/V4UNXCxaQtXeivTDpXeKQkBhZTbFLxMsGwmGXS4
 2alh8Swt6i4sQ/WqIYk0O441ORaJsZPPb8HoE1Rl7O3IRboKgL/+L+v8Vws42TwQJ1
 vb2aMfxfWhOFw==
Message-ID: <sashiko-outbox-286735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] drm/virtio: Fix silent error in vram_map_deferred()
To: "Dorinda Bassey" <dbassey@redhat.com>, dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
 "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224013529.3536069-1-dbassey@redhat.com>
References: <20261224013529.3536069-1-dbassey@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 01:46:50 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/virtio: sticky STATE_ERR in
  virtio_gpu_vram_map_deferred() breaks retries
- [Medium] drm/virtio: virtio_gpu_vram_map_deferred() writes map_state
  unlocked
- [Medium] drm/virtio: virtio_gpu_vram_map_deferred() leaves map_state
  stale on retry
- [Low] drm/virtio: missing Fixes trailer for commit 4c26e162947f
--

commit 4cd39231bad043ff33d54481fade18f09203e9af
Author: Dorinda Bassey <dbassey@redhat.com>

> drm/virtio: Fix silent error in vram_map_deferred()
>
> virtio_gpu_vram_map_deferred() discards the return value
> from virtio_gpu_vram_map(). If the map fails (e.g. blob
> larger than host_visible_region), map_state stays at
> STATE_INITIALIZING and the subsequent wait_event() in
> virtio_gpu_vram_mmap() hangs forever in uninterruptible
> sleep.
>
> Set map_state to STATE_ERR on failure so callers detect
> the error immediately.
>
> Signed-off-by: Dorinda Bassey <dbassey@redhat.com>

[Severity: Low]
This fixes a bug introduced when deferred mapping was added.  Should this
include:

  Fixes: 4c26e162947f ("drm/virtio: Extend blob UAPI with deferred-mapping =
hinting")

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virt=
io/virtgpu_vram.c
> index 01241ce4d07cd..20bba087e8f5f 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vram.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
> @@ -245,11 +245,16 @@ int virtio_gpu_vram_create(struct virtio_gpu_device=
 *vgdev,
> =20
>  void virtio_gpu_vram_map_deferred(struct virtio_gpu_object_vram *vram)
>  {
> +	int ret;
> +
>  	if (!(vram->base.blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
>  		return;
> =20
>  	mutex_lock(&map_lock);
> -	if (!drm_mm_node_allocated(&vram->vram_node))
> -		virtio_gpu_vram_map(&vram->base);
> +	if (!drm_mm_node_allocated(&vram->vram_node)) {
> +		ret =3D virtio_gpu_vram_map(&vram->base);
> +		if (ret)
> +			vram->map_state =3D STATE_ERR;
> +	}

[Severity: Medium]
Can leaving vram->map_state set to STATE_ERR break mmap() retries after a
transient -ENOSPC from drm_mm_insert_node()?

When virtio_gpu_vram_map() fails, vram->vram_node stays unallocated.  A
retry allocates vram_node, takes a GEM reference, and queues the map
command, but virtio_gpu_vram_mmap() still sees STATE_ERR and returns
-EINVAL, pinning the aperture space and reference until another kick.

Converting ret to STATE_ERR also collapses -ENOSPC and -ENOMEM into
-EINVAL instead of propagating the error like virtio_gpu_vram_create().
Returning ret from virtio_gpu_vram_map_deferred() and checking it in
virtio_gpu_vram_mmap() avoids modifying map_state on failure.

[Severity: Medium]
Should this write to vram->map_state take vgdev->host_visible_lock?

struct virtio_gpu_device documents host_visible_lock as protecting
map_state, and virtio_gpu_cmd_resource_map_cb() updates it under that
lock.  Two threads racing on mmap() of the same BO when mapping fails
trigger a data race on vram->map_state:

CPU0                                 CPU1
virtio_gpu_vram_mmap()
  virtio_gpu_vram_map_deferred()
    mutex_lock(&map_lock)
    virtio_gpu_vram_map() -> -ENOSPC
    vram->map_state =3D STATE_ERR
    mutex_unlock(&map_lock)
                                     virtio_gpu_vram_mmap()
                                       virtio_gpu_vram_map_deferred()
                                         mutex_lock(&map_lock)
                                         virtio_gpu_vram_map() -> -ENOSPC
  if (vram->map_state =3D=3D ...)            vram->map_state =3D STATE_ERR
                                           <-- data race

Commit "drm/virtio: Hold reservation lock in vram_mmap" later serializes
concurrent virtio_gpu_vram_mmap() calls on the same BO, though
virtio_gpu_vram_map_deferred() still omits host_visible_lock.

[Severity: Medium]
Does a successful retry of virtio_gpu_vram_map() leave vram->map_state
stuck at STATE_ERR?

When ret is 0 after an earlier failure, vram->map_state is not reset to
STATE_INITIALIZING, so virtio_gpu_vram_mmap() skips virtio_gpu_notify()
and returns -EINVAL.  Further mmap() calls see vram->vram_node allocated
and keep failing until another kick completes the queued map command.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224013529.3536=
069-1-dbassey@redhat.com?part=3D1
