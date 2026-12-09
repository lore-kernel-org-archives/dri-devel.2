Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A53606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIL0XRTI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E9391120AF;
	Wed,  9 Dec 2026 09:29:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7DF01120AF
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:29:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EFDA46206B;
 Wed,  9 Dec 2026 09:29:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972291F0092B;
 Wed,  9 Dec 2026 09:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796808541;
 bh=Rd8nDYUG9rcyHRlc4LT0w5PZkmU821fZ8tdaN9g8JVg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NIL0XRTI3AmWIiUApruX5yTycKhQAcr462uWYKpe7L3vQFooWPvXwTBo4YMsR7m31
 mn147BremPIJuzHTHXP/HQ1ykWtcDP1BbXuFjvvihSWoJKk+WcarAtcSgKrcn6PUDw
 fORzsBAVtAVemnwICqsYWrwx2HaJS63v4i3cYaiXP3UGdHI6mYNl7Ty7KtC0j2Qpmt
 gvV6r8jLRP3Wclu5Qgn7N/+dqZIlaALKRN6ETfcGAorygiWnAMfzIHGBWdP/UuUBay
 7Exmwy8wAldgNJnJJvgVaAYLjxAIqqE2WK70yHSc6GnGJeca4e44qA1qpslh3RlKL7
 /skwLPUdEKdTg==
Message-ID: <sashiko-outbox-258397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209090712.478143-1-oaroraetimis@gmail.com>
References: <20261209090712.478143-1-oaroraetimis@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:29:01 +0000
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
- [High] drm/vkms: vkms_modeset_init() before drm_vblank_init() skips
  vblank reset
- [High] drm/vkms: LIFO teardown frees dev->vblank before
  vkms_wb_cleanup_job()
- [High] drm/vkms: dev->vblank freed before writeback cleanup during
  teardown
--

commit 168c9ac394096e0966348100b36c44b663df5739
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: init vblank after modeset

This commit moves drm_vblank_init() after vkms_modeset_init() in
vkms_create() so that drmm teardown cancels vblank timers before freeing
the CRTCs.

> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_=
drv.c
> index 28b99511f186e..6b44ad9cecadf 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -192,6 +192,10 @@ int vkms_create(struct vkms_config *config)
>  		goto out_devres;
>  	}
> =20
> +	ret =3D vkms_modeset_init(vkms_device);
> +	if (ret)
> +		goto out_devres;
> +
>  	ret =3D drm_vblank_init(&vkms_device->drm,
>  			      vkms_config_get_num_crtcs(config));
>  	if (ret) {

[Severity: High]
Does calling vkms_modeset_init() before drm_vblank_init() skip
drm_crtc_vblank_reset() for every CRTC?

vkms_modeset_init() calls vkms_output_init(), which ends with
drm_mode_config_create_initial_state().  Inside
drm_mode_config_crtc_create_state(), drm_crtc_vblank_reset() is only
called when drm_dev_has_vblank() is true (dev->num_crtcs !=3D 0).

Because drm_vblank_init() has not run yet, dev->num_crtcs is 0 and
dev->vblank is later allocated with refcount and offdelay_ms both 0.  A
wait-vblank ioctl on a disabled CRTC then enables vblank on a zeroed mode
instead of returning -EINVAL, and drm_vblank_put() skips disabling it.

This leaves vblank->enabled stuck true with a stopped timer, so later
drm_crtc_vblank_on() skips __enable_vblank() and subsequent page flips
hang until flip_done times out.  Calling drm_vblank_init() after creating
the CRTCs and before drm_mode_config_create_initial_state() avoids this.

[Severity: High]
Can moving drm_vblank_init() after vkms_modeset_init() cause a
use-after-free of dev->vblank during drm_writeback_connector_cleanup()?

drm_managed_release() runs release actions and frees drmm allocations in
reverse order.  With this change, drm_vblank_init_release() runs and
dev->vblank is freed before drm_connector_cleanup_action() tears down
wb_connector, while dev->num_crtcs remains non-zero.

If a writeback job is still queued at the final drm_dev_put(),
drm_writeback_connector_cleanup() calls vkms_wb_cleanup_job() ->
vkms_set_composer(vkms_output, false) -> drm_crtc_vblank_put().
drm_vblank_put() then touches freed dev->vblank and may re-arm its timer.

[Severity: High]
Can an in-flight vkms_composer_worker() also trigger a use-after-free on
dev->vblank after drm_vblank_init() is moved after vkms_modeset_init()?

vkms_output_init() allocates composer_workq with
drmm_alloc_ordered_workqueue() before drm_vblank_init() runs, so
drm_managed_release() frees dev->vblank before destroying composer_workq.

CPU0                          kworker
drm_managed_release()
  drm_vblank_init_release()
  free dev->vblank
                              vkms_composer_worker()
                                drm_writeback_signal_completion()
                                  ...
                                  vkms_wb_cleanup_job()
                                    drm_crtc_vblank_put()
                                      <-- use-after-free
  destroy_workqueue(...)

When vkms_wb_cleanup_job() runs from job->cleanup_work after dev->vblank
has been freed, vkms_set_composer(vkms_output, false) calls
drm_vblank_put() on freed memory and can re-arm vblank->disable_timer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209090712.4781=
43-1-oaroraetimis@gmail.com?part=3D1
