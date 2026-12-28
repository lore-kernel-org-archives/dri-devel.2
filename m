Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B525606A683
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rua63NjG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94B4B10EA8F;
	Mon, 28 Dec 2026 05:57:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1872A10EAA6
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:57:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4AF4060F36;
 Mon, 28 Dec 2026 05:56:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D21471F000D9;
 Mon, 28 Dec 2026 05:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437419;
 bh=H4VTcIOm73sbFX59KMh6SUIY4H8wuikqxKocxIkyyf8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Rua63NjGuEhXhBytazWc6ujsx+ZmBceYeuz1EQBwm7ugasa6JF0Yx1bW8sMXrCWXx
 LsvXRzIethHF1AVS40eA15MrOYWS88R3reCO/Q0YEQ0Fum594nn0iqYGRwzNuhnKxG
 5b7HQtDCR3Zl/n+vVIqDm+Ey07cZQ7GkZuPjnWrCacZPgw+4nvRwPOpE8lMItMOhj0
 Qnr5RLhD05cm1ZzYvgcGFuUaeeB/GVWrQO9yN0Szp5z0TQbfUvT7hTO4IHodgoRCfK
 Wa8s6ShLB9R3k2Tk67OnqS753NCTnmccQUDFjL2byfklYDXWJmyyjY84n5ZicW0ML5
 QRvCwCgMGARwg==
Message-ID: <sashiko-outbox-290023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/26] accel/qda: Add initial QDA DRM accelerator driver
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-2-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-2-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:56:58 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] accel/qda: NULL dereference in drm_gem_mmap() without
  DRIVER_GEM
- [Medium] accel/qda: Kconfig DRM_ACCEL_QDA=3Dn excludes QCOM_FASTRPC from
  all*config
- [Low] accel/qda: commit message wrongly claims rpmsg driver name
  collision
--

commit e85a5b81ef88955799c12d4dc2a3dafa76883713
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add initial QDA DRM accelerator driver

This patch adds the initial skeleton for the Qualcomm DSP accelerator
(QDA) DRM driver, including an rpmsg driver binding, per-session state,
and Kconfig mutual exclusion with QCOM_FASTRPC.

> The rpmsg binding targets the same compatibles that
> drivers/misc/fastrpc.c binds to, because both drivers talk to the same
> physical DSP behind the same RPMsg channel. Two rpmsg_drivers cannot
> share a device, and driver_register() refuses two drivers with the same
> name on one bus, so drivers/misc/Kconfig now makes QCOM_FASTRPC depend
> on DRM_ACCEL_QDA=3Dn: a given kernel build contains one or the other.

[Severity: Low]
Is the driver_register() claim here accurate?  driver_register() only
rejects duplicate drv->name values on the same bus via driver_find(),
but qda_rpmsg_driver uses .name =3D "qda" while fastrpc_driver in
drivers/misc/fastrpc.c uses .name =3D "qcom,fastrpc".  The two drivers
only share OF compatible strings, so driver_register() will not refuse
registering both.

[ ... ]

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> new file mode 100644
> index 0000000000000..f4430332ff6e8
> --- /dev/null
> +++ b/drivers/accel/qda/qda_drv.c

[ ... ]

> +DEFINE_DRM_ACCEL_FOPS(qda_accel_fops);
> +
> +static const struct drm_driver qda_drm_driver =3D {
> +	.driver_features =3D DRIVER_COMPUTE_ACCEL,
> +	.fops =3D &qda_accel_fops,
> +	.open =3D qda_open,
> +	.postclose =3D qda_postclose,
> +	.name =3D QDA_DRIVER_NAME,
> +	.desc =3D "Qualcomm DSP Accelerator Driver",
> +};

[Severity: Medium]
Can calling mmap() on /dev/accel/accelN trigger a NULL pointer
dereference in drm_gem_mmap() here?

DEFINE_DRM_ACCEL_FOPS sets .mmap to drm_gem_mmap, but without
DRIVER_GEM, drm_dev_init() skips drm_gem_init() and leaves
dev->vma_offset_manager NULL.  Calling mmap() on the device then reaches
drm_gem_object_lookup_at_offset() and dereferences NULL.

Although later commit "accel/qda: Add buffer allocation for the DSP"
adds DRIVER_GEM, this breaks bisectability across intermediate patches.
Either enabling DRIVER_GEM here or omitting .mmap until GEM is enabled
would avoid this.

[ ... ]

> diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
> index 61eeca556c0f3..054d6f030e7ba 100644
> --- a/drivers/misc/Kconfig
> +++ b/drivers/misc/Kconfig
> @@ -269,6 +269,7 @@ config QCOM_FASTRPC
>  	tristate "Qualcomm FastRPC"
>  	depends on ARCH_QCOM || COMPILE_TEST
>  	depends on RPMSG
> +	depends on DRM_ACCEL_QDA=3Dn
>  	select DMA_SHARED_BUFFER
>  	select QCOM_SCM
>  	help

[Severity: Medium]
Does adding depends on DRM_ACCEL_QDA=3Dn drop QCOM_FASTRPC from
allmodconfig and allyesconfig builds?

Because DRM_ACCEL_QDA is enabled automatically in both configurations,
this silently removes compile-test coverage for drivers/misc/fastrpc.c
while it remains in-tree.

It also prevents distributions from building both fastrpc.ko and qda.ko
as modules and choosing between them at runtime via module blacklisting
or driver_override, which rpmsg_bus supports via .driver_override =3D true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D2
