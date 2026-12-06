Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD359606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvGidOeF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2979210E8B8;
	Sun,  6 Dec 2026 08:35:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 555AC10E8B8
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:35:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7453D60E48;
 Sun,  6 Dec 2026 08:35:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 128D11F0092B;
 Sun,  6 Dec 2026 08:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796546111;
 bh=BKcFzIRg1f+/yXsoNmJBe57QuHIpGA35uepgG3XLWlY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EvGidOeFXSrzyYEq3PckmM7WPcoA+GI5TsWgZHaxFiwDrn0rXgIyIfaz3xfgzt7i6
 JEA+MzqqoGStP0GXQ9vqkBWhaLzYrDbarjTup+rrrpAsvz0vhgyidpbpTfQJWb3FRp
 G/sHrlw7Af2AFr+Kh0fnwsCgtkok5+5Gbz1NR93gXWkC6l1KWfz7Yknl+uYVWE3w9P
 ldXd4xxTcAWI3Lk9iUT3x2+2UuLZiX9GLAhQQsKmNssa6kRGd5tNQTvEjxrtWdcviB
 Ey57xmVU2MZb/XUDbjfISepquRE6XlGXV5AV5PbDpnHuOsWqmAccvj8GFNZ+SvRFvN
 bUlybs777mYiQ==
Message-ID: <sashiko-outbox-252285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] drm/ms91xx: Add atomic modesetting and USB
 framebuffer transfers
To: "Ho Jie Feng" <hjf3108@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261206081017.109737-4-hjf3108@gmail.com>
References: <20261206081017.109737-1-hjf3108@gmail.com>
 <20261206081017.109737-4-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:35:10 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/ms91xx: URB use-after-free between ms91xx_stop_io() and
  disconnect
- [Medium] drm/ms91xx: ignored state allocation error in
  ms91xx_usb_probe()
- [Medium] drm/ms91xx: ignore_damage_clips set on fb change defeats
  damage tracking
- [Medium] drm/ms91xx: ms91xx_usb_suspend() skips ms91xx_stop_io() on
  error
- [Medium] drm/ms91xx: failed-frame damage dropped from second hardware
  buffer
- [Medium] drm/ms91xx: needs_reset can stay latched across skipped reset
  or resume
- [Medium] drm/ms91xx: order-5 kmalloc() without fallback in
  ms91xx_alloc_urbs()
- [Medium] drm/ms91xx: ms91xx_get_mode() fails to reject 3D and
  doublescan mode flags
--

commit 3bc60db76a0752d937436a334344071e5d085c39
Author: Ho Jie Feng <hjf3108@gmail.com>

drm/ms91xx: Add atomic modesetting and USB framebuffer transfers

This commit adds atomic modesetting, USB driver lifecycle hooks, and bulk
URB framebuffer streaming in UYVY format for MS91xx display adapters.

> diff --git a/drivers/gpu/drm/ms91xx/ms91xx_drv.c b/drivers/gpu/drm/ms91xx=
/ms91xx_drv.c
> new file mode 100644
> index 0000000000000..f19698fc9bf14
> --- /dev/null
> +++ b/drivers/gpu/drm/ms91xx/ms91xx_drv.c
> @@ -0,0 +1,497 @@

[ ... ]

> +static int ms91xx_usb_suspend(struct usb_interface *interface,
> +			      pm_message_t message)
> +{
> +	struct ms91xx_device *ms91xx =3D usb_get_intfdata(interface);
> +	int ret;
> +
> +	ret =3D drm_mode_config_helper_suspend(&ms91xx->drm);
> +	if (ret)
> +		return ret;
> +
> +	ms91xx_stop_io(ms91xx);
> +	return 0;
> +}

[Severity: Medium]
Can this early return leave active bulk URBs queued across system sleep?

During system sleep transitions, usb_suspend_both() ignores errors returned
by driver->suspend() and suspends the device anyway.  If
drm_mode_config_helper_suspend() fails (for example with -ENOMEM while
duplicating state), skipping ms91xx_stop_io() leaves in-flight URBs
submitted.  Calling ms91xx_stop_io() unconditionally before returning would
avoid that.

[ ... ]

> +static const struct ms91xx_mode *
> +ms91xx_get_mode(struct ms91xx_device *ms91xx,
> +		const struct drm_display_mode *mode)
> +{
> +	unsigned int i;
> +	int width =3D mode->hdisplay;
> +	int height =3D mode->vdisplay;
> +	int hz =3D drm_mode_vrefresh(mode);
> +
> +	for (i =3D 0; i < ms91xx->num_custom_modes; i++) {
> +		const struct ms91xx_mode *custom_mode =3D
> +			&ms91xx->custom_modes[i].mode;
> +
> +		if ((ms91xx->custom_modes[i].display_mode.flags ^ mode->flags) &
> +		    DRM_MODE_FLAG_INTERLACE)
> +			continue;
> +
> +		if (custom_mode->width =3D=3D width &&
> +		    custom_mode->height =3D=3D height &&
> +		    custom_mode->hz =3D=3D hz)
> +			return custom_mode;
> +	}
> +
> +	if (mode->flags & DRM_MODE_FLAG_INTERLACE)
> +		return NULL;

[Severity: Medium]
Should ms91xx_get_mode() reject DRM_MODE_FLAG_3D_MASK and
DRM_MODE_FLAG_DBLSCAN?

drm_mode_validate_flag() only runs during connector probing, not on
userspace atomic or SETCRTC modesets.  If userspace supplies a mode with
DRM_MODE_FLAG_3D_FRAME_PACKING, drm_atomic_helper_check_plane_state()
expands the plane height to vdisplay + vtotal via drm_mode_get_hv_timing(),
while ms91xx_crtc_atomic_enable() programs the adapter for ms_mode->height
and ms91xx_fb_send_rect() streams more rows than the hardware expects.

[ ... ]

> +	/*
> +	 * A mode set does change how the device interprets the framebuffer
> +	 * so ask for a full plane update for the first frame after one.
> +	 */
> +	new_plane_state->ignore_damage_clips =3D
> +		old_plane_state->fb !=3D new_plane_state->fb ||
> +		(crtc_state && drm_atomic_crtc_needs_modeset(crtc_state));

[Severity: Medium]
Does checking old_plane_state->fb !=3D new_plane_state->fb defeat
FB_DAMAGE_CLIPS on every page flip?

Double- and triple-buffered compositors swap framebuffers on every frame,
so this sets ignore_damage_clips and forces a full-screen UYVY conversion
and bulk transfer (around 4 MiB at 1080p) on every update.  Because ms91xx
uploads to a single per-CRTC target in the adapter rather than per-buffer
backing storage, only !old_plane_state->fb and modesets need to ignore
damage clips.

[ ... ]

> +		/*
> +		 * The device double buffers, so we need to send the update
> +		 * rects of the last two frames.
> +		 */
> +		ms91xx_merge_rects(&rect, &current_rect, &ms91xx->update_rect);
> +		drm_rect_intersect(&rect, &src);
> +		if (ms91xx_fb_send_rect(new_plane_state->fb,
> +				       &shadow_plane_state->data[0],
> +				       &shadow_plane_state->fmtcnv_state,
> +				       &rect, &src)) {
> +			/* In case of error, merge the rects to update later */
> +			ms91xx->update_rect =3D rect;
> +		} else {
> +			ms91xx->update_rect =3D current_rect;
> +		}

[Severity: Medium]
Does overwriting ms91xx->update_rect with current_rect after a recovery
transfer leave one of the adapter's double buffers stale?

If ms91xx_fb_send_rect() fails before submitting URBs (for instance with
-ENOMEM in drm_format_conv_state_reserve()), neither hardware buffer gets
that frame's damage and rect is saved in ms91xx->update_rect.  The next
successful transfer sends the merged rect to only one hardware buffer, and
overwriting ms91xx->update_rect with current_rect drops the failed frame's
region from the second buffer, causing stale pixels or flicker until it is
redrawn.

[ ... ]

> +	drm_mode_config_reset(dev);

[Severity: Medium]
Can ms91xx_usb_probe() leave plane->state, crtc->state, or
connector->state NULL if initial state allocation fails?

drm_mode_config_reset() discards -ENOMEM errors from atomic_create_state(),
so probe continues into drm_dev_register() and drm_client_setup(), which
will hit a NULL pointer dereference when duplicating atomic state.  Calling
drm_mode_config_create_initial_state() and checking its return value avoids
this.

[ ... ]

> diff --git a/drivers/gpu/drm/ms91xx/ms91xx_transfer.c b/drivers/gpu/drm/m=
s91xx/ms91xx_transfer.c
> new file mode 100644
> index 0000000000000..06a28e3ef5e90
> --- /dev/null
> +++ b/drivers/gpu/drm/ms91xx/ms91xx_transfer.c
> @@ -0,0 +1,257 @@

[ ... ]

> +static void ms91xx_reset(struct ms91xx_device *ms91xx, int error)
> +{
> +	if (atomic_xchg(&ms91xx->needs_reset, 1))
> +		return;
> +
> +	drm_err(&ms91xx->drm, "USB transfer failed: %d, resetting adapter\n",
> +		error);
> +	usb_queue_reset_device(ms91xx->intf);
> +}

[Severity: Medium]
Can ms91xx->needs_reset stay latched at 1 and permanently wedge transfers?

needs_reset is only cleared in ms91xx_alloc_urbs() during probe, relying on
usb_queue_reset_device() to unbind and re-probe the interface.  However, if
the device is suspended or usb_lock_device_for_reset() times out,
__usb_queue_reset_device() returns without resetting the device; likewise,
a reset across system sleep invokes .reset_resume (ms91xx_usb_resume())
without clearing needs_reset.  Once latched without a re-probe, every later
ms91xx_get_next_urb() returns -EIO until the adapter is replugged.

[ ... ]

> +void ms91xx_stop_io(struct ms91xx_device *ms91xx)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < MS91XX_NUM_URBS; i++)
> +		usb_kill_urb(ms91xx->transfers[i].urb);
> +}
> +
> +void ms91xx_free_urbs(struct ms91xx_device *ms91xx)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < MS91XX_NUM_URBS; i++) {
> +		usb_kill_urb(ms91xx->transfers[i].urb);
> +		usb_free_urb(ms91xx->transfers[i].urb);
> +		ms91xx->transfers[i].urb =3D NULL;
> +	}
> +}

[Severity: High]
Can ms91xx_stop_io() race with ms91xx_free_urbs() during USB disconnect and
cause a use-after-free on struct urb?

drm_dev_unplug() only waits for drm_dev_enter()/drm_dev_exit() sections,
and neither ms91xx_stop_io() nor its CRTC callers
ms91xx_crtc_atomic_enable() and ms91xx_crtc_atomic_disable() use
drm_dev_enter().  A concurrent atomic commit can acquire the modeset locks
after drm_atomic_helper_shutdown() drops them:

CPU0                              CPU1
ms91xx_usb_disconnect()
  drm_dev_unplug(dev)
  drm_atomic_helper_shutdown(dev)
                                  ms91xx_crtc_atomic_disable()
                                    ms91xx_stop_io(ms91xx)
  ms91xx_free_urbs(ms91xx)
    usb_free_urb(urb)
                                      usb_kill_urb(urb)  <-- use-after-free
    transfers[i].urb =3D NULL

Guarding ms91xx_stop_io() (or the CRTC enable/disable callbacks) with
drm_dev_enter()/drm_dev_exit() ensures drm_dev_unplug() drains URB users
before ms91xx_free_urbs() frees them.

[ ... ]

> +		buf =3D kmalloc(MS91XX_URB_BUF_SIZE, GFP_KERNEL);
> +		if (!buf)
> +			goto err_free_urbs;

[Severity: Medium]
Can allocating eight 128 KiB contiguous URB buffers with kmalloc() fail or
stall probe on fragmented systems?

On 4 KiB-page systems, 128 KiB is an order-5 allocation, above
PAGE_ALLOC_COSTLY_ORDER (order 3).  Because usb_reset_device() re-probes
the interface under memalloc_noio_save(), error recovery repeats all eight
order-5 allocations under GFP_NOIO with no fallback to smaller buffers or
scatter-gather, even though ms91xx_fb_send_rect() only needs room for one
header plus one scanline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206081017.1097=
37-1-hjf3108@gmail.com?part=3D3
