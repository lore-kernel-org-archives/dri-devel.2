Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14D1606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IobfOcnh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E7FC10E417;
	Mon,  7 Dec 2026 11:32:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79C6810E417
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 11:31:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 19F854378B;
 Mon,  7 Dec 2026 11:31:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32361F0093B;
 Mon,  7 Dec 2026 11:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796643114;
 bh=oQkDClwOHXTFo7h+R84VnVzDjfWUbCztJ7m0iK16364=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IobfOcnhyZfw5MhEpAT0qB1Qh/86txYjKWA+68XtoYooPyQSsOyqCC2f6TzyOxMGC
 UN83jD9cT4B1e+UFlgJ1HvI9oVYrrXBKj7VZLT7bNztTqyNDuNom4k0w56fmPWWAWO
 M4wkzXVMZy+RXUIE8YBSqun1xKzhmhHfz/8vOyYRNJB5SkcKByDMHOOeGGp//XsWrI
 XkMFJrEfb4Fh0Ku05XNQV7hQ0AOHIwe6kTgYPGfRrSO5Ix1Ci5nKofZxjbU5rolD0E
 s3FLiSNH46sue7cqX7vbmJ1opdKtFLW0DX/DoTGXaD8TBzDQ/whlrtw/lOTEoTMRxR
 gOCLPJrWT8u6A==
Message-ID: <sashiko-outbox-253909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/21] drm/bridge: analogix_dp: Check all negative
 return values for &analogix_dp_device.irq
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207110112.2487420-8-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
 <20261207110112.2487420-8-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:31:53 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/bridge: analogix_dp: dev_err() logs spurious error on
  -EPROBE_DEFER
- [Low] drm/bridge: analogix_dp: missing Fixes trailer on IRQ
  error-handling bug fix
- [Low] drm/bridge: analogix_dp: commit log omits platform_get_irq() and
  type change
--

commit b629babdd1870933afab11b6990031e2a25babec
Author: Damon Ding <damon.ding@rock-chips.com>

> drm/bridge: analogix_dp: Check all negative return values for &analogix_d=
p_device.irq
>
> Currently only -ENXIO is checked for dp->irq from gpiod_to_irq(),
> which ignores other possible error codes like -EPROBE_DEFER, -ENOENT.
>
> Check for any negative value instead, and propagate the actual error
> code rather than hardcoding -ENODEV.

[Severity: Low]
Should the commit message also mention platform_get_irq() and the type chan=
ge
of dp->irq?

The modified check covers negative errors from platform_get_irq() in the el=
se
branch as well as gpiod_to_irq().  Changing struct analogix_dp_device.irq f=
rom
unsigned int to int is also needed so dp->irq < 0 is not a dead check, and =
is
currently only noted below the --- separator.

> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/20260804083307.84ECA1F000E9@smtp.kernel=
.org/
> Tested-by: Heiko Stuebner <heiko@sntech.de>
> Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

[Severity: Low]
This fixes a bug where negative IRQ errors other than -ENXIO bypassed the
check and broke probe deferral.  Should this include:

  Fixes: 3424e3a4f844 ("drm: bridge: analogix/dp: split exynos dp driver to=
 bridge directory")

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.c
> index a691b9a9bfbf5..48b5d5068caf4 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> @@ -1513,9 +1513,9 @@ analogix_dp_probe(struct device *dev, struct analog=
ix_dp_plat_data *plat_data)
>  		irq_flags =3D IRQF_NO_AUTOEN;
>  	}
> =20
> -	if (dp->irq =3D=3D -ENXIO) {
> +	if (dp->irq < 0) {
>  		dev_err(&pdev->dev, "failed to get irq\n");
> -		return ERR_PTR(-ENODEV);
> +		return ERR_PTR(dp->irq);
>  	}

[Severity: Low]
Will dev_err() now log a spurious error when gpiod_to_irq() or
platform_get_irq() returns -EPROBE_DEFER?

Previously this block only ran for -ENXIO.  With dp->irq < 0, deferred prob=
es
log an error, and hard failures from platform_get_irq() are logged twice si=
nce
platform_get_irq() already calls dev_err_probe().

Using dev_err_ptr_probe(&pdev->dev, dp->irq, "failed to get irq\n") would
suppress the error on -EPROBE_DEFER and record the deferral reason.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207110112.2487=
420-1-damon.ding@rock-chips.com?part=3D7
