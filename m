Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C90606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLP+zVQ2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C643010F58E;
	Tue, 15 Dec 2026 06:34:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAB6110F58E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:34:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A55994040B;
 Tue, 15 Dec 2026 06:34:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751F11F00936;
 Tue, 15 Dec 2026 06:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797316459;
 bh=j89aAfto/8HcGstipXkS+il6EmlT6utBZYWXSzIfmak=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RLP+zVQ2Nex7tsMFTlG91ehVxSmMY58ITdGd23XR3S/RcLy6i3SEv/twD+UrFxk3V
 2FD4RSQEDvj3n3dOfZeoCxTfCMFDOR9hnx9k+1jphUOIoedyUgyE8fA4/BAosFigZf
 9ST0tytd9TcE6bFjI6FvlEJVu+PSk/jtXSUIpJHwiu3TTwRoRmrRku6yXHhr1QYcUI
 NWuthcis/Xz+1koUFjSJ4IbTurIToaWdE/gOTx5NzlN87fdjqIzvWsEhnuZmWxdkr5
 VfDGUbyY376GjIo1MclnDnGOD911drNAViGgjBTHActffKfVuY6cH56lDOj5vsNxd+
 f62nGknPc7fjw==
Message-ID: <sashiko-outbox-270060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/vkms: create the output components after
 drm_vblank_init()
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-vkms-init-decouple-v1-2-bc7eec579815@gmail.com>
References: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
 <20261215-vkms-init-decouple-v1-2-bc7eec579815@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:34:19 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/vkms: composer_workq freed before vblank hrtimer cancel on
  teardown
- [Low] drm/vkms: missing Fixes trailer for commit 45fbe4a3df44
--

commit c20528035d07c120f640d4e53bf9935d8753fc78
Author: Oarora Etimis <oaroraetimis@gmail.com>

> drm/vkms: create the output components after drm_vblank_init()
>
> The writeback cleanup calls drm_crtc_vblank_put(), so the output
> components must be registered after drm_vblank_init(); otherwise drmm
> frees the vblank array before their cleanup runs and the put touches
> freed memory. The initial atomic state must also be created after
> drm_vblank_init(), so drm_crtc_vblank_reset() is not skipped.
>
> Move drm_vblank_init() between vkms_modeset_init_pipeline() and
> vkms_modeset_init_output(), so the output components and the initial
> atomic state are created after the vblank array.
>
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>

[Severity: Low]
This fixes regressions introduced by moving vkms_modeset_init() ahead of
drm_vblank_init().  Should this include:

  Fixes: 45fbe4a3df44 ("drm/vkms: init vblank after modeset")

> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_=
drv.c
> index 1362f0bed92a4..c5c26ff143a2c 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -198,6 +198,12 @@ static int vkms_modeset_init(struct vkms_device *vkm=
sdev)
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D drm_vblank_init(dev, dev->mode_config.num_crtc);
> +	if (ret) {
> +		DRM_ERROR("Failed to init vblank\n");
> +		return ret;
> +	}
> +
>  	return vkms_modeset_init_output(vkmsdev);
>  }

[Severity: High]
Can calling drm_vblank_init() before vkms_modeset_init_output() cause a
use-after-free on out->composer_workq during teardown?

vkms_modeset_init_output() allocates out->composer_workq with
drmm_alloc_ordered_workqueue().  Because drm_managed_release() runs
release actions in LIFO order, __drmm_workqueue_release() destroys
out->composer_workq before drm_vblank_init_release() cancels the vblank
hrtimer.

drm_atomic_helper_shutdown() only calls hrtimer_try_to_cancel() via
drm_crtc_vblank_cancel_timer(), and an in-flight non-blocking atomic
commit can also re-arm the timer, so the hrtimer callback can still run
during teardown:

CPU0                                  CPU1 (<hardirq>)
vkms_destroy()
  ...
  drm_managed_release()
    __drmm_workqueue_release()
      destroy_workqueue(composer_workq)
                                      drm_vblank_timer_function()
                                        vkms_crtc_handle_vblank_timeout()
                                          queue_work(composer_workq, ...)
                                            <-- use-after-free
    drm_vblank_init_release()
      hrtimer_cancel(...)

Allocating out->composer_workq before drm_vblank_init() (for example, in
vkms_crtc_init()) would keep hrtimer_cancel() ordered before
destroy_workqueue().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-vkms-init-=
decouple-v1-0-bc7eec579815@gmail.com?part=3D2
