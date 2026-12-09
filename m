Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0C3606A697
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOc5Yw3/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32C3010E875;
	Wed,  9 Dec 2026 16:38:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DAAE10E875
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:38:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5DC01625FF;
 Wed,  9 Dec 2026 16:38:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0458C1F00A13;
 Wed,  9 Dec 2026 16:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834332;
 bh=YGP253nSrd6fTEqrI9vmbXMTZ6lDMgMtIirK+FX9ud8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VOc5Yw3/ycSD+FVEPFQnWtfHB/uBHKQdBnEKCf73mqzXPJbSQTjZj1TlpDUXrQTxp
 MaVGlljHnL8YN+OtOQzkZHsGw0LlKpydJjBUPMKxO3uev+KhX4Kh2HlXy6cd8+vZTe
 2GhvDN4uvH/EqG91SuTOBDe2DoQUiRDQgNtkyBP0jxceNk5blMTfdcZ/bPD/xkKYvT
 4VuuV6Q+Ukm7xzJCCvBpPbY9ywGIWciNH3zU7cvSSSZ6c3Ef9zSFVg/RF8aXxxJeTF
 gXWrH6naDT1PSkuzgurPzILG2ZEoegRwmI0utFI9n36P3XEU/gbrhNeyIlS9ahm9h7
 JxHAdBChYNvrw==
Message-ID: <sashiko-outbox-259177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/vkms: stop the composer before the vblank state
 is released
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161551.560226-1-oaroraetimis@gmail.com>
References: <20261209161551.560226-1-oaroraetimis@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:38:51 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/vkms: vkms_destroy() stops composer too early for
  in-flight writeback
--

commit 0042f26394a3d25e475f199bc42a22fb7af8f370
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: stop the composer before the vblank state is released

This commit stops the composer on each CRTC in vkms_destroy() before
devres_release_group() runs, so that writeback cleanup sees
composer_enabled as false and skips drm_crtc_vblank_put().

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
>  	devres_release_group(&fdev->dev, NULL);
>  	faux_device_destroy(fdev);

[Severity: Medium]
Can an in-flight non-blocking writeback commit re-enable composer_enabled
after this loop and still trigger the use-after-free on dev->vblank?

If a signal interrupts wait_for_completion_interruptible(&commit->hw_done)
while a non-blocking writeback commit waits on a plane in-fence,
drm_atomic_helper_shutdown() ignores -ERESTARTSYS. vkms_destroy() then
clears composer_enabled early while commit_work still pins drm_device:

CPU0 (vkms_destroy)               kworker (commit_work)
                                  drm_atomic_helper_wait_for_fences()
                                    (blocked on plane in-fence)
drm_dev_unregister()
drm_atomic_helper_shutdown()
  wait_for_completion_interruptible()
  -> -ERESTARTSYS (ignored)
drm_for_each_crtc()
  vkms_set_composer(..., false)
devres_release_group()
                                  vkms_wb_atomic_commit()
                                    vkms_set_composer(..., true)
                                    drm_writeback_queue_job()
                                  drm_atomic_commit_put()
                                    drm_dev_put() -> drm_managed_release()
                                      drm_vblank_init_release()
                                      ...
                                      vkms_wb_cleanup_job()
                                        vkms_set_composer(..., false)
                                          drm_crtc_vblank_put()
                                            <-- use-after-free

vkms_atomic_commit_tail() only flushes old_crtc_state->composer_work, not
new_crtc_state->composer_work, so commit_tail() can drop the final
drm_device reference while the writeback job is still queued and
composer_enabled is true.

Under commit 45fbe4a3df44 ("drm/vkms: init vblank after modeset"),
drm_managed_release() then frees dev->vblank before
drm_writeback_connector_cleanup() calls vkms_wb_cleanup_job(), causing
drm_crtc_vblank_put() to access freed slab memory.

Stopping the composer in a drmm release action registered after
drm_vblank_init() would run after all commits release drm_device and right
before dev->vblank is freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161551.5602=
26-1-oaroraetimis@gmail.com?part=3D1
