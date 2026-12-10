Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDEE606A334
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiTLRqOf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 746FB10ED80;
	Thu, 10 Dec 2026 18:14:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F411110ED80
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:13:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 285DC60A05;
 Thu, 10 Dec 2026 18:13:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0DF81F00A04;
 Thu, 10 Dec 2026 18:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796926433;
 bh=I6pSlWz4glHzPN/PWbbeLtZ9gddnIHw8GeXnd6vB+mY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QiTLRqOfRTdqEL0QWnkbsI+QaZorWfqPy4pvTTE4mxgQMIZqUWu7JaxGaEBIGcLw7
 H+tV9FNdQMAoizt0HES4ho9dM7e+aufZVfcOpY3reQo/4657TMBgXMcKoU6MJJfw7Y
 58w5sW7CGaH+STu5XgQR6QHFPikWj6w25Zn9KVxd+fD8ZnMs80k3OPWHj16U2GvzKs
 g9LdekuIHbaQkwQk+/murgo0Y4G+Emflg6HVBHa+S5enSVlCctPBDMrPNCTNBje7Zx
 /QC6vfqVUnTmb5v+YmjbpxVtKdHi7V99Z8TPaTylRdafdQzSR1ga2SWRDc0x5rD7nk
 67vqWh+LJtt5A==
Message-ID: <sashiko-outbox-261812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/probe-helper: prevent output_poll_work race on
 teardown
To: "Sean Paul" <sean@poorly.run>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210175106.1651450-1-sean@poorly.run>
References: <20261210175106.1651450-1-sean@poorly.run>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:13:53 +0000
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
- [Medium] drm/probe-helper: concurrent poll_fini() does not wait for
  HPD disable
--

commit efc76cfe86248d501f5d8f65ddc49bf5e97936d1
Author: Sean Paul <seanpaul@google.com>

drm/probe-helper: prevent output_poll_work race on teardown

This commit adds a poll_work_lock spinlock and a poll_initialized flag
to struct drm_mode_config to serialize output_poll_work scheduling and
poll state transitions against drm_kms_helper_poll_fini().

Link: https://patch.msgid.link/20261210152606.1128442-1-sean@poorly.run #v1

> diff --git a/drivers/gpu/drm/drm_probe_helper.c b/drivers/gpu/drm/drm_pro=
be_helper.c
> index 856b40fdaac4a..3648aaf33330d 100644
> --- a/drivers/gpu/drm/drm_probe_helper.c
> +++ b/drivers/gpu/drm/drm_probe_helper.c

[ ... ]

> @@ -896,6 +928,20 @@ bool drm_kms_helper_is_poll_worker(void)
>  }
>  EXPORT_SYMBOL(drm_kms_helper_is_poll_worker);
> =20
> +static void __drm_kms_helper_poll_disable(struct drm_device *dev)
> +{
> +	unsigned long flags;
> +
> +	if (dev->mode_config.poll_running)
> +		drm_kms_helper_disable_hpd(dev);
> +
> +	cancel_delayed_work_sync(&dev->mode_config.output_poll_work);
> +
> +	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
> +	dev->mode_config.poll_running =3D false;
> +	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
> +}

[ ... ]

> @@ -961,12 +1008,23 @@ EXPORT_SYMBOL(drm_kms_helper_poll_init);
>   */
>  void drm_kms_helper_poll_fini(struct drm_device *dev)
>  {
> -	if (!dev->mode_config.poll_enabled)
> -		return;
> +	unsigned long flags;
> +	bool was_enabled;
> =20
> -	drm_kms_helper_poll_disable(dev);
> +	if (!dev->mode_config.poll_initialized)
> +		return;
> =20
> +	mutex_lock(&dev->mode_config.mutex);
> +	spin_lock_irqsave(&dev->mode_config.poll_work_lock, flags);
> +	was_enabled =3D dev->mode_config.poll_enabled;
>  	dev->mode_config.poll_enabled =3D false;
> +	spin_unlock_irqrestore(&dev->mode_config.poll_work_lock, flags);
> +	mutex_unlock(&dev->mode_config.mutex);
> +
> +	if (was_enabled)
> +		__drm_kms_helper_poll_disable(dev);
> +	else
> +		cancel_delayed_work_sync(&dev->mode_config.output_poll_work);
>  }
>  EXPORT_SYMBOL(drm_kms_helper_poll_fini);

[Severity: Medium]
Can a concurrent second caller of drm_kms_helper_poll_fini() return
before the first caller finishes __drm_kms_helper_poll_disable()?

CPU0                              CPU1
drm_kms_helper_poll_fini()
  was_enabled =3D true
  poll_enabled =3D false
  __drm_kms_helper_poll_disable()
    drm_kms_helper_disable_hpd()
                                  drm_kms_helper_poll_fini()
                                    was_enabled =3D false
                                    cancel_delayed_work_sync(...)
                                  teardown frees dev
    cancel_delayed_work_sync(...) <-- use-after-free

cancel_delayed_work_sync() only waits on output_poll_work, not on CPU0's
__drm_kms_helper_poll_disable().  If output_poll_work is idle or
finishes before CPU0 completes drm_kms_helper_disable_hpd() and clears
poll_running, CPU1 returns while HPD callbacks are still being disabled.

For example, meson_drv_shutdown() can race with a subcomponent-triggered
meson_drv_unbind() and proceed with device teardown while CPU0 is still
accessing dev, its connector list, and poll_work_lock.  Serializing the
teardown path would ensure concurrent callers wait for both HPD
disablement and work cancellation to complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175106.1651=
450-1-sean@poorly.run?part=3D1
