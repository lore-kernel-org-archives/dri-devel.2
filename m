Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B502606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMjm6DJu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94196112C14;
	Thu, 10 Dec 2026 15:52:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C873010ED46
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:51:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C8A7761B70;
 Thu, 10 Dec 2026 15:51:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E0631F00A04;
 Thu, 10 Dec 2026 15:51:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796917889;
 bh=YZF3RC2TZw7jUxy1+dwcGiKQZHBi4QpZB9m4DY/DTN4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LMjm6DJuHOz03/Hq0+kzkWtsHusrqNbc6yL+GZAgegpGAxTK3jp+vBbnCG2jCeu6j
 E0NL2nDwSVh8YIVImQ9iSbIknuVi6QmPo4lTXTiD7Rj0IUrNhPTuChHTEoYWmKg+Vr
 0nIxO9TPDGsr0vPFqL/QLlrO9VCsWi1myJfRB05ZE72QkwpBJLLMfefxOeeScLCyEm
 XI+HOPv6OMYUAWcK/Q+myk/jb7TLNpkDv16iczwzEAjPC9k6ZODoGkOaIzQurfAFKF
 k0GoXZEqcDdghqUm40MzG8EzK2hDPPQwY627PVhRSuhjeozd27g+aBIiRwo8d5KbEQ
 7jqtQJfEBviug==
Message-ID: <sashiko-outbox-261511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/probe-helper: prevent output_poll_work race on
 poll_fini
To: "Sean Paul" <sean@poorly.run>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210152606.1128442-1-sean@poorly.run>
References: <20261210152606.1128442-1-sean@poorly.run>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:51:29 +0000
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
- [Medium] drm/probe-helper: early return in drm_kms_helper_poll_fini()
  skips work sync
--

commit 6ac290509a895e741bd58308cb41b71114278805
Author: Sean Paul <seanpaul@google.com>

drm/probe-helper: prevent output_poll_work race on poll_fini

This commit clears dev->mode_config.poll_enabled before cancelling
output_poll_work in drm_kms_helper_poll_fini() and serializes
output_poll_work scheduling and poll state transitions under a new
mode_config.poll_work_lock spinlock.

> diff --git a/drivers/gpu/drm/drm_probe_helper.c b/drivers/gpu/drm/drm_pro=
be_helper.c
> index 856b40fdaac4a..d063fdc100c3c 100644
> --- a/drivers/gpu/drm/drm_probe_helper.c
> +++ b/drivers/gpu/drm/drm_probe_helper.c

[ ... ]

> @@ -961,12 +1007,23 @@ EXPORT_SYMBOL(drm_kms_helper_poll_init);
>   */
>  void drm_kms_helper_poll_fini(struct drm_device *dev)
>  {
> +	unsigned long flags;
> +	bool poll_enabled;
> +
>  	if (!dev->mode_config.poll_enabled)
>  		return;
> =20
> -	drm_kms_helper_poll_disable(dev);
> -
> +	mutex_lock(&dev->mode_config.mutex);
> +	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
> +	poll_enabled =3D dev->mode_config.poll_enabled;
>  	dev->mode_config.poll_enabled =3D false;
> +	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
> +	mutex_unlock(&dev->mode_config.mutex);
> +
> +	if (!poll_enabled)
> +		return;
> +
> +	__drm_kms_helper_poll_disable(dev);
>  }
>  EXPORT_SYMBOL(drm_kms_helper_poll_fini);

[Severity: Medium]
Can the early returns on !poll_enabled let a second concurrent caller of
drm_kms_helper_poll_fini() proceed with teardown while output_poll_work is
still running?

Previously, drm_kms_helper_poll_fini() called cancel_delayed_work_sync()
before clearing poll_enabled, so a concurrent caller also waited for
output_poll_execute() to finish.  Now that poll_enabled is cleared first,
a second caller returns immediately and can free struct drm_device while
output_poll_execute() is still accessing it.

In drivers/gpu/drm/meson/meson_drv.c, system shutdown runs
meson_drv_shutdown() under the VPU device lock while unbinding
meson_dw_hdmi runs component_del() -> meson_drv_unbind() under
component_mutex and the HDMI subdevice lock:

CPU0                      CPU1                      kworker
                                                    output_poll_execute()
meson_drv_shutdown()
  drm_kms_helper_poll_fini()
    poll_enabled =3D false
    cancel_delayed_work_sync()
      (blocks)
                          meson_drv_unbind()
                            drm_kms_helper_poll_fini()
                              !poll_enabled -> return
                            drm_dev_put(drm)
                              (frees drm)
                                                    dev->mode_config...
                                                      <-- use-after-free

Tracking whether polling was initialized separately from poll_enabled
would let concurrent callers still synchronize on
cancel_delayed_work_sync() without calling it on an uninitialized
output_poll_work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210152606.1128=
442-1-sean@poorly.run?part=3D1
