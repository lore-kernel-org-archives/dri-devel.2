Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4460F606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULdBeeYx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A30AD10E13F;
	Mon, 28 Dec 2026 06:27:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F6B010E13F
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:27:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 235B543BC8;
 Mon, 28 Dec 2026 06:27:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF0F71F000D9;
 Mon, 28 Dec 2026 06:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798439236;
 bh=t4pHqihenJIKJMkAgzeKyaRjrkxbJKMztM6WnF3vEpA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ULdBeeYxaXb78aHmitBuJOLFl9Oc/ncDakmvSIwdye0waYIR5Ko2w4wmqfpkxGE38
 En52KvH9AXFt2BF8Xd8jlfeSSEKeV50YQYahB6eQoUV7h8GsObx480MwUm59T+aRKm
 rSoBKmytBNYT7FPW+VIgSJ3MqNElKN4pvCs37JUYmgbb0V7xf1dxK0L1JnUC7u1Xkh
 X7GcU8RB9ZwVKMor2sNrW/ESdjidhLeixGz/69JGlIsy8mOxE2GXuMsAAlpFAOU4X/
 kE3VTNR4byk0C/U38UUEEKgkZ7jcfdWvvjtNJ5LyMCF8tC8huhYpj0fTOg88DrCnTU
 83w96bKa6k97w==
Message-ID: <sashiko-outbox-290062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] [RFC] drm/plane-damage-worker: Add helper for
 deferred plane damage
To: oushixiong1025@163.com
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228061040.414278-1-oushixiong1025@163.com>
References: <20261228061040.414278-1-oushixiong1025@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:27:15 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm: race and post-cleanup re-activation UAF in
  drm_plane_damage_worker
- [High] drm: unsynchronized damage flushes on disable, DPMS off, and
  modesets
- [High] drm: full-period delayed_work halves refresh rate and adds
  latency
- [High] drm: forced full-plane upload drops FB_DAMAGE_CLIPS on fb swap
- [Medium] drm: stale clip accumulation across src changes in plane
  damage worker
- [Medium] drm: worker->scheduled race between damage update() and
  flush_work()
- [Medium] drm: u64 period truncation and unclamped delay in
  update_period()
- [Low] drm: broken refresh-period calculation in
  drm_plane_damage_worker
- [Low] drm: silent damage drop on CPU access or vmap failure in
  flush_work()
- [Low] drm: sleepable drm_framebuffer_put() contradicts worker update()
  docs
--

commit 2a6634d4f89819e515ffcafc968384e0232733e4
Author: Shixiong Ou <oushixiong@kylinos.cn>

drm/plane-damage-worker: Add helper for deferred plane damage

This commit adds a drm_plane_damage_worker helper that accumulates plane
damage rectangles during atomic updates and flushes the merged bounding
box asynchronously from a delayed workqueue at most once per display
refresh cycle.

> diff --git a/drivers/gpu/drm/drm_plane_damage_worker.c b/drivers/gpu/drm/=
drm_plane_damage_worker.c
> new file mode 100644
> index 0000000000000..3079c64695fb6
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_plane_damage_worker.c

[ ... ]

> +static void drm_plane_damage_worker_update_period(struct drm_plane_damag=
e_worker *worker,
> +						  const struct drm_plane_state *plane_state)
> +{
> +	const struct drm_display_mode *mode;
> +	u64 period_us;
> +
> +	if (!plane_state->crtc || !plane_state->crtc->state)
> +		return;
> +
> +	mode =3D &plane_state->crtc->state->adjusted_mode;
> +	if (!mode->clock || !mode->htotal || !mode->vtotal)
> +		return;
> +
> +	/* period =3D htotal * vtotal / pixel-clock, in microseconds */
> +	period_us =3D (u64)mode->htotal * mode->vtotal * 1000;
> +	do_div(period_us, mode->clock);
> +
> +	WRITE_ONCE(worker->period,
> +		   max_t(unsigned long, usecs_to_jiffies(period_us), 1));
> +}

[Severity: Low]
Should this reuse drm_mode_vrefresh() or account for DRM_MODE_FLAG_INTERLAC=
E,
DRM_MODE_FLAG_DBLSCAN, and mode->vscan?  Without those adjustments, interla=
ced
modes pace at half rate and double-scan or multi-scan modes pace too fast.

Also, returning early when clock, htotal, or vtotal is zero leaves
worker->period set to the previous mode's interval instead of restoring
DRM_PLANE_DAMAGE_WORKER_DEFAULT_PERIOD.

[Severity: Medium]
Can passing the unclamped u64 period_us to usecs_to_jiffies() truncate the
delay or stall damage uploads for over an hour?

usecs_to_jiffies() takes an unsigned int, while drm_mode_validate_basic()
allows userspace modes with clock =3D 1 kHz and htotal/vtotal up to 65535. =
 A
custom mode from a DRM master can either wrap period_us modulo 2^32 down to
1 jiffy or arm worker->work for ~66 minutes (or MAX_JIFFY_OFFSET), stalling
flushes and keeping worker->fb pinned.  Clamping period_us to a sensible
maximum before calling usecs_to_jiffies() would avoid both.

[ ... ]

> +	spin_lock_irqsave(&worker->lock, flags);
> +	worker->scheduled =3D false;
> +	if (!worker->pending) {
> +		spin_unlock_irqrestore(&worker->lock, flags);
> +		return;
> +	}
> +	fb =3D worker->fb;
> +	clip =3D worker->clip;
> +	worker->pending =3D false;
> +	worker->fb =3D NULL;
> +	spin_unlock_irqrestore(&worker->lock, flags);
> +
> +	if (!drm_dev_enter(worker->dev, &idx))
> +		goto out_put_fb;
> +
> +	ret =3D drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
> +	if (ret)
> +		goto out_dev_exit;
> +
> +	ret =3D drm_gem_fb_vmap(fb, map, data);
> +	if (ret)
> +		goto out_end_cpu_access;

[Severity: Low]
Should failures from drm_gem_fb_begin_cpu_access() and drm_gem_fb_vmap() be
logged (for example with drm_err_ratelimited()) instead of being silently
ignored?  Because worker->pending is already cleared before these calls, a
transient vmalloc failure or unmappable imported dma-buf permanently drops
the damage rectangle with no indication to userspace or the kernel log.

[ ... ]

> +void drm_plane_damage_worker_cleanup(struct drm_plane_damage_worker *wor=
ker)
> +{
> +	struct drm_framebuffer *fb =3D NULL;
> +	unsigned long flags;
> +
> +	cancel_delayed_work_sync(&worker->work);
> +
> +	spin_lock_irqsave(&worker->lock, flags);
> +	if (worker->pending) {
> +		fb =3D worker->fb;
> +		worker->pending =3D false;
> +		worker->fb =3D NULL;
> +	}
> +	worker->scheduled =3D false;
> +	spin_unlock_irqrestore(&worker->lock, flags);
> +
> +	if (fb)
> +		drm_framebuffer_put(fb);
> +}

[Severity: High]
Can a concurrent or in-flight drm_plane_damage_worker_update() re-arm
worker->work after drm_plane_damage_worker_cleanup() returns, causing a
use-after-free on the device struct embedding worker?

Non-blocking atomic commits run atomic_update() asynchronously on
system_dfl_wq, and drm_plane_damage_worker_update() neither checks
drm_dev_enter() nor a stopped flag and calls queue_delayed_work() after
dropping worker->lock:

CPU0                              CPU1
drm_plane_damage_worker_update()
  lock(&worker->lock)
  worker->pending =3D true
  worker->scheduled =3D true
  unlock(&worker->lock)
                                  drm_plane_damage_worker_cleanup()
                                    cancel_delayed_work_sync(&worker->work)
                                    lock(&worker->lock)
                                    worker->pending =3D false
                                    worker->scheduled =3D false
                                    unlock(&worker->lock)
                                    drm_framebuffer_put(fb)
  queue_delayed_work(...)
                                  drm_dev_release()
                                    drm_managed_release()  (frees worker)
<timer fires>
  delayed_work_timer_fn()         <-- use-after-free on worker

The same window exists if update() runs between cancel_delayed_work_sync()
and spin_lock_irqsave() in cleanup(), or after cleanup() returns.  In the
latter case worker->fb also stays pinned until drm_mode_config_cleanup()
hits WARN_ON(!list_empty(&dev->mode_config.fb_list)) and forcibly frees fb,
leading to a double free when flush_work() runs.

[ ... ]

> + * This function must be called in a context that can schedule a worker.

[Severity: Low]
Does drm_plane_damage_worker_update() actually require sleepable process
context rather than any context that can schedule a worker?

Both the disable path and the framebuffer-replacement path call
drm_framebuffer_put(old_fb) directly; when dropping the final reference,
drm_framebuffer_cleanup() takes mutex_lock(&dev->mode_config.fb_lock).
Either the kernel-doc should require process context (and spin_lock() would
suffice) or the framebuffer put needs to be deferred.

[ ... ]

> +	if (!fb || !plane_state->visible) {
> +		spin_lock_irqsave(&worker->lock, flags);
> +		if (worker->pending) {
> +			old_fb =3D worker->fb;
> +			worker->pending =3D false;
> +			worker->fb =3D NULL;
> +		}
> +		worker->scheduled =3D false;
> +		spin_unlock_irqrestore(&worker->lock, flags);
> +		cancel_delayed_work(&worker->work);
> +		if (old_fb)
> +			drm_framebuffer_put(old_fb);
> +		return;
> +	}

[Severity: High]
Can worker->flush() run concurrently with or after plane disable, DPMS off,
and modesets?

On plane disable, cancel_delayed_work() does not wait for an in-flight
drm_plane_damage_worker_flush_work() to finish, and drivers that implement
funcs->atomic_disable bypass atomic_update() altogether.  During DPMS off
(crtc_state->enable true, active false), plane_state->visible remains true
so this branch is skipped, while drm_atomic_helper_commit_tail_rpm() skips
atomic_update() completely under DRM_PLANE_COMMIT_ACTIVE_ONLY, leaving
pending flushes armed against powered-down or runtime-suspended hardware.

In addition, drm_atomic_helper_commit_modeset_disables() runs before
drm_atomic_helper_commit_planes(), so mode changes and CRTC disables race
with queued or running flushes.  Because flush_work() calls
drm_gem_fb_begin_cpu_access() and drm_gem_fb_vmap() (acquiring dma_resv
fences and locks), callers cannot safely use cancel_delayed_work_sync() from
atomic commit tails without risking a dma_fence signaling deadlock.

[ ... ]

> +	if (!old_plane_state || old_plane_state->fb !=3D fb) {
> +		full_update =3D true;
> +		drm_plane_damage_worker_full_clip(plane_state, &clip);
> +	} else if (!drm_atomic_helper_damage_merged(old_plane_state,
> +						    plane_state, &clip)) {
> +		return;
> +	}

[Severity: High]
Does forcing full_update whenever old_plane_state->fb !=3D fb discard
FB_DAMAGE_CLIPS on every page flip of double- and triple-buffered
compositors?

As documented in drm_plane_enable_fb_damage_clips(), FB_DAMAGE_CLIPS
describes damage since the previous plane update regardless of whether the
attached framebuffer changed.  Treating every framebuffer swap as a
full-plane upload turns small incremental updates into full-screen transfers
over USB or SPI on every frame; calling drm_atomic_helper_damage_merged()
first and merging pending damage across fb swaps (as gud_fb_queue_damage()
does) preserves incremental uploads.

> +	spin_lock_irqsave(&worker->lock, flags);
> +	if (worker->pending && worker->fb =3D=3D fb && !full_update) {
> +		drm_plane_damage_worker_accumulate(worker, &clip);

[Severity: Medium]
Can worker->clip expand beyond plane_state->src when the source viewport
changes on the same framebuffer while a prior flush is pending?

drm_atomic_helper_damage_iter_init() treats a change in plane_state->src as
a full update bounded to the new viewport, but here full_update stays false
when old_plane_state->fb =3D=3D fb.  If a commit shrinks the display mode or
pans plane_state->src on the same fb before the pending flush runs,
drm_plane_damage_worker_accumulate() unions the old and new viewports into
an oversized clip that worker->flush() cannot re-clip because it does not
receive plane_state.

[ ... ]

> +	if (!worker->scheduled) {
> +		worker->scheduled =3D true;
> +		schedule =3D true;
> +		period =3D READ_ONCE(worker->period);
> +	}
> +	spin_unlock_irqrestore(&worker->lock, flags);
> +
> +	if (schedule)
> +		queue_delayed_work(system_long_wq, &worker->work, period);

[Severity: Medium]
Can worker->scheduled get out of sync with the delayed_work timer state when
update() races with flush_work()?

Because cancel_delayed_work() and queue_delayed_work() run outside
worker->lock while flush_work() unconditionally clears worker->scheduled on
entry, an already-dequeued flush_work() can interleave with a disable and
re-enable:

kworker                           CPU1
(Commit 1 timer expires,
 work dequeued)
                                  drm_plane_damage_worker_update() (disable)
                                    lock(&worker->lock)
                                    worker->scheduled =3D false
                                    unlock(&worker->lock)
                                    cancel_delayed_work()  (returns false)
                                  drm_plane_damage_worker_update() (fb2)
                                    lock(&worker->lock)
                                    worker->fb =3D fb2
                                    worker->pending =3D true
                                    worker->scheduled =3D true
                                    unlock(&worker->lock)
                                    queue_delayed_work()   (arms timer)
drm_plane_damage_worker_flush_work()
  lock(&worker->lock)
  worker->scheduled =3D false       <-- clears flag while timer is armed
  fb =3D worker->fb  (fb2)          <-- flushes fb2 immediately

Both cancel_delayed_work() and queue_delayed_work() are IRQ-safe and can be
called under worker->lock, which also removes the need for a separate
worker->scheduled flag.

[Severity: High]
Does unconditionally delaying every new schedule by a full worker->period
halve the effective refresh rate on vsync-paced commit streams?

usecs_to_jiffies() rounds strictly upward (17 ms at HZ=3D1000 and 20 ms at
HZ=3D250/100 for a 60 Hz mode), so worker->period is strictly longer than o=
ne
refresh interval T.  Commit 1 at t =3D 0 schedules a flush for t =3D period
(> T), coalescing commit 2 at t =3D T; commit 3 at t =3D 2T then sleeps ano=
ther
full period and coalesces commit 4, cutting throughput to 30 Hz and adding
a full period of latency to idle interactive updates.

Tracking the timestamp of the last flush and scheduling with the remaining
time until last_flush + period (or 0 if already elapsed) preserves full
refresh rate and avoids idle latency while still capping bursts to once per
refresh cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228061040.4142=
78-1-oushixiong1025@163.com?part=3D1
