Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74790606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKGjExcs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEF1311287F;
	Thu,  3 Dec 2026 12:25:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9ED5511285F
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:25:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9ECFD62010;
 Thu,  3 Dec 2026 12:25:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 451C81F00893;
 Thu,  3 Dec 2026 12:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796300750;
 bh=g0jg+Z/RWGSPFBkH5IvPmiWy5bdgOjoZ1GiK7XgcrKI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CKGjExcswOG4CsOGk2GyLk93RR68axpbChvtJNdDnK3VGsSVLzQQiVFpc+MphjVF3
 NbUnSwUI1xIZhpZlHfZHUQkyltbUZiVQBi6lS3DRHHgUzVyiFi5y5upbL7CgURxnNY
 YpV9RHKE4p7d73csgx5Ii1RQtQ0G2D3Tk9wENr4YpcRXwccmUCZO0uRs9QjMILbTJ+
 UYJSuznNhYZ4C5f+I49zpVe6ILpz5rvmqnWtFiAR9yIssg+kRaFE+75leADIUWq3J1
 iR4WzU8jhPxpaAvrbjr4613/FJXQgBtVml+7OPDAmnHxH3K1mhcg555VVcDaQYbJoo
 MmFsosXHQgczA==
Message-ID: <sashiko-outbox-247719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/stm: Fix potential use-after-free of pending IRQ
 threads
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261203115854.2319339-1-liguangshuo@mail.sdu.edu.cn>
References: <20261203115854.2319339-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:25:49 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/stm: unchecked platform_get_irq() return in ltdc_unload()
--

commit 2451ff1129bd735ee3883ed5b8e4057603299d2b
Author: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

drm/stm: Fix potential use-after-free of pending IRQ threads

This commit frees the managed LTDC IRQs in ltdc_unload() before
pm_runtime_disable() so pending IRQ threads complete before the DRM device =
is
released.

> diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
> index 5311e0b3e8dcd..35aa33f4c4593 100644
> --- a/drivers/gpu/drm/stm/ltdc.c
> +++ b/drivers/gpu/drm/stm/ltdc.c
> @@ -2103,8 +2103,15 @@ int ltdc_load(struct drm_device *ddev)
> =20
>  void ltdc_unload(struct drm_device *ddev)
>  {
> +	struct platform_device *pdev =3D to_platform_device(ddev->dev);
> +	struct ltdc_device *ldev =3D ddev->dev_private;
> +	int i;
> +
>  	drm_dbg_driver(ddev, "\n");
> =20
> +	for (i =3D 0; i < ldev->caps.nb_irq; i++)
> +		devm_free_irq(ddev->dev, platform_get_irq(pdev, i), ddev);

[Severity: Medium]
Can platform_get_irq() fail here and pass a negative errno to devm_free_irq=
()?

When removing a DT overlay, of_overlay_remove() reverts the overlay propert=
ies
before of_platform_device_destroy() runs ltdc_unload(). Because OF platform
devices re-parse the interrupts property in platform_get_irq(), it fails wi=
th
-ENXIO and calls the probe-only helper dev_err_probe().

Passing that negative value as an unsigned int to devm_free_irq() triggers
WARN_ON() in devres_release() and leaves the registered IRQ active across
drm_dev_put(ddev), re-exposing the ltdc_irq_thread() use-after-free.

Saving the IRQ numbers in struct ltdc_device during ltdc_load() and freeing
those saved values in ltdc_unload() avoids re-querying the device tree duri=
ng
teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203115854.2319=
339-1-liguangshuo@mail.sdu.edu.cn?part=3D1
