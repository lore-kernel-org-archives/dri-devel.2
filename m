Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F802606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFWJcuWR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E94A810E6AB;
	Sun, 13 Dec 2026 22:57:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E408110E6C5
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 22:57:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CC6AB4456D;
 Sun, 13 Dec 2026 22:57:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA781F01562;
 Sun, 13 Dec 2026 22:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797202660;
 bh=Lw4oIrPR3hr7hypict2wIc9hyYzm3AJO7Vu72nWiCHc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DFWJcuWRk+ZhLVK8yWItKV1o+g0GWU7tLtzdJcpkmLlxmpq28RyvObcXs1+Li8LgX
 9tEZXhW8RC44quilL67X4sR9cXoPcwEElvdrHfqHCtAC/fOQaWHOm3gvw3qJ13x+Va
 dZrQzqN7itjG2keTT/VchzFTkmuAdVdJE9QcYrZpFTpoNSIhNsRVOXLxErREjuQxqN
 ZH0m9Ck9KwYQ0frrWzGtuBEgzPVw+KdGUCQTK2+V1EIBPSTgHxxcmuqEozQYM2dHRN
 p/zMJxcLn3RgUizTKBhjK51C+weyCwfR0umJay5SgxljePcQtstiiuTXvsoNs/VZT7
 q8CwomHsVA3Rg==
Message-ID: <sashiko-outbox-267390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dsi/phy: Unprepare iface clock across system
 suspend
To: "Lorenzo Golluscio" <gollusciolorenzo@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213-drm-msm-dsi-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com>
References: <20261213-drm-msm-dsi-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:57:40 +0000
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
- [Medium] drm/msm/dsi: dsi_phy_unprepare_iface_clk() unprepares enabled
  iface_clk
- [Medium] drm/msm/dsi: dsi_phy_resume() leaks runtime PM disable_depth
  on clk error
--

commit 3f48e966e1d4c02e8519aa6dc30f326fb0e62deb
Author: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

drm/msm/dsi/phy: Unprepare iface clock across system suspend

This commit replaces pm_clk management of the DSI PHY iface clock with
direct clock handling so that the clock is unprepared during late system
suspend and re-prepared on early resume while keeping runtime PM callbacks
spinlock-only.

> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/=
dsi/phy/dsi_phy.c
> index a14e71d8c8a4a..ef3ecaf99841c 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c

[ ... ]

> @@ -610,6 +610,16 @@ static int dsi_phy_get_id(struct msm_dsi_phy *phy)
>  	return -EINVAL;
>  }
> =20
> +static void dsi_phy_unprepare_iface_clk(void *data)
> +{
> +	struct msm_dsi_phy *phy =3D data;
> +
> +	if (phy->iface_prepared) {
> +		clk_unprepare(phy->iface_clk);
> +		phy->iface_prepared =3D false;
> +	}
> +}
> +
>  static int dsi_phy_driver_probe(struct platform_device *pdev)

[ ... ]

> +	phy->iface_prepared =3D true;
> +	ret =3D devm_add_action_or_reset(dev, dsi_phy_unprepare_iface_clk, phy);
>  	if (ret)
>  		return ret;
> =20
> -	ret =3D pm_clk_add(dev, "iface");
> -	if (ret < 0)
> -		return dev_err_probe(dev, ret, "Unable to get iface clk\n");
> +	ret =3D devm_pm_runtime_enable(dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can dsi_phy_unprepare_iface_clk() unprepare phy->iface_clk while it is
still enabled?

On driver unbind, devm runs pm_runtime_disable_action() before
dsi_phy_unprepare_iface_clk().  pm_runtime_disable() does not
runtime-suspend a device that is still RPM_ACTIVE (for example when
power/control is set to on).

dsi_phy_unprepare_iface_clk() then calls clk_unprepare() without
disabling the clock first, hitting WARN(core->enable_count > 0) in
clk_core_unprepare() and leaking enable_count.  This is a regression
from pm_clk, where __pm_clk_remove() called clk_disable() first.

[ ... ]

> +static int dsi_phy_suspend(struct device *dev)
> +{
> +	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret =3D pm_runtime_force_suspend(dev);
> +	if (ret)
> +		return ret;
> +
> +	if (phy->iface_prepared) {
> +		clk_unprepare(phy->iface_clk);
> +		phy->iface_prepared =3D false;
> +	}
> +
> +	return 0;
> +}
> +
> +static int dsi_phy_resume(struct device *dev)
> +{
> +	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	if (!phy->iface_prepared) {
> +		ret =3D clk_prepare(phy->iface_clk);
> +		if (ret)
> +			return ret;
> +		phy->iface_prepared =3D true;
> +	}
> +
> +	return pm_runtime_force_resume(dev);
> +}

[Severity: Medium]
Does returning early when clk_prepare() fails leak dev->power.disable_depth
and leave runtime PM permanently disabled?

dsi_phy_suspend() calls pm_runtime_force_suspend(), which increments
disable_depth and may set needs_force_resume.  If clk_prepare() fails in
dsi_phy_resume(), pm_runtime_force_resume() is skipped, and
device_resume_early() only calls pm_runtime_enable() once.

That leaves disable_depth >=3D 1 and needs_force_resume stale, so later
pm_runtime_resume_and_get() calls in msm_dsi_phy_enable() fail with
-EACCES until unbind or reboot.  Any unwind here also needs to avoid
invoking dsi_phy_runtime_resume() while phy->iface_clk is unprepared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-drm-msm-ds=
i-phy-s2idle-iface-clk-v1-1-b5069d3abf52@gmail.com?part=3D1
