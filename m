Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C693606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hC3pK+ji
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A102110E95A;
	Mon, 28 Dec 2026 06:28:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 375FE10E476
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:28:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 07E5C406EA;
 Mon, 28 Dec 2026 06:28:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF6881F000D9;
 Mon, 28 Dec 2026 06:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798439308;
 bh=ARd5emnBOKbKZ9YHaHpUUS1TUdcMwK14HARAdqXhZs8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hC3pK+jiSHwo1+q5rWw4joWEadopxGgdnEU+eLjIucssOI0zgQxPc4SisVmt9SYF7
 UwmczXhiHgL8zxzDi3L1d/swJ7dvQqxktJS/eBMBcA0tJTN9jw7dGG6coaPNIimaZ7
 bW73aNBpqfzadUA8YS1Sm5XgxCjMURnOjveYW5mdZcsLXWx7Nmrc6rHXMpabnpnPTe
 t8z9JE50IYKNtoePFPvyWbGd5r+rEEEGdY8mjQOupnKWfRd79SfyLCR8Q45f06CxeU
 VtAZhxqXee+PvugEZO4JhuzgnTyqQCH3FbC9AKA5HZt16VBkbzufhtDsZa7XqLfJoL
 DJeA9L0it7QRg==
Message-ID: <sashiko-outbox-290063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] [RFC] drm/udl: Defer damage upload to a plane
 damage worker
To: oushixiong1025@163.com
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228061040.414278-2-oushixiong1025@163.com>
References: <20261228061040.414278-1-oushixiong1025@163.com>
 <20261228061040.414278-2-oushixiong1025@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:28:28 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/udl: full-screen upload forced on fb swap ignoring
  FB_DAMAGE_CLIPS
- [High] drm/udl: UAF of udl_device and fb leak on unplug in
  atomic_update()
- [Medium] drm/udl: stale damage accumulated across plane src change
  with same fb
- [Medium] drm/udl: unconditional full-period delay adds latency and
  halves 60 Hz rate
- [Medium] drm/udl: deferred damage worker reads framebuffer after flip
  completion
- [Medium] drm/udl: framebuffer vmap failures are silently ignored after
  atomic commit
- [Medium] drm/udl: CRTC unblanks display before delayed initial
  framebuffer upload
- [Medium] drm/udl: async damage worker races with CRTC modeset and usb
  suspend
- [Medium] drm/udl: DPMS-off commits schedule delayed damage uploads
  after powerdown
- [Medium] drm/udl: damage worker merges disjoint clips into one
  bounding box
- [Medium] drm/udl: per-flush vmap/vunmap churn and TLB shootdowns after
  refactor
- [Low] drm/udl: 64-to-32-bit period_us truncation and unbounded delay
  from user mode
--

commit 770eda79c626636e4c79bd9ab5f0ca4657ad0d48
Author: Shixiong Ou <oushixiong@kylinos.cn>

drm/udl: Defer damage upload to a plane damage worker

This commit converts udl to drm_plane_damage_worker so USB damage transfers
run from a delayed workqueue instead of synchronously in atomic_update(),
drops the shadow-plane state, and cancels pending work on suspend and USB
disconnect.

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
Can an in-flight udl_damage_flush() race with CRTC disable/enable and USB
suspend on the shared bulk endpoint?

In udl_usb_suspend(), drm_plane_damage_worker_cleanup() runs after
drm_mode_config_helper_suspend() has already called
udl_crtc_helper_atomic_disable() and submitted UDL_BLANKMODE_POWERDOWN.
During normal modesets as well, udl_crtc_helper_atomic_disable() does not
stop the worker, and drm_plane_damage_worker_update() only calls
asynchronous cancel_delayed_work() on plane disable:

CPU0 (commit_tail)               kworker (system_long_wq)
udl_crtc_helper_atomic_disable() udl_damage_flush()
  udl_submit_urb(POWERDOWN)        udl_handle_damage(old_fb)
udl_primary_plane_..._update()       udl_submit_urb(old pixels)
  cancel_delayed_work()
udl_crtc_helper_atomic_enable()      udl_submit_urb(old pixels)
  udl_submit_urb(new mode + ON)        <-- races with mode/powerdown

An active flush can therefore keep submitting old-geometry pixel URBs after
powerdown or concurrently with new mode programming, corrupting VRAM and
contending for the bounded URB pool.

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
Can a concurrent or nonblocking atomic commit re-arm udl->damage_worker
after udl_drop_usb() returns, causing a use-after-free of struct udl_device
and a framebuffer leak?

udl_primary_plane_helper_atomic_update() removed drm_dev_enter() and
drm_dev_exit(), so drm_dev_unplug() no longer waits for in-flight plane
updates via synchronize_srcu(), and drm_plane_damage_worker_update() does
not check unplug state.  A nonblocking commit running on system_dfl_wq can
re-queue worker->work after udl_drop_usb() finishes cleanup:

CPU0 (USB disconnect)            CPU1 (commit_work)
drm_dev_unplug(dev)
udl_drop_usb(udl)
  drm_plane_damage_worker_cleanup()
                                 udl_primary_plane_helper_atomic_update()
                                   drm_plane_damage_worker_update()
                                     drm_framebuffer_get(fb)
                                     queue_delayed_work(&worker->work)
drm_dev_release()
  drm_mode_config_cleanup()      <-- WARN_ON leaked fb, frees fb
  kfree(udl)
                                 drm_plane_damage_worker_flush_work()
                                   spin_lock(&worker->lock)
                                     <-- use-after-free

The same race also occurs when drm_plane_damage_worker_update() drops
worker->lock before calling queue_delayed_work(), and udl_usb_probe() does
not clean up damage_worker if drm_dev_register() fails.  Because
udl_modeset_init() registers no drmm cleanup action for damage_worker,
drm_dev_release() can forcibly free the leaked framebuffer and kfree(udl)
while the work item is still queued or running.

Guarding drm_plane_damage_worker_update() with drm_dev_enter()/drm_dev_exit=
()
and registering a drmm cleanup action before drm_mode_config_cleanup() would
close this window.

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
Does this regression break FB_DAMAGE_CLIPS for double- and triple-buffered
compositors?

drm_plane_damage_worker_update() sets full_update =3D true and calls
drm_plane_damage_worker_full_clip() whenever old_plane_state->fb !=3D fb,
without inspecting plane_state->fb_damage_clips.  Previously,
drm_atomic_helper_damage_iter_init() honored FB_DAMAGE_CLIPS across
framebuffer swaps; now every page flip compresses and uploads the entire
framebuffer over USB 2.0, saturating CPU and USB bandwidth.

[Severity: Medium]
Can changing plane_state->src while reusing the same framebuffer cause
udl_handle_damage() to upload pixels outside the new source rectangle and
CRTC mode?

In drm_plane_damage_worker_update(), full_update is only set when
!old_plane_state || old_plane_state->fb !=3D fb.  When plane_state->src
changes on the same framebuffer (such as shrinking the CRTC mode on an
existing fb) while a prior flush is pending, drm_atomic_helper_damage_merge=
d()
returns the new plane_src, but full_update stays false and
drm_plane_damage_worker_accumulate() merges it with the stale worker->clip.
udl_handle_damage() then writes scanlines beyond the reprogrammed mode and
8bpp base address, corrupting the display.

[Severity: Medium]
Does always queuing worker->work with a full worker->period delay add a
frame of idle latency and halve steady 60 Hz output to ~30 Hz?

drm_plane_damage_worker_update() does not track the last flush time and
always delays an idle worker by worker->period, so isolated updates like
cursor motion or keystrokes wait an entire refresh period before USB
transfer starts.  In addition, drm_plane_damage_worker_update_period()
computes worker->period via usecs_to_jiffies(), rounding a 60 Hz period
(16666 us) up to 17 ms at HZ=3D1000 and 20 ms at HZ=3D250/HZ=3D100, so every
second frame in a 60 Hz stream arrives while the timer is still armed and
gets coalesced.

[Severity: Medium]
Can deferred reads in drm_plane_damage_worker_flush_work() tear or corrupt
frames when userspace reuses a framebuffer after flip completion?

udl uses the default drm_atomic_helper_commit_tail() without hardware
vblank, so drm_atomic_helper_fake_vblank() delivers DRM_EVENT_FLIP_COMPLETE
and drm_atomic_helper_commit_hw_done() signals completion as soon as
udl_primary_plane_helper_atomic_update() returns.  A double-buffered
compositor can immediately overwrite the previous framebuffer while an
in-flight udl_damage_flush() is still reading it over USB 2.0, and
immediate fake-vblank completion removes commit backpressure so flip-driven
compositors submit frames uncapped while intermediate frames are dropped.

[Severity: Medium]
Does delaying the initial frame upload cause udl_crtc_helper_atomic_enable()
to unblank the display before valid pixels reach VRAM?

drm_atomic_helper_commit_tail() runs commit_planes before
commit_modeset_enables.  Previously, udl_primary_plane_helper_atomic_update=
()
submitted the initial pixel URBs on the FIFO bulk pipe before
udl_crtc_helper_atomic_enable() submitted UDL_BLANKMODE_ON; now even an
initial modeset or resume upload is delayed by worker->period, leaving the
unblanked display showing uninitialized or stale-resolution VRAM for at
least one refresh period plus USB transfer time.

[Severity: Medium]
Do DPMS-off commits schedule delayed full-screen USB uploads after the
display has been powered down?

When userspace sets CRTC ACTIVE=3D0 with enable=3D1 and a framebuffer still
attached, plane_state->visible remains true (it is derived from
crtc_state->enable, not crtc_state->active) and fb_damage_clips is cleared.
Because udl calls drm_atomic_helper_commit_planes(dev, state, 0) without
DRM_PLANE_COMMIT_ACTIVE_ONLY, drm_plane_damage_worker_update() bypasses its
!fb || !plane_state->visible cancel path and schedules a full-screen USB
transfer after udl_crtc_helper_atomic_disable() has sent
UDL_BLANKMODE_POWERDOWN.

[Severity: Medium]
Does collapsing disjoint damage clips into a single bounding box regress
USB 2.0 bandwidth compared to per-clip iteration?

Commit fcc21447c798 ("drm/udl: Use damage iterator") switched udl to
drm_atomic_for_each_plane_damage() so disjoint updates would not transmit
large unchanged regions over USB 2.0.  drm_plane_damage_worker_update()
uses drm_atomic_helper_damage_merged() and
drm_plane_damage_worker_accumulate(), expanding disjoint updates (such as
opposite screen corners) into a single bounding rectangle that
udl_handle_damage() compresses and transfers in full.

[Severity: Low]
Can a user-supplied display mode truncate period_us or stall damage flushes
with an arbitrarily long workqueue delay?

udl_mode_config_mode_valid() only bounds vdisplay * hdisplay and does not
constrain mode->clock, htotal, or vtotal.  In
drm_plane_damage_worker_update_period(), period_us can exceed UINT_MAX and
silently truncate when passed to usecs_to_jiffies(const unsigned int u), or
schedule worker->work for up to MAX_JIFFY_OFFSET, stalling flushes and
pinning worker->fb.  Clamping period_us to a reasonable maximum before
calling usecs_to_jiffies() would avoid both issues.

>  static const struct drm_plane_helper_funcs udl_primary_plane_helper_func=
s =3D {
> -	DRM_GEM_SHADOW_PLANE_HELPER_FUNCS,
>  	.atomic_check =3D udl_primary_plane_helper_atomic_check,
>  	.atomic_update =3D udl_primary_plane_helper_atomic_update,
>  };

[Severity: Medium]
Does removing DRM_GEM_SHADOW_PLANE_HELPER_FUNCS cause framebuffer vmap
failures to succeed silently from userspace's perspective?

Previously, drm_gem_begin_shadow_fb_access() called drm_gem_fb_vmap() during
drm_atomic_helper_prepare_planes() before state swap, failing the atomic
commit if a framebuffer (such as a PRIME-imported dma-buf without kernel
vmap support) could not be mapped.  Now drm_gem_fb_vmap() runs
asynchronously in drm_plane_damage_worker_flush_work(), where any failure
silently drops the flush without logging, leaving the display blank or
frozen and preventing compositor fallback.

[Severity: Medium]
Does dropping DRM_GEM_SHADOW_PLANE_HELPER_FUNCS introduce per-flush
vmap()/vunmap() churn and cross-CPU TLB shootdowns on same-framebuffer
updates?

With shadow plane helpers, begin_fb_access() mapped the new state before
end_fb_access() unmapped the old one, keeping shmem->vmap_use_count >=3D 1
across repeated commits on the same framebuffer and hitting the fast
refcount_inc_not_zero() path.  Without a plane-level vmap reference, every
flush in drm_plane_damage_worker_flush_work() cycles vmap_use_count
0 -> 1 -> 0, pinning and mapping the entire framebuffer and then unmapping
and unpinning it, feeding lazy vmap purges and broadcast kernel TLB
shootdowns (or full dma_buf_vmap()/dma_buf_vunmap() on PRIME buffers).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228061040.4142=
78-1-oushixiong1025@163.com?part=3D2
