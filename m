Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A57B606A6A9
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbwH7jTy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56BD010F17B;
	Fri, 18 Dec 2026 12:51:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F95C11367E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:51:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6655D40374;
 Fri, 18 Dec 2026 12:51:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365451F000D9;
 Fri, 18 Dec 2026 12:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797598274;
 bh=FeCIYaxf29QaFfhG10fvSmGAyaIpK8KERT9U1zYB2QY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nbwH7jTynDTRyjTR/ZdKQWLVjxb7CIE2a/RpB7VTfQp5jOkCChr6Aiu3c0w6jCzwG
 InQ23Wp6Olm6O1/dMC0Uz5giotrLHR/Z4bsblL9lafKHML+IYzcsJDYWCUOYc2xAyR
 WNE9eE4TYMdFGSjotZPY4KfeL+ch7sH6jWlDi2Bsk0oXJ9XOCS7fyZ9qWdOQBoNQ0k
 3Ct5Sd6m4MmarGxcas/NI4T0rxBTilI6iMTBZJ3RLWqr/Qo0KOSG0bW1N8j0atIMVK
 2YNvepFjL0Yh4DEWDmY1MxXLghNjfNdBlNdCakWDIbl/mX82zM+XHQ6iRKgKGYgcwT
 7C9yIOcSKWmzg==
Message-ID: <sashiko-outbox-277676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/panfrost: keep the GPU at its lowest OPP while
 runtime suspended on PX30
To: "Giulio Benetti" <giulio.benetti@benettiengineering.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218123807.1359684-1-giulio.benetti@benettiengineering.com>
References: <20261218123807.1359684-1-giulio.benetti@benettiengineering.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:51:13 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panfrost: driver teardown leaves PX30 GPU at high OPP,
  breaking rebind
--

commit 2eed1fb3b2c80923430a9b268a80812f98965fa7
Author: Giulio Benetti <giulio.benetti@benettiengineering.com>

drm/panfrost: keep the GPU at its lowest OPP while runtime suspended on PX30

This patch adds a GPU_PM_RT_LOW_OPP power management feature for the
Rockchip PX30 to drop the GPU to its lowest OPP during runtime suspend
and restore the requested rate on runtime resume.

> diff --git a/drivers/gpu/drm/panfrost/panfrost_devfreq.c b/drivers/gpu/dr=
m/panfrost/panfrost_devfreq.c
> index 0fe81d259274e..9b88b2243be28 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_devfreq.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_devfreq.c

[ ... ]

> +int panfrost_devfreq_runtime_resume(struct panfrost_device *pfdev)
> +{
> +	struct panfrost_devfreq *pfdevfreq =3D &pfdev->pfdevfreq;
> +	int ret =3D 0;
> +
> +	mutex_lock(&pfdevfreq->rt_lock);
> +	if (pfdevfreq->rt_low_opp) {
> +		ret =3D dev_pm_opp_set_rate(pfdev->base.dev,
> +					  pfdevfreq->current_frequency);
> +		if (!ret)
> +			pfdevfreq->rt_low_opp =3D false;
> +	}
> +	mutex_unlock(&pfdevfreq->rt_lock);
> +
> +	return ret;
> +}

[Severity: Medium]
Can driver teardown leave SCLK_GPU at a high OPP when PX30_PD_GPU is
powered off, breaking subsequent rebind?

During rmmod or sysfs unbind, panfrost_device_fini() calls
pm_runtime_get_sync(), which runs panfrost_devfreq_runtime_resume() and
raises SCLK_GPU back to current_frequency even if the GPU was runtime
suspended at 200 MHz.

panfrost_devfreq_fini() only unregisters the cooling device, so
device_unbind_cleanup() then drops the devm OPP regulator votes and
detaches PX30_PD_GPU while SCLK_GPU is still at the high OPP.  The same
happens on probe error unwind through out_devfreq in panfrost_device_init().

On a later modprobe or rebind, dev_pm_domain_attach() calls
genpd_power_on() before panfrost_probe() runs, failing to get the GPU
domain ack and returning -EPROBE_DEFER permanently until reboot.

Should panfrost_devfreq_fini() suspend devfreq and drop the GPU back to
its lowest OPP via panfrost_devfreq_runtime_suspend() when
GPU_PM_RT_LOW_OPP is enabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218123807.1359=
684-1-giulio.benetti@benettiengineering.com?part=3D1
