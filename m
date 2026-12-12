Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2733606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPfqpJdv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2523510E353;
	Sat, 12 Dec 2026 07:56:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACB1B10E353
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 07:56:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B90CB60D23;
 Sat, 12 Dec 2026 07:56:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5E11F00936;
 Sat, 12 Dec 2026 07:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797062198;
 bh=JFic4EXXC5Jbo/htX6g6Qu8DPe9yPigXA2K1hWSUOE0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EPfqpJdvRtuYLIUhyUOAVXFj4l1koQWvc0waez5aK5klLN290dW6/WI3lIrW23VgF
 GdJGdrYhoDt8fzon3t7AbpSW9Ph5CVklRSeupPytmpxgZFlpQocrT5oDjiMVGk0m1C
 Dqic3e6Z3H8njJD8T1fZkQ0c/3/u54p3SHBxAHGsuT5Ex4YDKLVb0xJZdIdRhzz5wy
 klqTuFi3rUFjxeICT5ZuFYaPpCHZTvFvVR5ggK0Usll6eYwCVcun1BfeRCfDPJ668I
 ccR5rIp4QeRXGFE4UwWh58GioUJqoRQxvPKr8FdczPJCnpa/wA0Or77XPqlRzZ6oTi
 wV0PUqkzSxPDw==
Message-ID: <sashiko-outbox-265186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/arm/komeda: Guard sysfs show handlers against
 unbound device
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 07:56:38 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/arm/komeda: premature sysfs creation races with
  mdrv->mdev assignment
- [Low] drm/arm/komeda: duplicate dev_set_drvdata() in
  komeda_platform_probe()
- [Low] drm/arm/komeda: Fixes trailer cites wrong commit and 40-char SHA
--

commit 49cf6824ed3ffa39a40d89b9a6103f5bc3d2e178
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

> drm/arm/komeda: Guard sysfs show handlers against unbound device
>
> komeda_platform_probe() publishes the core_id, config_id and aclk_hz
> sysfs attributes from inside komeda_dev_create(), but only assigns the
> device driver data after komeda_kms_attach() succeeds.  The show
> handlers resolve the komeda_dev with dev_to_mdev(), which returns NULL
> while dev->driver_data is unset or while mdrv->mdev is still NULL
> (the attributes become visible inside komeda_dev_create(), before the
> assignment that follows its return).
>
> A user reading one of these attributes during probe therefore makes
> the show handler dereference NULL: core_id_show() reads
> mdev->chip.core_id at NULL+offsetof(struct komeda_dev, chip)+4 and the
> kernel oopses.  config_id_show() and aclk_hz_show() have the same
> problem.  Observed on a fabricated Mali-D71 platform device during
> module probe:
>
>   BUG: KASAN: null-ptr-deref in core_id_show+0x1f/0x40 [komeda]
>   Read of size 4 at addr 0000000000000014 by task cat/96
>
>   Call Trace:
>    <TASK>
>    core_id_show+0x1f/0x40 [komeda]
>    dev_attr_show+0x3b/0x90
>    sysfs_kf_seq_show+0x129/0x1b0
>    seq_read_iter+0x2a3/0x7d0
>    do_syscall_64+0x11a/0x610
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
>
>   RIP: 0010:core_id_show+0x1f/0x40 [komeda]
>   CR2: ...
>
> Return -ENODATA from the three handlers when the device is not yet
> bound, and set the driver data before komeda_dev_create() so that the
> wide window between attribute creation and dev_set_drvdata() is closed
> as well; clear it again on the probe failure path.
>
> Fixes: 26bd43a759963981ad685b3ed917abd9c41c65f8 ("drm/komeda: Build komed=
a to be a platform module")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

[Severity: Low]
The Fixes tag uses a full 40-character hash and points to commit
26bd43a75996 ("drm/komeda: Build komeda to be a platform module"), which
only added the initial komeda_drv.c skeleton with no sysfs attributes or
dev_to_mdev().

Should this cite the commit that added the sysfs attributes instead:

  Fixes: 55223394d56b ("drm/komeda: Add sysfs attribute: core_id and config=
_id")
  Fixes: 5fcd055193c5 ("drm/komeda: Add ACLK rate to sysfs")

> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_dev.c b/drivers/gp=
u/drm/arm/display/komeda/komeda_dev.c
> index 1732f4574638b..f5e33be46d69c 100644
> --- a/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
> @@ -58,6 +58,9 @@ core_id_show(struct device *dev, struct device_attribut=
e *attr, char *buf)
>  {
>  	struct komeda_dev *mdev =3D dev_to_mdev(dev);
> =20
> +	if (!mdev)
> +		return -ENODATA;
> +
>  	return sysfs_emit(buf, "0x%08x\n", mdev->chip.core_id);
>  }
>  static DEVICE_ATTR_RO(core_id);

[Severity: Medium]
Does setting dev_set_drvdata() before komeda_dev_create() while keeping
sysfs_create_group() inside komeda_dev_create() still leave a data race on
mdrv->mdev?

CPU0                              CPU1
komeda_platform_probe()
  dev_set_drvdata(dev, mdrv)
  komeda_dev_create(dev)
    sysfs_create_group(...)
                                  core_id_show()
                                    dev_to_mdev(dev)
  mdrv->mdev =3D mdev                 return mdrv->mdev  <-- data race

Neither side shares a lock or uses READ_ONCE()/WRITE_ONCE() or
release/acquire ordering, so concurrent sysfs reads on weakly ordered ARM
systems can observe a torn or uninitialized mdev pointer, or still hit
transient -ENODATA errors during probe.  Creating the attributes inside
komeda_dev_create() also causes sysfs create/remove churn whenever
komeda_kms_attach() returns -EPROBE_DEFER.

Registering the group via komeda_platform_driver.driver.dev_groups (as
malidp_drv.c does) lets really_probe() publish the attributes only after
probe succeeds and removes the need for the manual sysfs_create_group()
calls and the NULL checks in the show handlers.

[ ... ]

> diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_drv.c b/drivers/gp=
u/drm/arm/display/komeda/komeda_drv.c
> index 703ff7827835b..e6231aefe412c 100644
> --- a/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
> +++ b/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
> @@ -67,6 +67,8 @@ static int komeda_platform_probe(struct platform_device=
 *pdev)
>  	if (!mdrv)
>  		return -ENOMEM;
> =20
> +	dev_set_drvdata(dev, mdrv);
> +
>  	mdrv->mdev =3D komeda_dev_create(dev);
>  	if (IS_ERR(mdrv->mdev)) {
>  		err =3D PTR_ERR(mdrv->mdev);

[Severity: Low]
Can the second dev_set_drvdata(dev, mdrv) call after komeda_kms_attach()
be removed now that driver data is set here?  Nothing in between modifies
dev->driver_data, and the redundant plain store races with concurrent
dev_get_drvdata() reads from sysfs and runtime PM callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212074151.3139=
471-1-yuanfuxie@stu.pku.edu.cn?part=3D1
