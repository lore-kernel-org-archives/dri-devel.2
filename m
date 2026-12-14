Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27FA606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coiz6fCb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5383E10E109;
	Mon, 14 Dec 2026 03:43:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F32210E037
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:42:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 08CF3602C3;
 Mon, 14 Dec 2026 03:42:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970491F00936;
 Mon, 14 Dec 2026 03:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797219772;
 bh=Wd2zpb9TkDD+axsiwRB1gcrCdiaK2J4tT0VRtYtgrCY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=coiz6fCb3BfTSiNBFGROylx/it1MFEc5AtBG35ZDsJY56ZxGczjzCDv9NhcGpJMRp
 3S+CjwOasz89EwbQ0lINJsJLgTsJ1QeZAqUPPk/C9OjWV52lFlT/a5EzSDsNiesw0W
 Rk7E++xdMjUF7f4+xZmCgN0Mps8K/JiQJvpZe2DKAH8t/CJsTCYGKXi/1LOM0YO20p
 b93zX/ee7dHEi7FZYdfL4N7VzhzuWvKCEPSbT5tvqmomAq39pnTlxyPNNnJFL4Yz5Q
 X+/Z9OEhQp2SV4WfeIvvct7oA/mBRYn2GhCVUGui2xAEYKCvdbxqxLosuFAJxQtc0W
 W5SsyPZxLTh0g==
Message-ID: <sashiko-outbox-267743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] [RFC] drm/udl: Defer damage upload to a plane
 damage worker
To: oushixiong1025@163.com
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214032712.270540-2-oushixiong1025@163.com>
References: <20261214032712.270540-1-oushixiong1025@163.com>
 <20261214032712.270540-2-oushixiong1025@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 03:42:52 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/udl: drm_plane_damage_worker_update() ignores
  FB_DAMAGE_CLIPS on flips
- [High] drm/udl: post-unplug commits re-arm damage_worker causing UAF
  on device free
- [High] drm/udl: deferred damage upload removes flip backpressure via
  fake vblank
- [Medium] drm/udl: unbounded mode timings truncate period_us and stall
  damage flushes
- [Medium] drm/udl: drm_plane_damage_worker_update() adds idle latency
  and halves 60Hz
- [Medium] drm/udl: damage_worker URBs race with CRTC enable, disable,
  DPMS, and suspend
- [Medium] drm/udl: deferred fb reads break atomic flip ownership and
  DIRTYFB semantics
- [Medium] drm/udl: dropping shadow-plane helper skips prepare-time fb
  vmap validation
- [Medium] drm/udl: damage worker merges disjoint clips into one
  bounding box
- [Medium] drm/udl: dropping shadow plane helpers causes per-flush
  vmap/vunmap churn
--

commit 2c334e0ca0a107611b8106ba1b7760e01ed3f4eb
Author: Shixiong Ou <oushixiong@kylinos.cn>

drm/udl: Defer damage upload to a plane damage worker

This commit converts udl to use drm_plane_damage_worker so USB damage
transfers run from a workqueue instead of atomic_update(), drops the
shadow-plane helpers, and cancels pending damage work on suspend and USB
teardown.

> diff --git a/drivers/gpu/drm/udl/udl_drv.c b/drivers/gpu/drm/udl/udl_drv.c
> index 1922988625eb0..11f202a6c5bbd 100644
> --- a/drivers/gpu/drm/udl/udl_drv.c
> +++ b/drivers/gpu/drm/udl/udl_drv.c
> @@ -29,6 +29,9 @@ static int udl_usb_suspend(struct usb_interface *interf=
ace,
>  	if (ret)
>  		return ret;
> =20
> +	/* Stop damage flushing before the USB device goes to sleep */
> +	drm_plane_damage_worker_cleanup(&udl->damage_worker);
> +
>  	udl_sync_pending_urbs(udl);
>  	return 0;
>  }

[Severity: Medium]
Can udl_damage_flush() submit pixel URBs concurrently with or after
UDL_BLANKMODE_POWERDOWN and mode register writes?

udl_usb_suspend() cancels the worker only after
drm_mode_config_helper_suspend() calls udl_crtc_helper_atomic_disable().
CRTC disable and enable never drain the worker, and plane disable in
drm_plane_damage_worker_update() uses non-sync cancel_delayed_work().

Control registers and pixel data share the same USB bulk OUT endpoint,
so an in-flight flush using the old stride can interleave with or arrive
after new mode and UDL_REG_BASE8BPP programming, corrupting SDRAM.

On DPMS-off (crtc_state->active false while crtc_state->enable stays
true), plane_state->visible stays true, so damage updates keep sending
pixel URBs to a powered-down display.  On CRTC enable, UDL_BLANKMODE_ON
also turns scanout on before the deferred initial upload runs.

Draining the worker synchronously in udl_crtc_helper_atomic_disable()
would prevent pixel URBs from racing with powerdown and mode switches.

[ ... ]

> diff --git a/drivers/gpu/drm/udl/udl_main.c b/drivers/gpu/drm/udl/udl_mai=
n.c
> index 17950fe3a0ec6..9e6aaf1a7b95c 100644
> --- a/drivers/gpu/drm/udl/udl_main.c
> +++ b/drivers/gpu/drm/udl/udl_main.c
> @@ -380,6 +380,9 @@ int udl_init(struct udl_device *udl)
> =20
>  int udl_drop_usb(struct udl_device *udl)
>  {
> +	/* No more damage flushes once the URB list is gone */
> +	drm_plane_damage_worker_cleanup(&udl->damage_worker);
> +
>  	udl_free_urb_list(udl);
> =20
>  	return 0;

[Severity: High]
Can an in-flight atomic commit re-arm udl->damage_worker after
udl_drop_usb() returns, causing a use-after-free of struct udl_device?

udl_primary_plane_helper_atomic_update() dropped drm_dev_enter(), and
drm_plane_damage_worker_update() does not check drm_dev_is_unplugged()
or hold a drm_device reference.  A nonblocking commit already queued on
system_dfl_wq holds its own drm_device reference and can run after
udl_drop_usb() finishes, or race with cancel_delayed_work_sync() before
worker->lock is taken:

CPU0 (USB disconnect)             CPU1 (commit_work)
udl_usb_disconnect()
  drm_dev_unplug(dev)
  udl_drop_usb(udl)
    ..._damage_worker_cleanup()
      cancel_delayed_work_sync()
                                  udl_primary_plane_helper_atomic_update()
                                    drm_plane_damage_worker_update()
                                      drm_framebuffer_get(fb)
                                      queue_delayed_work(...)
                                  drm_dev_put(dev)
drm_dev_release()
  drm_mode_config_cleanup()       <-- leaked fb WARN, frees fb
  kfree(udl)
                                  drm_plane_damage_worker_flush_work()
                                    worker->lock  <-- use-after-free

Without a drmm cleanup action, drm_mode_config_cleanup() warns on the
leaked worker->fb and frees it, and kfree(udl) frees the armed
delayed_work.  Guarding updates with drm_dev_enter() and registering a
drmm cleanup action would prevent this.

> diff --git a/drivers/gpu/drm/udl/udl_modeset.c b/drivers/gpu/drm/udl/udl_=
modeset.c
> index 02138457a97b2..3196ab5a7a0d1 100644
> --- a/drivers/gpu/drm/udl/udl_modeset.c
> +++ b/drivers/gpu/drm/udl/udl_modeset.c

[ ... ]

> @@ -282,38 +298,15 @@ static int udl_primary_plane_helper_atomic_check(st=
ruct drm_plane *plane,
>  static void udl_primary_plane_helper_atomic_update(struct drm_plane *pla=
ne,
>  						   struct drm_atomic_commit *state)
>  {
> -	struct drm_device *dev =3D plane->dev;
> -	struct drm_plane_state *plane_state =3D drm_atomic_get_new_plane_state(=
state, plane);
> -	struct drm_shadow_plane_state *shadow_plane_state =3D to_drm_shadow_pla=
ne_state(plane_state);
> -	struct drm_framebuffer *fb =3D plane_state->fb;
> +	struct udl_device *udl =3D to_udl(plane->dev);
>  	struct drm_plane_state *old_plane_state =3D drm_atomic_get_old_plane_st=
ate(state, plane);
> -	struct drm_atomic_helper_damage_iter iter;
> -	struct drm_rect damage;
> -	int ret, idx;
> -
> -	if (!fb)
> -		return; /* no framebuffer; plane is disabled */
> -
> -	ret =3D drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
> -	if (ret)
> -		return;
> -
> -	if (!drm_dev_enter(dev, &idx))
> -		goto out_drm_gem_fb_end_cpu_access;
> -
> -	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
> -	drm_atomic_for_each_plane_damage(&iter, &damage) {
> -		udl_handle_damage(fb, &shadow_plane_state->data[0], &damage);
> -	}
> -
> -	drm_dev_exit(idx);
> +	struct drm_plane_state *plane_state =3D drm_atomic_get_new_plane_state(=
state, plane);
> =20
> -out_drm_gem_fb_end_cpu_access:
> -	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
> +	drm_plane_damage_worker_update(&udl->damage_worker, old_plane_state,
> +				       plane_state);
>  }

[Severity: High]
Does drm_plane_damage_worker_update() discard FB_DAMAGE_CLIPS on every
page flip?

Unlike drm_atomic_helper_damage_iter_init(), which honors damage clips
across framebuffer flips, drm_plane_damage_worker_update() forces a
full-screen clip whenever old_plane_state->fb !=3D fb.

On double- or triple-buffered Wayland compositors, this is a regression
that turns small partial updates like a blinking cursor into full-screen
USB 2.0 transfers on every frame.

[Severity: High]
Does deferring damage upload remove flip backpressure and cause
flip-paced clients to spin?

udl has no vblank support, so drm_atomic_helper_fake_vblank() delivers
DRM_EVENT_FLIP_COMPLETE right after atomic_update() returns.
Previously, udl_get_urb() blocked once all 20 URBs were in flight,
providing backpressure that paced commits.

With atomic_update() returning in microseconds, compositors and DRM
clients that pace rendering on DRM_EVENT_FLIP_COMPLETE can submit
commits in an unthrottled loop, saturating CPU/GPU while discarding most
frames before the worker runs.

[Severity: Medium]
Can asynchronous framebuffer reads race with userspace or PRIME reuse
after DRM_EVENT_FLIP_COMPLETE?

Because udl_primary_plane_helper_atomic_update() returns immediately
without copying the damaged pixels or attaching a dma_resv read fence,
drm_atomic_helper_fake_vblank() signals flip completion for framebuffer
B while the worker may still be reading framebuffer A over USB.

Userspace or a PRIME exporter can then legally render into framebuffer A
during the flush, producing torn or corrupted frames.  Returning
immediately also breaks the documented blocking rate-limiting semantics
of drm_atomic_helper_dirtyfb() used by udl.

[Severity: Medium]
Does queuing delayed work for a full rounded-up refresh period add idle
latency and halve 60 Hz output?

In drm_plane_damage_worker_update_period(), usecs_to_jiffies() rounds a
60 Hz interval (16666 us) up to 17 ms at HZ=3D1000 or 20 ms at HZ=3D250/100.
Whenever !worker->scheduled, drm_plane_damage_worker_update() schedules
the work for now + period without tracking the last flush time.

Every idle interactive update is delayed by 17-20 ms before USB transfer
starts, and on steady 60 Hz commits every second frame arrives while
worker->scheduled is still true and overwrites the previous one,
reducing output to 30 Hz.

[Severity: Medium]
Does switching to drm_plane_damage_worker_update() regress USB bandwidth
for disjoint damage rectangles?

Commit fcc21447c798 ("drm/udl: Use damage iterator") moved udl to
per-clip iteration to avoid transferring unchanged areas over USB.
drm_plane_damage_worker_update() collapses clips with
drm_atomic_helper_damage_merged() and unions updates into one box.

Two small updates in opposite corners of a 1920x1080 display now expand
to a full-screen bounding box that udl_handle_damage() must read,
compress, and transmit over USB 2.0.

[Severity: Medium]
Can user-supplied mode timings truncate period_us in
drm_plane_damage_worker_update_period() and stall damage flushes?

udl_mode_config_mode_valid() checks only vdisplay * hdisplay against
sku_pixel_limit and does not bound mode->clock, htotal, or vtotal:

drivers/gpu/drm/drm_plane_damage_worker.c:drm_plane_damage_worker_update_pe=
riod() {
	...
	period_us =3D (u64)mode->htotal * mode->vtotal * 1000;
	do_div(period_us, mode->clock);

	WRITE_ONCE(worker->period,
		   max_t(unsigned long, usecs_to_jiffies(period_us), 1));
}

usecs_to_jiffies() takes a 32-bit unsigned int, silently truncating
values above UINT_MAX, while a valid low clock with large blanking can
arm the timer for up to 71.5 minutes (24.8 days on 32-bit HZ=3D1000).

Because drm_plane_damage_worker_update() never shortens an armed timer
while worker->scheduled is true, flushes stay stalled and worker->fb
remains pinned even after switching back to a normal 60 Hz mode.

Clamping period_us before usecs_to_jiffies() and calling
mod_delayed_work() when the period shrinks would avoid this.

>  static const struct drm_plane_helper_funcs udl_primary_plane_helper_func=
s =3D {
> -	DRM_GEM_SHADOW_PLANE_HELPER_FUNCS,
>  	.atomic_check =3D udl_primary_plane_helper_atomic_check,
>  	.atomic_update =3D udl_primary_plane_helper_atomic_update,
>  };

[Severity: Medium]
Does dropping DRM_GEM_SHADOW_PLANE_HELPER_FUNCS cause atomic commits
with unmappable framebuffers to falsely succeed?

Previously, .begin_fb_access validated drm_gem_fb_vmap() in
drm_atomic_helper_prepare_planes() before swapping state, returning an
error to userspace on failure.

Now the atomic commit succeeds and swaps plane state, and if
drm_gem_fb_vmap() fails later in drm_plane_damage_worker_flush_work()
(such as on a PRIME dma-buf without vmap support), the update is
silently dropped with no diagnostic, leaving the display stale or blank.

[Severity: Medium]
Does removing DRM_GEM_SHADOW_PLANE_HELPER_FUNCS cause a full-framebuffer
vmap/vunmap cycle on every damage flush?

With the shadow-plane helpers, plane->state held a vmap reference across
repeated updates to the same framebuffer, so drm_gem_shmem_vmap_locked()
hit its refcount fast path without remapping.

Now drm_plane_damage_worker_flush_work() calls drm_gem_fb_vmap() and
drm_gem_fb_vunmap() on each flush, driving vmap_use_count 0 -> 1 -> 0
for userspace dumb buffers and PRIME imports.  Every partial refresh
pins, maps, unmaps, and unpins the entire framebuffer, triggering lazy
vmap purges and cross-CPU TLB shootdowns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214032712.2705=
40-1-oushixiong1025@163.com?part=3D2
