Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD8B606A682
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvKAas4x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20C63112403;
	Wed,  9 Dec 2026 16:06:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5095F112403
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:06:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C9DD36254E;
 Wed,  9 Dec 2026 16:06:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704D11F0092B;
 Wed,  9 Dec 2026 16:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796832377;
 bh=ThOobuks1z7IH2ZniYGUPx/M4OmfSuFWCPXnORr6iso=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nvKAas4x5XwrB+yDrUMu3nU/mbotPcAT6WNbweyqSMe+AdN8B80X/91ytNX5TP03d
 7H/0mb2KCWsbmiZfl5F0l57WF07Oq+vktTj/duXY0j+51ibYfyL9hlUekmR7Cxv01x
 z9eIqpJ0BxyEst31Qp6QN8WwRkf3kQ2HtC33Ylp7RcG9ZiqIYk8+A2GBMeSJNcJ3Cu
 0A3eEihkUl/hgUNjI+tod7lpKESYThbr7S4DuEYer4rEU09oIZ6f95e2qUrdByazav
 BJWqT4J9T+bKYxxXz6Xj+rcS8C0uCEk3GwgXDombR+t/Rn80u+U38giqtJiw1Ig13d
 YHh44PLAFtE9A==
Message-ID: <sashiko-outbox-259138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/vkms: stop the composer before the vblank state is
 released
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209154734.552453-1-oaroraetimis@gmail.com>
References: <20261209154734.552453-1-oaroraetimis@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:06:17 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/vkms: open fd or commit can re-enable composer after
  vkms_destroy()
- [Medium] drm/vkms: writeback cleanup_work races with vkms_destroy()
  causing UAF
- [Medium] drm/vkms: deadlock from calling drm_crtc_vblank_put() under
  out->lock
--

commit 9599d496e7ff0a37d2120a4b45f62528bd5013ad
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: stop the composer before the vblank state is released

This commit disables the composer for each CRTC in vkms_destroy() before
devres releases the DRM device, and moves drm_crtc_vblank_put() inside
out->lock in vkms_set_composer().

> diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/=
vkms_composer.c
> index 7a6a7875520ca..85e8ce8153078 100644
> --- a/drivers/gpu/drm/vkms/vkms_composer.c
> +++ b/drivers/gpu/drm/vkms/vkms_composer.c
> @@ -808,10 +808,9 @@ void vkms_set_composer(struct vkms_output *out, bool=
 enabled)
>  	spin_lock_irq(&out->lock);
>  	old_enabled =3D out->composer_enabled;
>  	out->composer_enabled =3D enabled;
> -	spin_unlock_irq(&out->lock);
> -
>  	if (old_enabled)
>  		drm_crtc_vblank_put(&out->crtc);
> +	spin_unlock_irq(&out->lock);
>  }

[Severity: Medium]
Can calling drm_crtc_vblank_put() while holding out->lock cause a 3-CPU
deadlock when drm.vblankoffdelay < 0?

With vblank_offdelay < 0, drm_vblank_put() synchronously invokes
vblank_disable_fn() and acquires dev->vbl_lock.  If a modeset re-enables
the CRTC while a vblank hrtimer callback is still running, the three CPUs
lock up with interrupts disabled:

CPU0                     CPU1                      CPU2
----                     ----                      ----
lock(&out->lock)
                         lock(&dev->vbl_lock)
                                                   <hardirq> hrtimer active
                         spin on hrtimer_active()
lock(&dev->vbl_lock)
                                                   lock(&out->lock)

 *** DEADLOCK ***

CPU0: vkms_set_composer() -> drm_crtc_vblank_put() -> vblank_disable_fn()
CPU1: drm_crtc_vblank_on() -> drm_vblank_enable() ->
      drm_crtc_vblank_start_timer()
CPU2: drm_vblank_timer_function() -> vkms_crtc_handle_vblank_timeout()

Separately, under the default drm.vblankoffdelay, this also extends the
IRQ-off out->lock section across mod_timer() on every writeback job
cleanup in vkms_wb_cleanup_job().

> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_=
drv.c
> index 28b99511f186e..94e5386fd4512 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c

[ ... ]

> @@ -261,6 +262,10 @@ void vkms_destroy(struct vkms_config *config)
> =20
>  	drm_dev_unregister(&config->dev->drm);
>  	drm_atomic_helper_shutdown(&config->dev->drm);
> +
> +	drm_for_each_crtc(crtc, &config->dev->drm)
> +		vkms_set_composer(drm_crtc_to_vkms_output(crtc), false);
> +

[Severity: High]
Can an open DRM fd re-enable the composer after this loop, still leaving
a use-after-free on dev->vblank?

Because vkms_destroy() calls drm_dev_unregister() rather than
drm_dev_unplug(), drm_dev_is_unplugged() stays false and drm_ioctl_kernel()
still accepts atomic commits on already-open fds.  An open drm_file holds a
drm_device reference, so devres_release_group() does not run
drm_managed_release() until the fd closes.

A writeback atomic commit submitted after the drm_for_each_crtc() loop runs
vkms_wb_atomic_commit(), which calls vkms_set_composer(output, true) and
queues a writeback job.  When the fd later closes, drm_managed_release()
frees dev->vblank first (since commit 45fbe4a3df44 ("drm/vkms: init vblank
after modeset")) and then calls drm_writeback_connector_cleanup() ->
vkms_wb_cleanup_job() -> vkms_set_composer(vkms_output, false), invoking
drm_crtc_vblank_put() on the freed dev->vblank array.

>  	devres_release_group(&fdev->dev, NULL);
>  	faux_device_destroy(fdev);

[Severity: Medium]
Does devres_release_group() still race with queued writeback cleanup_work
on system_long_wq and cause a use-after-free?

When vkms_composer_worker() finishes a writeback job,
drm_writeback_signal_completion() signals out_fence and queues
job->cleanup_work on system_long_wq without taking a drm_device reference.
Once out_fence signals, userspace can close the fd and trigger
vkms_destroy(), which never flushes cleanup_work before freeing
vkms_output and drm_device:

CPU0                              kworker (system_long_wq)
vkms_destroy()
  drm_for_each_crtc()
    vkms_set_composer(..., false)
  devres_release_group()
    ... frees vkms_output and drm_device
                                  cleanup_work()
                                    drm_writeback_cleanup_job()
                                      job->connector  <-- use-after-free
                                      vkms_wb_cleanup_job()
                                        spin_lock_irq(&out->lock)

Holding out->lock around drm_crtc_vblank_put() does not protect
cleanup_work before it acquires out->lock, nor after it releases out->lock
when drm_writeback_cleanup_job() calls drm_framebuffer_put(job->fb) and
dereferences fb->dev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154734.5524=
53-1-oaroraetimis@gmail.com?part=3D1
