Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F10C606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mICfg9O1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08A0C10E037;
	Mon, 14 Dec 2026 03:44:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75A5D10E037
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:44:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A7AEE600C8;
 Mon, 14 Dec 2026 03:44:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438F01F00936;
 Mon, 14 Dec 2026 03:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797219848;
 bh=iG9jPh/zGcZwiUIL92VGyueVxdMw+XNsJcUal2b6lAk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mICfg9O18G3gtszTv4sJi6cXkdKF8DQ5ATdJM0dO9Uosu0V9rbQxQduUKGmF1Vv7H
 f5sffKhQpbRnVqweElr3JkxNIvDi+CJQgXed5DQlEKEntcpq+iJtHJZEIvTq8XnikB
 aRSrgd4ClqDD+itp8IWLE4oRX462osg4UHKKj+1A7aGarnBi3XUW6w5jpA6ldtHOXj
 WhmEiavYmbK9f0Cmd+PcexMwJpTuZWvYpf7eAxGWn+0XgdHHzvMX0g+gOb905korf8
 ILyZ9xgTef1tfdkrRhjPY4xp6me/xBDD/TTT6h3u2++USijaUd17U3Vo1waYyWOqFr
 d6Y0kIj+NHeOw==
Message-ID: <sashiko-outbox-267744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] [RFC] drm/plane-damage-worker: Add helper for
 deferred plane damage
To: oushixiong1025@163.com
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214032712.270540-1-oushixiong1025@163.com>
References: <20261214032712.270540-1-oushixiong1025@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 03:44:07 +0000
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
- [High] drm: drm_plane_damage_worker_update() async cancel races with
  disable
- [High] drm: drm_plane_damage_worker_update() merges clips across src
  viewport changes
- [High] drm: UAF and fb leak from update()/cleanup() race in plane
  damage worker
- [High] drm: drm_plane_damage_worker_update() discards damage clips on
  page flips
- [Medium] drm: damage worker ignores CRTC active state and modeset
  enable ordering
- [Medium] drm: drm_plane_damage_worker_flush_work() lacks dma_resv sync
  on fb switch
- [Medium] drm: truncation and timing bugs in
  drm_plane_damage_worker_update_period()
- [Medium] drm: full-period delay halves frame rate in
  drm_plane_damage_worker_update()
- [Low] drm: drm_plane_damage_worker_flush_work() silently drops damage
  on vmap error
- [Low] drm: missing linux/export.h include in drm_plane_damage_worker.c
--

commit 3b2aaced5ddecfbbf009d5bc9cffd9e188930c8f
Author: Shixiong Ou <oushixiong@kylinos.cn>

drm/plane-damage-worker: Add helper for deferred plane damage

This commit adds a plane damage worker helper that accumulates plane
damage rectangles and uploads them asynchronously from a workqueue,
paced to at most once per display refresh cycle.

> diff --git a/drivers/gpu/drm/drm_plane_damage_worker.c b/drivers/gpu/drm/=
drm_plane_damage_worker.c
> new file mode 100644
> index 0000000000000..3079c64695fb6
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_plane_damage_worker.c
> @@ -0,0 +1,267 @@

[ ... ]

> +#include <linux/container_of.h>
> +#include <linux/dma-direction.h>
> +#include <linux/iosys-map.h>
> +#include <linux/jiffies.h>
> +#include <linux/math64.h>
> +#include <linux/minmax.h>
> +#include <linux/spinlock.h>
> +#include <linux/workqueue.h>

[Severity: Low]
This file uses EXPORT_SYMBOL() but omits #include <linux/export.h>, which
triggers a W=3D2 warning from scripts/misc-check.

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

[Severity: Medium]
Can passing an unclamped u64 period_us to usecs_to_jiffies() silently
truncate or stall flushes for over an hour?

usecs_to_jiffies() takes an unsigned int, and drivers using
drm_crtc_helper_mode_valid_fixed() or a pixel-limit check do not constrain
mode->clock, htotal, or vtotal.  A userspace mode with a very low clock
and large totals can exceed UINT_MAX microseconds (wrapping modulo 2^32)
or arm the delayed work for up to ~71 minutes, freezing subsequent flushes
and pinning a framebuffer reference for that duration.

A few smaller issues in this calculation:
- The open-coded formula omits DRM_MODE_FLAG_INTERLACE,
  DRM_MODE_FLAG_DBLSCAN, and mode->vscan > 1, which drm_mode_vrefresh()
  accounts for.
- mode->clock is a signed int passed as a u32 divisor to do_div(), so the
  guard should check mode->clock <=3D 0.
- Returning early on a clockless mode leaves worker->period set to the
  previous mode's value instead of resetting it to
  DRM_PLANE_DAMAGE_WORKER_DEFAULT_PERIOD.

[ ... ]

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
Will a transient error from drm_gem_fb_begin_cpu_access() or
drm_gem_fb_vmap() silently drop the damage update?

Because worker->pending and worker->fb are cleared before mapping, and the
atomic commit has already returned 0 to userspace, an error here leaves
stale pixels on screen with no log message or retry.

Separately, the doc comment in include/drm/drm_plane_damage_worker.h says
the worker operates on GEM framebuffers via drm_gem_fb_vmap(), without
noting that the backend's vmap must pin the backing object (unlike
drm_gem_ttm_vmap(), which expects pinning to happen in prepare_fb).

> +	worker->flush(worker, fb, data, &clip);
> +
> +	drm_gem_fb_vunmap(fb, map);
> +out_end_cpu_access:
> +	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
> +out_dev_exit:
> +	drm_dev_exit(idx);
> +out_put_fb:
> +	drm_framebuffer_put(fb);
> +}

[Severity: Medium]
Can userspace recycle a replaced framebuffer for GPU DMA writes while
worker->flush() is still reading it?

When a second atomic commit flips the plane from fb1 to fb2,
drm_plane_damage_worker_update() switches worker->fb to fb2 without
waiting for an in-flight flush of fb1, and commit 2 immediately signals
flip_done.  Under the KMS page-flip ABI, userspace may then submit GPU
DMA writes to fb1, overlapping the worker's CPU reads inside
drm_gem_fb_begin_cpu_access(DMA_FROM_DEVICE) ..
drm_gem_fb_end_cpu_access().  Because no read dma_fence is attached to
fb1's dma_resv and the switch does not wait on the running flush, this
violates dma-buf coherency rules and can tear or corrupt the upload.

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
Can a race between drm_plane_damage_worker_update() and
drm_plane_damage_worker_cleanup() cause a use-after-free on device unplug
and leak a framebuffer reference?

drm_plane_damage_worker_update() has no drm_dev_enter() or stopped-state
guard, and calls queue_delayed_work() after dropping worker->lock.
drm_plane_damage_worker_init() also registers no drmm cleanup action.  On
hot-unplug, drm_ioctl() checks drm_dev_is_unplugged() without holding SRCU
across the commit, so an in-flight atomic commit can still call
drm_plane_damage_worker_update() concurrently with or after cleanup():

CPU0                                    CPU1
drm_dev_unplug()
drm_plane_damage_worker_cleanup()
  cancel_delayed_work_sync(&work)
  lock(&worker->lock)
  pending =3D false; fb =3D NULL
  scheduled =3D false
  unlock(&worker->lock)
                                        drm_plane_damage_worker_update()
                                          lock(&worker->lock)
                                          drm_framebuffer_get(fb)
                                          pending =3D true; scheduled =3D t=
rue
                                          unlock(&worker->lock)
                                          queue_delayed_work(...)
drm_dev_release()
  drm_mode_config_cleanup()             <-- WARN_ON(!list_empty(fb_list))
  kfree(dev->managed.final_kfree)
                                        delayed_work_timer_fn()
                                          ...  <-- use-after-free

The same race can also re-arm worker->work after cleanup() during suspend
if update() drops worker->lock just before cleanup() runs and calls
queue_delayed_work() after cleanup() returns.  Guarding update() with a
stopped flag under worker->lock (or drm_dev_enter() plus a drmm cleanup
action) and queuing work while holding worker->lock would close both
windows.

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
Should this use cancel_delayed_work_sync() instead of
cancel_delayed_work()?

If drm_plane_damage_worker_flush_work() is already running when the plane
is disabled, cancel_delayed_work() returns immediately while
worker->flush() is still performing bus I/O, allowing CRTC disable or
mode-buffer teardown to run concurrently with active transfers.  It also
lets a stale worker desynchronize worker->scheduled across a disable and
re-enable:

CPU0                                    CPU1 (system_long_wq)
                                        drm_plane_damage_worker_flush_work()
                                          (paused before worker->lock)
drm_plane_damage_worker_update(disable)
  lock(&worker->lock)
  pending =3D false; scheduled =3D false
  unlock(&worker->lock)
  cancel_delayed_work(&worker->work)
drm_plane_damage_worker_update(fb2)
  lock(&worker->lock)
  fb =3D fb2; pending =3D true
  scheduled =3D true
  unlock(&worker->lock)
  queue_delayed_work(..., period)
                                          lock(&worker->lock)
                                          scheduled =3D false  <-- desynced
                                          steals and flushes fb2 early

In addition, the header documentation only tells drivers to call
drm_plane_damage_worker_cleanup() on suspend and teardown, but drivers
that define .atomic_disable or use DRM_PLANE_COMMIT_ACTIVE_ONLY skip
atomic_update() on plane or CRTC disable, leaving worker->work armed and
worker->fb referenced on a disabled pipeline.

[Severity: Medium]
Does this path miss DPMS off and modeset enable ordering under default
drm_atomic_helper_commit_tail()?

drm_atomic_helper_check_plane_state() sets plane_state->visible from
crtc_state->enable rather than crtc_state->active, so during DPMS off
(enable=3Dtrue, active=3Dfalse) plane_state->visible remains true and
plane_state->fb stays non-NULL.  Because this check ignores
plane_state->crtc->state->active, commits while DPMS is off continue
scheduling flushes to powered-off hardware.

Also, default drm_atomic_helper_commit_tail() runs
drm_atomic_helper_commit_planes() before
drm_atomic_helper_commit_modeset_enables(), so arming worker->work from
atomic_update() can let worker->flush() fire before crtc->atomic_enable()
finishes powering on and configuring the display.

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
FB_DAMAGE_CLIPS on every double- or triple-buffered page flip?

Standard Wayland and X11 compositors alternate framebuffers on every
commit.  As documented in drm_plane_enable_fb_damage_clips(),
FB_DAMAGE_CLIPS carries frame damage for per-plane upload targets like
USB/SPI displays, so swapping worker->fb while accumulating the reported
damage clips (as gud_fb_queue_damage() does) preserves partial updates.
Short-circuiting to a full-screen upload on every fb change saturates the
slow serial bus on small UI updates.

> +	spin_lock_irqsave(&worker->lock, flags);
> +	if (worker->pending && worker->fb =3D=3D fb && !full_update) {
> +		drm_plane_damage_worker_accumulate(worker, &clip);
> +	} else {
> +		if (worker->pending) {
> +			old_fb =3D worker->fb;
> +			worker->pending =3D false;
> +			worker->fb =3D NULL;
> +		}
> +		drm_framebuffer_get(fb);
> +		worker->fb =3D fb;
> +		worker->clip =3D clip;
> +		worker->pending =3D true;
> +	}

[Severity: High]
Can drm_plane_damage_worker_accumulate() produce a clip outside the active
plane_state->src viewport when panning or shrinking the mode on the same
framebuffer?

When old_plane_state->fb =3D=3D fb and plane_state->src changes,
drm_atomic_helper_damage_merged() treats the change as a full update
bounded to the new plane_src, but full_update here remains false.  If a
previous flush for fb is still pending, accumulating the stale
worker->clip with the new clip yields coordinates outside the current
viewport and potentially larger than the active display mode, which can
overflow mode-sized staging buffers in serial display drivers (such as
MIPI DBI).  Setting full_update when !drm_rect_equals(&plane_state->src,
&old_plane_state->src) avoids merging stale coordinates.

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
Does delaying every newly scheduled flush by a full worker->period halve
the sustained frame rate for refresh-paced compositors?

usecs_to_jiffies() rounds up, so a 60 Hz mode (16666 us) produces a 17 ms
(HZ=3D1000) or 20 ms (HZ=3D250/100) period, strictly longer than the 16.67 =
ms
refresh interval.  Frame 1 then arrives before Frame 0's timer expires
and overwrites it; after the flush runs, Frame 2 arms another full period
delay and gets overwritten by Frame 3, dropping every other frame (30 fps
instead of 60 fps) and adding a full-period stall to idle-to-active
updates.  Tracking a next-flush jiffies deadline and scheduling with only
the remaining delay keeps the same once-per-refresh cap without dropping
alternate frames or stalling idle updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214032712.2705=
40-1-oushixiong1025@163.com?part=3D1
