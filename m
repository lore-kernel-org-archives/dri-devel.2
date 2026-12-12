Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD702606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 14:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0u78QQ8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FFA810E568;
	Sat, 12 Dec 2026 14:56:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C4C510E568
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 14:56:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 67ED36181C;
 Sat, 12 Dec 2026 14:56:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A1FE1F00936;
 Sat, 12 Dec 2026 14:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797087363;
 bh=r6ZOXyBb4ww0CfWeVx55PxKJmFPAYQZ3iFSTiixT/n0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=S0u78QQ8et/EdDYGkbKsREUeUrQaxbBSJULawLq32vDX/K2fpc/qLUdqm10fS2DbW
 pNWWKSeuTkyZWwHh1ye7rySFrkHvMG/lyw1/b8pPNiyzQ1u0iIXiuqg5ZdKe6Q8ElN
 eRWBtNXfUyA5hmbK0tEgIDb4ayWS0w3DDXLFpXYRB2i5sJYMZ8xce26kplRaIWi+E7
 NVb1qjE39jk9ePVLmqY2dKV6kPl0dzhIDlXmY4HpwuL/cfv7JK7Z6QKpvWYfiZLbPf
 zfk7sAE9gEF9V6BGQWuG1pNqQAnliKl0ckH5Rt7YckD39zR+WSof5+FwtlAyXeaNwX
 uoUyGEE0lVDqw==
Message-ID: <sashiko-outbox-265681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/mgag200: Stop connector polling before device
 teardown
To: "Shuo Qin" <23159100078@stu.xidian.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212144128.218809-1-23159100078@stu.xidian.edu.cn>
References: <20261212144128.218809-1-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:56:02 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/mgag200: open-fd connector probe race with
  drm_kms_helper_poll_fini()
- [Low] drm/mgag200: direct manipulation of internal output_poll_work
  field
--

commit dbfd11381ceba153491f9a98f15f0e97d2d166d2
Author: Shuo Qin <23159100078@stu.xidian.edu.cn>

drm/mgag200: Stop connector polling before device teardown

This commit disables dev->mode_config.output_poll_work and calls
drm_kms_helper_poll_fini() on both drm_dev_register() failure and PCI
device removal so connector polling does not outlive the device.

> diff --git a/drivers/gpu/drm/mgag200/mgag200_drv.c b/drivers/gpu/drm/mgag=
200/mgag200_drv.c
> index dfae5812284dd..d294aff97074c 100644
> --- a/drivers/gpu/drm/mgag200/mgag200_drv.c
> +++ b/drivers/gpu/drm/mgag200/mgag200_drv.c

[ ... ]

> @@ -275,8 +277,11 @@ mgag200_pci_probe(struct pci_dev *pdev, const struct=
 pci_device_id *ent)
>  	dev =3D &mdev->base;
> =20
>  	ret =3D drm_dev_register(dev, 0);
> -	if (ret)
> +	if (ret) {
> +		disable_delayed_work_sync(&dev->mode_config.output_poll_work);
> +		drm_kms_helper_poll_fini(dev);
>  		return ret;
> +	}

[Severity: Low]
Should mgag200_drv.c reach directly into dev->mode_config.output_poll_work
here and in mgag200_pci_remove()?

output_poll_work is an internal field managed exclusively by
drivers/gpu/drm/drm_probe_helper.c alongside poll_enabled and poll_running.
Calling disable_delayed_work_sync() directly leaves the work item
permanently disabled behind drm_probe_helper.c's back while poll_enabled
and poll_running stay true across drm_dev_unregister().

Because the underlying poll teardown race affects every DRM driver that
uses connector polling, permanently disabling output_poll_work belongs in
drm_kms_helper_poll_fini() rather than in mgag200_drv.c.

[ ... ]

> @@ -291,7 +296,10 @@ static void mgag200_pci_remove(struct pci_dev *pdev)
>  {
>  	struct drm_device *dev =3D pci_get_drvdata(pdev);
> =20
> +	/* An open DRM file can still probe a connector during teardown. */
> +	disable_delayed_work_sync(&dev->mode_config.output_poll_work);
>  	drm_dev_unregister(dev);
> +	drm_kms_helper_poll_fini(dev);
>  	drm_atomic_helper_shutdown(dev);
>  }

[Severity: Medium]
Can an open DRM file probing a connector race with
drm_kms_helper_poll_fini() here and trigger a warning?

mgag200_pci_remove() calls drm_dev_unregister() rather than
drm_dev_unplug(), so an existing DRM master can still run
DRM_IOCTL_MODE_GETCONNECTOR under dev->mode_config.mutex while
drm_kms_helper_poll_fini() clears poll_running and poll_enabled without
that lock:

CPU0                              CPU1
mgag200_pci_remove()              drm_mode_getconnector()
  ...                               mutex_lock(&mode_config.mutex)
  drm_kms_helper_poll_fini()        drm_helper_probe_single_connector_modes=
()
    drm_kms_helper_poll_disable()     if (mode_config.poll_enabled)
    mode_config.poll_enabled =3D false
                                      drm_kms_helper_poll_enable()
                                        drm_WARN_ON_ONCE(!poll_enabled)
                                          <-- triggers warning

If CPU1 enters drm_kms_helper_poll_enable() between poll_disable() and
clearing poll_enabled, it also leaves poll_running set to true after
poll_enabled is cleared.  The same unlocked teardown race exists on the
drm_dev_register() error path in mgag200_pci_probe().

Unplugging the device with drm_dev_unplug() or synchronizing poll_enabled
teardown inside drm_kms_helper_poll_fini() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212144128.2188=
09-1-23159100078@stu.xidian.edu.cn?part=3D1
