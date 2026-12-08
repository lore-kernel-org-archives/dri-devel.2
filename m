Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EEF606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 06:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmHjMXLs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C07EF10E1F2;
	Tue,  8 Dec 2026 06:07:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5F7110E1F2
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 06:07:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5EE5140B68;
 Tue,  8 Dec 2026 06:07:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099231F0092B;
 Tue,  8 Dec 2026 06:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796710046;
 bh=MGShv1K3yFN6X4HcbmwSce4AgDMLofhRKPZ2tURXgdc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mmHjMXLsuk2PjRfMz3+TEYR0YHKjyFYekpyMoXTmUrH7YaMUTbKa5hvCkxyzuFFYX
 iSAeknmr5GFvEc57+/YiQo6z2sW/1Wa89j9N0NwWMGLwWtO+6QzPLfKEeU9GeQmNuY
 ZSa/Ky0peoW4yDncjwgx/Fv8HRKLoaBuCrHHf+WdMEkC26tsKCJ04rkK8AIgBroj0C
 4fmRtu8/ET4JofH0zCI69vn8EMtCtYzBWmVl+RF0G+ZHFcgsIckwML2yD+immWawzu
 Nuk2LCmpri/21SGU5D1IQ7BLGzhsm2AQUqEloynqnngptWCoLH8Jy3eHQ67/e1ACgm
 Xy8TrfYt9q1Bw==
Message-ID: <sashiko-outbox-255856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/2] drm/virtio: accumulate confirmed dumb-buffer
 damage
To: "Aditya Tipre" <tipreaditya@gmail.com>, dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
 "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261208053029.14359-2-tipreaditya@gmail.com>
References: <20261208053029.14359-1-tipreaditya@gmail.com>
 <20261208053029.14359-2-tipreaditya@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:07:25 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/virtio: virtqueue_kick() VM-exit runs under queue spinlocks
- [Medium] drm/virtio: virtio_gpu_damage_begin() chains history across
  tainted buffers
- [Medium] drm/virtio: missing NULL ctrlq.vq checks in drm_panic queue
  and notify paths
- [Low] drm/virtio: damage tracking enabled on 2D resource-blob devices
- [Low] drm/virtio: undisclosed bug fixes and PM/vq changes bundled in
  feature commit
- [Low] drm/virtio: untracked fallback in
  virtio_gpu_primary_plane_update() skips repair
--

commit b12b599594a4075a1e882d6a9e6644312e9729a3
Author: Aditya Tipre <tipreaditya@gmail.com>

> drm/virtio: accumulate confirmed dumb-buffer damage
>
> A damage clip describes changes since the previous plane update. When
> userspace rotates dumb framebuffers, the selected host resource can be
> several frames behind. The driver currently uploads the entire buffer
> on each switch.
>
> Keep the last eight plane updates and record which frame each host
> resource is known to contain. Union the intervening damage rectangles
> when the resource has a confirmed upload and the history covers its
> age. Fall back to a full upload when the driver cannot establish that
> relationship.
>
> Give each checked upload a private command ID and validate its control
> reply before recording the frame. Retiring a framebuffer invalidates
> any outstanding claim on its contents before userspace can reuse it.
> An explicit writer invalidates the old contents. Sharing an already
> tracked buffer requires a full repair before ordinary updates resume.
>
> For ordinary fenced submissions, publish the reservation fence only
> after the command enters the queue. A rejected submission leaves any
> earlier fence on the buffer visible to waiters.
>
> Enable the optimization with virtio_gpu.buffer_age=3D1. Limit it to
> linear native XRGB8888 dumb buffers on single-scanout software 2D
> devices. The default remains the existing upload policy.
>
> OpenAI Codex assisted with design and implementation.
>
> Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>

[Severity: Low]
Should the independent bug fixes and default-on virtqueue/PM changes in this
patch be split into separate commits or documented here?

Even with virtio_gpu.buffer_age=3D0, the diff fixes a hibernation
use-after-free in virtio_gpu_cmd_unref_resource() when no_cb is true and
replaces drm_atomic_helper_plane_create_state with
virtio_gpu_plane_create_state() to fix the initial state allocation size.

It also reworks default-on virtqueue teardown, PM freeze handling, and kick
locking.  Splitting the bug fixes and infrastructure changes into separate
commits would make review, bisection, and backporting cleaner.

[ ... ]

> diff --git a/drivers/gpu/drm/virtio/virtgpu_damage.c b/drivers/gpu/drm/vi=
rtio/virtgpu_damage.c
> new file mode 100644
> index 0000000000000..7fb815298536a
> --- /dev/null
> +++ b/drivers/gpu/drm/virtio/virtgpu_damage.c

[ ... ]

> +void virtio_gpu_damage_init(struct virtio_gpu_device *vgdev)
> +{
> +	vgdev->damage_epoch =3D 1;
> +	vgdev->damage_enabled =3D virtio_gpu_buffer_age && vgdev->num_scanouts =
=3D=3D 1 &&
> +		!vgdev->has_virgl_3d;
> +}

[Severity: Low]
Should virtio_gpu_damage_init() also check !vgdev->has_resource_blob?

On a 2D device with has_resource_blob, virtio_gpu_mode_dumb_create() makes
every dumb buffer a guest_blob, which virtio_gpu_damage_eligible() always
rejects.  Leaving damage_enabled true still attaches private fences and
damage_writers tracking in virtio_gpu_queue_ctrl_sgs() for no benefit.

[ ... ]

> +bool virtio_gpu_damage_begin(struct virtio_gpu_device *vgdev, u32 output,
> +			     struct virtio_gpu_plane_state *state,
> +			     const struct virtio_gpu_plane_state *old, bool modeset)
> +{
> +	struct virtio_gpu_damage_history *history =3D &vgdev->outputs[output].d=
amage;
> +	struct drm_framebuffer *fb =3D state->base.fb;
> +	bool accepted =3D false;
> +
> +	if (!vgdev->damage_enabled || !state->damage_eligible)
> +		return false;
> +	spin_lock(&vgdev->ctrlq.qlock);
> +	if (vgdev->damage_broken || vgdev->transfers_stopping)
> +		goto out;
> +	if (!history->valid || modeset || history->width !=3D fb->width ||
> +	    history->height !=3D fb->height ||
> +	    !virtio_gpu_damage_cookie_matches(vgdev, history, &old->damage_cook=
ie)) {
> +		virtio_gpu_damage_invalidate_locked(vgdev, output);
> +		history->width =3D fb->width;
> +		history->height =3D fb->height;
> +		history->valid =3D true;
> +	}
> +	if (vgdev->damage_broken || !virtio_gpu_damage_advance(vgdev, &history-=
>sequence))
> +		goto out;
> +	history->entries[history->sequence % VIRTIO_GPU_DAMAGE_HISTORY] =3D sta=
te->frame_damage;
> +	state->damage_cookie =3D (struct virtio_gpu_damage_cookie) {
> +		.device_epoch =3D vgdev->damage_epoch,
> +		.epoch =3D history->epoch,
> +		.sequence =3D history->sequence,
> +	};
> +	accepted =3D true;
> +out:
> +	spin_unlock(&vgdev->ctrlq.qlock);
> +	return accepted;
> +}

[Severity: Medium]
Can virtio_gpu_damage_begin() chain damage history across a tainted buffer
and corrupt subsequent clean frames?

When a tracked buffer bo_B is tainted (for example via PRIME export),
damage_repair lets it pass virtio_gpu_damage_eligible().  If Frame 1 stamps
clean bo_A at sequence 1 and Frame 2 flips to bo_B with external writes
outside clip D2, virtio_gpu_damage_begin() still records D2 at sequence 2.

When Frame 3 flips back to bo_A with damage D3, virtio_gpu_damage_plan()
uploads only D2 union D3 instead of a full frame, leaving stale host pixels.
An unused buffer tainted between atomic_check and atomic_update hits the
same bug because virtio_gpu_damage_write_locked() skips !bo->damage_used.

Breaking history chaining whenever bo->damage_tainted is set would prevent
subsequent clean frames from relying on clips from a tainted buffer.

[ ... ]

> diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virti=
o/virtgpu_kms.c
> index 0ec755c35050d..458caa4ee597f 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_kms.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_kms.c

[ ... ]

> +void virtio_gpu_del_vqs(struct virtio_gpu_device *vgdev)
> +{
> +	if (!vgdev->ctrlq.vq)
> +		return;
> +
> +	spin_lock(&vgdev->ctrlq.qlock);
> +	vgdev->ctrlq.vq =3D NULL;
> +	spin_unlock(&vgdev->ctrlq.qlock);
> +	spin_lock(&vgdev->cursorq.qlock);
> +	vgdev->cursorq.vq =3D NULL;
> +	spin_unlock(&vgdev->cursorq.qlock);
> +	vgdev->vdev->config->del_vqs(vgdev->vdev);
> +}

[Severity: Medium]
Can clearing vgdev->ctrlq.vq to NULL here cause a NULL pointer dereference
in the drm_panic path?

If virtgpu_restore() fails before virtio_gpu_find_vqs() succeeds, the DRM
device stays registered with ctrlq.vq set to NULL.  A later modeset still
succeeds and leaves plane->state->fb visible because the void command
wrappers ignore -ENODEV from virtio_gpu_queue_ctrl_sgs().

A subsequent panic (or drm_panic debugfs trigger) then passes
virtio_drm_get_scanout_buffer() and dereferences NULL vgdev->ctrlq.vq in
virtio_gpu_panic_queue_ctrl_sgs() and virtio_gpu_panic_notify().  Checking
READ_ONCE(vgdev->ctrlq.vq) in those three functions would prevent this.

[ ... ]

> diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/vir=
tio/virtgpu_plane.c
> index 20aa3d108ecfa..d983f44018a1e 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_plane.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_plane.c

[ ... ]

> @@ -268,19 +338,38 @@ static void virtio_gpu_primary_plane_update(struct =
drm_plane *plane,
>  		return;
>  	}
> =20
> -	if (!drm_atomic_helper_damage_merged(old_state, plane->state, &rect))
> -		return;
> -
>  	bo =3D gem_to_virtio_gpu_obj(plane->state->fb->obj[0]);
> -	if (bo->dumb)
> -		virtio_gpu_update_dumb_bo(vgdev, plane->state, &rect);
> -
> -	if (plane->state->fb !=3D old_state->fb ||
> -	    plane->state->src_w !=3D old_state->src_w ||
> -	    plane->state->src_h !=3D old_state->src_h ||
> -	    plane->state->src_x !=3D old_state->src_x ||
> -	    plane->state->src_y !=3D old_state->src_y ||
> -	    output->needs_modeset) {
> +	crtc_state =3D drm_atomic_get_new_crtc_state(state, plane->state->crtc);
> +	needs_scanout =3D plane->state->fb !=3D old_state->fb ||
> +			plane->state->src_w !=3D old_state->src_w ||
> +			plane->state->src_h !=3D old_state->src_h ||
> +			plane->state->src_x !=3D old_state->src_x ||
> +			plane->state->src_y !=3D old_state->src_y ||
> +			output->needs_modeset;
> +	tracked =3D virtio_gpu_damage_begin(vgdev, output->index, vgstate,
> +		to_virtio_gpu_plane_state(old_state),
> +		crtc_state && drm_atomic_crtc_needs_modeset(crtc_state));
> +	if (tracked) {
> +		if (!virtio_gpu_update_damage(vgdev, vgstate, &rect)) {
> +			virtio_gpu_damage_invalidate(vgdev, output->index);
> +			virtio_gpu_update_dumb_bo(vgdev, plane->state, &rect);
> +		}
> +		/* A binding change still needs SET_SCANOUT and a valid flush. */
> +		if (!drm_rect_visible(&rect)) {
> +			if (!needs_scanout)
> +				return;
> +			rect =3D DRM_RECT_INIT(0, 0, plane->state->fb->width,
> +					     plane->state->fb->height);
> +		}
> +	} else {
> +		virtio_gpu_damage_invalidate(vgdev, output->index);
> +		if (!drm_atomic_helper_damage_merged(old_state, plane->state, &rect))
> +			return;
> +		if (bo->dumb)
> +			virtio_gpu_update_dumb_bo(vgdev, plane->state, &rect);
> +	}

[Severity: Low]
Can the untracked else branch skip a required full repair upload on a
same-FB commit?

If a concurrent same-FB commit runs while vgdev->transfers_stopping is set
(for instance during virtgpu_freeze() before virtio_gpu_transfer_suspend()
times out with -EBUSY), virtio_gpu_damage_begin() returns false.

Unlike the tracked fallback path, the else branch honors partial
FB_DAMAGE_CLIPS because ignore_damage_clips is false on same-FB updates,
leaving stale host pixels on scanout when a repair upload is needed.

[ ... ]

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index 21271966b05cd..032555c3d2d66 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vq.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vq.c

[ ... ]

> @@ -606,18 +723,14 @@ void virtio_gpu_panic_notify(struct virtio_gpu_devi=
ce *vgdev)
> =20
>  void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
>  {
> -	bool notify;
> -
>  	if (!atomic_read(&vgdev->pending_commands))
>  		return;
> =20
>  	spin_lock(&vgdev->ctrlq.qlock);
> -	atomic_set(&vgdev->pending_commands, 0);
> -	notify =3D virtqueue_kick_prepare(vgdev->ctrlq.vq);
> +	/* Already queued work still needs its kick while removal drains it. */
> +	if (vgdev->ctrlq.vq && atomic_xchg(&vgdev->pending_commands, 0))
> +		virtqueue_kick(vgdev->ctrlq.vq);
>  	spin_unlock(&vgdev->ctrlq.qlock);
> -
> -	if (notify)
> -		virtqueue_notify(vgdev->ctrlq.vq);
>  }

[ ... ]

> @@ -664,14 +778,11 @@ static void virtio_gpu_queue_cursor(struct virtio_g=
pu_device *vgdev,
>  			virtio_gpu_vbuf_ctrl_hdr(vbuf),
>  			vbuf->seqno);
> =20
> -		notify =3D virtqueue_kick_prepare(vq);
> +		virtqueue_kick(vq);
>  	}
> =20
>  	spin_unlock(&vgdev->cursorq.qlock);
> =20
> -	if (notify)
> -		virtqueue_notify(vq);
> -
>  	drm_dev_exit(idx);
>  }

[Severity: High]
Does calling virtqueue_kick() while holding ctrlq.qlock and cursorq.qlock
introduce a scalability regression on every submission and cursor update?

virtqueue_kick() calls virtqueue_notify() synchronously, so the hypervisor
VM-exit now runs under the queue spinlock even when virtio_gpu.buffer_age=
=3D0.
On hot-path submissions and cursor updates, this serializes concurrent
submitters and stalls dequeue and fence-signaling work across vCPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208053029.1435=
9-1-tipreaditya@gmail.com?part=3D1
