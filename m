Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD790606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqdmdhkh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0576110E17E;
	Sat, 12 Dec 2026 10:09:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8658C10E17E
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 10:09:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 11D474021B;
 Sat, 12 Dec 2026 10:09:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A44E1F00936;
 Sat, 12 Dec 2026 10:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797070146;
 bh=tyRKcIkcpbBy1uKpbMs/FrFxtTEqmPKOh5n/O4hHzWM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cqdmdhkhFG1FRaDSoKZgGQxr+iyYxbx2PmBbOVZhuz8waFvPMkEvywMkEZfFyUgHH
 VmUUs9X+PRkrgGfPaPgHIFxHlKdYtIPnrIoe0yWo61wX4o5FM5RDQPz2IzVR311h0J
 rJVADr3X4RnrFw5vy0zXg47/8YZac93ptkhYxB/HT9GwcYhHT0JVxvjmLFSbaYbj0f
 92BmJ6sDyo2cSTe/+zExfV1FNtUlndwAEdIOsJPLiAFEE+lH5AMf6FU5zUJrKfYrsR
 qq/QDb33FkTsfEok7qkYV0S4POQohRsbbT49KZdQOFIKWq7nfNrErQ1UvxemdiDvO3
 yYqSAy7PpHwVw==
Message-ID: <sashiko-outbox-265360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/mgag200: Stop connector polling before device teardown
To: "Shuo Qin" <23159100078@stu.xidian.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212095220.205207-1-23159100078@stu.xidian.edu.cn>
References: <20261212095220.205207-1-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 10:09:04 +0000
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
- [Medium] drm/mgag200: drm_kms_helper_poll_fini() called before
  drm_dev_unregister()
--

commit 9c40ed3de8326f38f9082855f6fe90471c8fad73
Author: Shuo Qin <23159100078@stu.xidian.edu.cn>

drm/mgag200: Stop connector polling before device teardown

This commit adds drm_kms_helper_poll_fini() calls to mgag200_pci_probe() on
registration failure and to mgag200_pci_remove() before drm_dev_unregister(=
).

> diff --git a/drivers/gpu/drm/mgag200/mgag200_drv.c b/drivers/gpu/drm/mgag=
200/mgag200_drv.c
> index dfae5812284dd..769d15b6ca27d 100644
> --- a/drivers/gpu/drm/mgag200/mgag200_drv.c
> +++ b/drivers/gpu/drm/mgag200/mgag200_drv.c

[ ... ]

> @@ -291,6 +294,7 @@ static void mgag200_pci_remove(struct pci_dev *pdev)
>  {
>  	struct drm_device *dev =3D pci_get_drvdata(pdev);
> =20
> +	drm_kms_helper_poll_fini(dev);
>  	drm_dev_unregister(dev);
>  	drm_atomic_helper_shutdown(dev);
>  }

[Severity: Medium]
Can calling drm_kms_helper_poll_fini() before drm_dev_unregister() allow a
concurrent connector probe to re-arm output_poll_work?

Until drm_dev_unregister() runs, connector sysfs attributes remain active a=
nd
status_store() can invoke drm_helper_probe_single_connector_modes().  Neith=
er
drm_kms_helper_poll_fini() nor drm_kms_helper_poll_disable() takes
dev->mode_config.mutex, and poll_running is cleared before poll_enabled:

CPU0                             CPU1
mgag200_pci_remove()
  drm_kms_helper_poll_fini()
    drm_kms_helper_poll_disable()
      cancel_delayed_work_sync(...)
      poll_running =3D false
                                 status_store()
                                   drm_helper_probe_single_connector_modes()
                                     if (poll_enabled)
                                       drm_kms_helper_poll_enable()
                                         schedule_delayed_work(...)
    poll_enabled =3D false
  drm_dev_unregister()
  ...
  drm_dev_release() -> kfree(dev)
                                 output_poll_execute()  <-- use-after-free

Once re-armed, output_poll_work is never cancelled again before devres frees
the drm_device, leading to a use-after-free in output_poll_execute().
Calling drm_kms_helper_poll_fini() after drm_dev_unregister() and before
drm_atomic_helper_shutdown() follows the DRM teardown order and closes this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212095220.2052=
07-1-23159100078@stu.xidian.edu.cn?part=3D1
