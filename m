Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744AE606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceunwjGt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D004911370A;
	Fri, 18 Dec 2026 14:01:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF5DB11370A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:01:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7356860CBA;
 Fri, 18 Dec 2026 14:01:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D291F000DB;
 Fri, 18 Dec 2026 14:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602482;
 bh=E4aIsDBAgWCQ5yxmV/6r/1Pq6TwpfTXyDtSJT9ZSERY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ceunwjGt1vG30dsP0BHo+1qPPfEz18IJAfDJCLD/wm787ID1oBOI3nOHJ2omxINUK
 T1eV7z84aORgEcSZA6zsq/8bUZuN4+xl6AuLbHSYiKjAfJx8Yx651lpz2NkASKQBBV
 LjXvFTyuhFO7u4DUbKFDl0oXAb9w71/17XZzO3OyRYslwTJ2GvHRz4rZyGj5zUDeDB
 cKSGNmqw4ELY2ek5HjmnMW1k+gLmC8bJ/tQUt5Z2MEe0iKZj9AZiMBC+0edHd6nxiu
 lIB9gNrxceQ7937HMBTRwJzMRoCKadJ5/bZy84cCxuHqx54Vd8BUdYLPP0ZoSbKB+F
 +7h9bZNtoh/EA==
Message-ID: <sashiko-outbox-277832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/20] drm/meson: introduce VPU pipeline framework
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-9-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-9-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:01:21 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/meson: unlocked plane->state read causes UAF in
  rebuild_plane_mask()
- [High] drm/meson: ignored RDMA errors wedge channel in
  pipeline_atomic_commit()
- [High] drm/meson: VSYNC trigger enum 0 programs
  RDMA_ACCESS_TRIGGER_STOP
- [Medium] drm/meson: rebuild_plane_mask() ignores plane visibility and
  CRTC active state
- [Medium] drm/meson: pipeline_destroy() runs fini_block() before
  stopping RDMA and IRQ
- [Medium] drm/meson: UAF in meson_rdma_irq() during
  meson_rdma_channel_unregister()
--

commit 9f2436aa03f2e35a60b583b16434871a37b4a271
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: introduce VPU pipeline framework

This commit introduces the VPU pipeline framework to manage display
hardware blocks through unified initialization, teardown, atomic check,
and atomic commit paths.

> diff --git a/drivers/gpu/drm/meson/meson_pipeline.c b/drivers/gpu/drm/mes=
on/meson_pipeline.c
> new file mode 100644
> index 0000000000000..df766a4f15354
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/meson_pipeline.c

[ ... ]

> +static void
> +meson_vpu_pipeline_rebuild_plane_mask(struct meson_vpu_pipeline_state *p=
ipe_state,
> +				      struct drm_atomic_commit *state,
> +				      struct drm_crtc *crtc)
> +{
> +	struct drm_plane *plane;
> +
> +	pipe_state->plane_mask =3D 0;
> +	list_for_each_entry(plane, &crtc->dev->mode_config.plane_list, head) {
> +		struct drm_plane_state *plane_state;
> +		unsigned int index =3D drm_plane_index(plane);
> +
> +		if (index >=3D MESON_MAX_PLANES)
> +			continue;
> +
> +		plane_state =3D drm_atomic_get_new_plane_state(state, plane);
> +		if (!plane_state)
> +			plane_state =3D plane->state;
> +
> +		if (plane_state && plane_state->crtc =3D=3D crtc && plane_state->fb) {
> +			pipe_state->plane_mask |=3D BIT(index);
> +			pipe_state->plane_info[index].enable =3D true;
> +			pipe_state->plane_info[index].fb =3D plane_state->fb;
> +		} else {
> +			pipe_state->plane_info[index].enable =3D false;
> +			pipe_state->plane_info[index].fb =3D NULL;
> +		}
> +	}
> +}

[Severity: High]
Can reading plane->state here without holding plane->mutex cause a
use-after-free?

When drm_atomic_get_new_plane_state() returns NULL, the plane is not part
of state and plane->mutex is not held.  A concurrent DRM_IOCTL_MODE_ATOMIC
commit updating a disabled plane acquires only plane->mutex (not
crtc->mutex), swaps plane->state, and frees the old drm_plane_state
immediately via kfree():

CPU0                                 CPU1
meson_vpu_pipeline_rebuild_plane_mask()
  plane_state =3D plane->state
                                     drm_mode_atomic_ioctl()
                                       drm_atomic_get_plane_state()
                                         lock(&plane->mutex)
                                       drm_atomic_helper_swap_state()
                                       unlock(&plane->mutex)
                                       drm_atomic_helper_plane_destroy_stat=
e()
                                         kfree(old_plane_state)
  if (plane_state->crtc =3D=3D crtc ...)
    <-- use-after-free

This also copies an unreferenced plane_state->fb pointer into
pipe_state->plane_info[index].fb.  Acquiring the plane state through
drm_atomic_get_plane_state() (or deriving active planes from locked CRTC
state) would ensure plane->mutex protects the read.

[Severity: Medium]
Should this check also account for plane_state->visible and the CRTC's
active state?

When a positionable plane is clipped completely offscreen,
drm_atomic_helper_check_plane_state() sets plane_state->visible to false
while leaving crtc and fb populated.  Similarly, meson_crtc_atomic_check()
runs when crtc_state->enable is true even if crtc_state->active is false
(DPMS off).

Leaving those planes set in plane_mask and block_mask causes
meson_vpu_pipeline_atomic_commit() to keep configuring and enabling
hardware blocks for offscreen geometry or an inactive CRTC instead of
disabling them.

[ ... ]

> +void meson_vpu_pipeline_destroy(struct meson_vpu_pipeline *pipe)
> +{
> +	int i;
> +
> +	if (!pipe->blocks)
> +		return;
> +
> +	for (i =3D pipe->num_blocks - 1; i >=3D 0; i--) {
> +		struct meson_vpu_block *block =3D &pipe->blocks[i];
> +
> +		if (block->initialized && block->ops && block->ops->fini_block)
> +			block->ops->fini_block(block);
> +		block->initialized =3D false;
> +	}
> +
> +	if (!IS_ERR_OR_NULL(pipe->rdma_handle)) {
> +		meson_rdma_channel_unregister(pipe->rdma_handle);
> +		pipe->rdma_handle =3D NULL;
> +	}
> +}

[Severity: Medium]
Should pipe->rdma_handle be unregistered before running
block->ops->fini_block()?

During driver unbind, drm_atomic_helper_shutdown() can leave the RDMA
channel armed for the next VSYNC without waiting for completion.  Calling
fini_block() first frees OSD and VD canvas IDs back to the shared
meson-canvas pool while the RDMA channel and its IRQ are still active,
allowing a VSYNC-triggered transfer to write registers for torn-down
blocks or reallocated canvases.

[Severity: Medium]
Can meson_rdma_channel_unregister() free the channel while
meson_rdma_irq() is still accessing it?

meson_rdma_channel_unregister() stops the channel and calls
synchronize_irq() before clearing rdma_dev->channels[ch->id] and
channel_bitmap, then calls kfree(ch) with no further synchronize_irq().
Because meson_rdma_channel_stop() only disables future triggers and
meson_rdma_irq() is registered with IRQF_SHARED, an in-flight RDMA burst
completing (or a shared interrupt firing) after synchronize_irq() can race
with teardown:

CPU0                                 CPU1 (<hardirq>)
meson_rdma_channel_unregister()
  meson_rdma_channel_stop(ch)
  synchronize_irq(rdma_dev->irq)
                                     meson_rdma_irq()
                                       test_bit(id, rdma->channel_bitmap)
                                       ch =3D rdma->channels[id]
  rdma_dev->channels[ch->id] =3D NULL
  clear_bit(ch->id, ...)
  kfree(ch)
                                       spin_lock_irqsave(&ch->lock, flags)
                                         <-- use-after-free

Clearing rdma_dev->channels[ch->id] (using WRITE_ONCE() paired with
READ_ONCE() in meson_rdma_irq()) and channel_bitmap before calling
synchronize_irq() would prevent the handler from picking up a channel that
is being freed.

[ ... ]

> +void meson_vpu_pipeline_atomic_commit(struct meson_vpu_pipeline *pipe,
> +				      struct meson_vpu_pipeline_state *old_st,
> +				      struct meson_vpu_pipeline_state *new_st)
> +{
> +	u64 disable_mask, enable_mask;
> +	int i;
> +	struct meson_vpu_block *block;
> +
> +	disable_mask =3D old_st->block_mask & ~new_st->block_mask;
> +	enable_mask =3D new_st->block_mask & ~old_st->block_mask;
> +
> +	meson_rdma_start(pipe->rdma_handle);
> +
[ ... ]
> +	meson_rdma_channel_config(pipe->rdma_handle, MESON_RDMA_TRIGGER_VIU1_VS=
YNC,
> +				  true, false);
> +}

[Severity: High]
What happens here if meson_rdma_start() or meson_rdma_channel_config()
fails?

On any commit that queues zero RDMA entries (such as when both
old_st->block_mask and new_st->block_mask are 0), meson_rdma_start() moves
ch->state to RDMA_PENDING, and meson_rdma_channel_config() returns -EINVAL
on !buf->write_ptr without resetting ch->state back to RDMA_IDLE.  Because
the error is ignored and meson_rdma_channel_stop() is not called, the
channel stays wedged in RDMA_PENDING and every subsequent
meson_rdma_start() fails with -EBUSY, blocking all further display updates.

Separately, if meson_rdma_start() returns -EBUSY because the prior commit
is still RDMA_RUNNING awaiting VSYNC, continuing anyway appends writes
into an unreset pending buffer and silently drops the commit while DRM
advances to new_st, desynchronizing later block_mask transitions from
hardware.

[Severity: High]
Does passing MESON_RDMA_TRIGGER_VIU1_VSYNC program
RDMA_ACCESS_TRIGGER_STOP into RDMA_ACCESS_AUTO?

In enum meson_rdma_trigger_type, MESON_RDMA_TRIGGER_VIU1_VSYNC is 0 (a bit
index), whereas the hardware trigger field in RDMA_ACCESS_AUTO is a
bitmask where 0 is RDMA_ACCESS_TRIGGER_STOP and 1 is
RDMA_ACCESS_TRIGGER_VSYNC.  meson_rdma_channel_config() sets ch->state to
RDMA_RUNNING and passes trig directly to meson_rdma_set_trigger() without
converting via BIT(trig), so the first commit programs stop, never
triggers on VSYNC, never fires the completion IRQ, and leaves the channel
stuck in RDMA_RUNNING for all later commits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D9
