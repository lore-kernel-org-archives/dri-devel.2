Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52385606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6OOypuJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A1FC10E321;
	Wed, 30 Dec 2026 10:59:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A1F210E321
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:59:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7172760F9D;
 Wed, 30 Dec 2026 10:59:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17CED1F000D9;
 Wed, 30 Dec 2026 10:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798628372;
 bh=VWMz0S618QUVYNJ5QobNE6IV6rrAFjBcY/uEEs7b/Gc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=h6OOypuJjLcoelYEw7AppP0SfnMsVmhbxa2e/glnc0OXUfk9W3IRb6NI1H4EGYVLl
 MGD8WuTH1Jf9JK3yvUGi1PSxDs1e1PfSo4jRmpi8NxvEn9DZYqo5ZEuMmnPKlqJS/5
 wpquYGv1GAOqIPhpqqwut6ntw8p2OpOKsC8vHRkKbNYEqG+YmjBcHCunTDReLdyGhc
 +BMRRbJBiIHHB9neTkYTEnXP9xdedg3yqYVoMZhu0JXxt7th/2EMaV9yX500ctZhS1
 8Dhc66amitoQW4WcfXJ6dIqd9fOFFD49HJ+SbasUN+qhS7DIr6SjTadRazBLFyv10R
 bqOMewVEelBqA==
Message-ID: <sashiko-outbox-292736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/rocket: Tear the device down after the devres of
 the last core
To: "Utsav Balar" <utsavbalar1231@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
References: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 10:59:31 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: unsynchronized teardown in
  rocket_release_device()
--

commit 762209a10da25313d5bac78cd8d547b0bf45ee53
Author: Utsav Balar <utsavbalar1231@gmail.com>

accel/rocket: Tear the device down after the devres of the last core

This commit moves the shared rocket_device teardown from rocket_remove()
and the rocket_probe() error path into a devres action registered on each
core's platform device, so the shared cores array is freed after the last
core's devres are released.

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index e62a20edeca75..96c96912c977d 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -172,6 +172,21 @@ static int rocket_core_hw_index(struct device *dev)
>  	return -ENODEV;
>  }
> =20
> +/*
> + * Runs after the devres of a core is gone: its resets, clocks and inter=
rupt
> + * handler point to rdev->cores.
> + */
> +static void rocket_release_device(void *data)
> +{
> +	if (rdev->num_cores > 0)
> +		return;
> +
> +	/* Last core removed, deinitialize DRM device. */
> +	rocket_device_fini(rdev);
> +	rdev =3D NULL;
> +	devres_release_group(&drm_dev->dev, rdev_group);
> +}

[Severity: Medium]
Can rocket_release_device() still free rdev->cores while another core's
devres are releasing, or dereference a NULL rdev?

Platform devices only hold the per-device device_lock(), so concurrent
sysfs unbind of the last two cores runs rocket_remove() and
devres_release_all() in parallel.  Because rdev->num_cores is decremented
in rocket_remove() before devres_release_all() runs, the second core can
finish its devres first and tear down rdev while the first core is still
releasing resources pointing into rdev->cores:

CPU0 (core 0)                       CPU1 (core 1)
rocket_remove()
  rdev->num_cores-- (2 -> 1)
devres_release_all()
  devm_reset_control_bulk_release()
                                    rocket_remove()
                                      rdev->num_cores-- (1 -> 0)
                                    devres_release_all()
                                      ...
                                      rocket_release_device()
                                        rdev->num_cores =3D=3D 0
                                        rocket_device_fini(rdev)
                                        rdev =3D NULL
                                        devres_release_group(...)
    accesses rdev->cores[0]  <-- use-after-free
  rocket_release_device()
    if (rdev->num_cores > 0)  <-- NULL pointer dereference

If both cores enter rocket_release_device() before rdev =3D NULL, both call
rocket_device_fini() and devres_release_group().  In the window after
rdev->num_cores hits 0 and before rdev is cleared, a concurrent
rocket_probe() sees rdev !=3D NULL, picks core 0, and overwrites
rdev->cores[0] while it is being torn down or freed.  Unsynchronized
rdev->num_cores-- updates can also lose a decrement and leak rdev.

Serializing rdev and num_cores transitions with a driver-wide mutex, and
decrementing the active core count inside rocket_release_device() instead
of rocket_remove() and the probe error path, would close these windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230104711.12a1=
27184be9-utsavbalar1231@gmail.com?part=3D1
