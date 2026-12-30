Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B86B606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JV0WnRwc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BDC110E004;
	Wed, 30 Dec 2026 12:37:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B85710E004
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 12:36:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 06FC2612A1;
 Wed, 30 Dec 2026 12:36:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9650B1F000D9;
 Wed, 30 Dec 2026 12:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798634214;
 bh=z3TZFNmqozQf9yd4xbMrABegJ+PoEql1vcSy4cxkzT0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JV0WnRwc8gev7tRtj0POHyTu1DmdviC995Y1OsPWaWFFTflSo8iNtbzkzybvxJZlx
 Z5lQNNbAKA1VA9H5WvHsQr4HBOdW388N0xBaUYjNCmG2B8/QIWflvUj235j+A5dNnl
 kTIoMe+MiHS6B19iE7TjWLTOCmH7ujqq82hJg6eYwhgI+y61Hyu9l/94mwRDZJrboY
 H3BgDhDJI76R2+cKM40gxvUNrqv3y9D5r5cOX9Xng/Ef7oupQPw5jY4IDO5mwIqlE/
 iWMMXpFgmT0Iua54TU1X7JFc3pa0ANk6W1i5iO4FoFIhnlCWaNdA0NQ+FWRYQptKp2
 16Bhjyvf2kATQ==
Message-ID: <sashiko-outbox-292804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dsi: balance the PHY interface clock across
 runtime PM
To: "Sirius Crimson" <crimson1984@foxmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-drm-msm-dsi-phy-pm-v1-1-ae44dbc7e50b@foxmail.com>
References: <20261230-drm-msm-dsi-phy-pm-v1-1-ae44dbc7e50b@foxmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 12:36:54 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/msm/dsi: AB-BA deadlock between clk prepare_lock and PHY
  runtime PM
- [Medium] drm/msm/dsi: leak of iface_clk prepare/enable on unbind or
  probe error
- [Low] drm/msm/dsi: missing Fixes trailer for commit 0b3ccb76b95b
--

commit da116c7565f1800a7f6ce792041995d299f8e774
Author: Sirius Crimson <crimson1984@foxmail.com>

> drm/msm/dsi: balance the PHY interface clock across runtime PM
>
> The DSI PHY driver relies on pm_clk_suspend()/pm_clk_resume() to manage
> its "iface" clock. However, pm_clk gates the clock only with
> clk_disable() without unpreparing it, which keeps the display clock
> controller's MMCX power domain pinned even after the DSI PHY is runtime
> suspended. On Qualcomm SM8650 (tested on Xiaomi MIX Flip), this
> prevents MMCX from powering down when the displays are off.
>
> Manage the "iface" clock explicitly through devm_clk_get() and
> RUNTIME_PM_OPS() callbacks (wired via pm_ptr()) calling
> clk_prepare_enable() and clk_disable_unprepare(). Also hold a runtime
> PM reference around phy->cfg->ops.pll_init(phy) during probe so reading
> bootloader PLL state runs with the interface clock prepared and
> enabled.
>
> Tested on Xiaomi MIX Flip (SM8650, dual DSC DSI panels).
>
> Codex was used to assist with drafting the patch and commit message
> based on SM8650 Xiaomi MIX Flip testing; the changes were reviewed and
> verified by the author.
>
> Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>

[Severity: Low]
This fixes the pm_clk and missing pll_init() runtime PM regressions
introduced by commit 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL
Lock issue").  Should this include:

  Fixes: 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")

> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/=
dsi/phy/dsi_phy.c
> index 1fb3899b88bf2..3c961a98d546b 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c

[ ... ]

> @@ -681,22 +681,25 @@ static int dsi_phy_driver_probe(struct platform_dev=
ice *pdev)
>  	if (ret)
>  		return ret;
> =20
> +	phy->iface_clk =3D devm_clk_get(dev, "iface");
> +	if (IS_ERR(phy->iface_clk))
> +		return dev_err_probe(dev, PTR_ERR(phy->iface_clk),
> +				     "Unable to get iface clk\n");
> +
>  	platform_set_drvdata(pdev, phy);
> =20
>  	ret =3D devm_pm_runtime_enable(dev);
>  	if (ret)
>  		return ret;
> =20
> -	ret =3D devm_pm_clk_create(dev);
> -	if (ret)
> -		return ret;
> -
> -	ret =3D pm_clk_add(dev, "iface");
> -	if (ret < 0)
> -		return dev_err_probe(dev, ret, "Unable to get iface clk\n");
> -

[Severity: Medium]
Does replacing devm_pm_clk_create() with devm_clk_get() and
devm_pm_runtime_enable() leak a prepare and enable reference on
phy->iface_clk on unbind?

dsi_phy_platform_driver has no remove callback and registers no devm
cleanup action for phy->iface_clk.  If usage_count is still non-zero at
unbind (for example after userspace writes "on" to power/control),
__device_release_driver() leaves the device RPM_ACTIVE.

device_unbind_cleanup() then runs pm_runtime_disable() and clk_put(), and
pm_runtime_reinit() resets runtime_status to RPM_SUSPENDED without
calling dsi_phy_runtime_suspend().  That leaks a prepare and enable count
on phy->iface_clk and keeps MMCX pinned on indefinitely.

Previously, pm_clk_destroy() -> __pm_clk_remove() balanced clk_disable()
and clk_unprepare() before clk_put() even when the device remained
RPM_ACTIVE.

[ ... ]

> @@ -711,8 +714,25 @@ static int dsi_phy_driver_probe(struct platform_devi=
ce *pdev)
>  	return 0;
>  }
> =20
> +static int dsi_phy_runtime_suspend(struct device *dev)
> +{
> +	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
> +
> +	clk_disable_unprepare(phy->iface_clk);
> +
> +	return 0;
> +}
> +
> +static int dsi_phy_runtime_resume(struct device *dev)
> +{
> +	struct msm_dsi_phy *phy =3D dev_get_drvdata(dev);
> +
> +	/* Preparing iface pins the display clock controller's power domain. */
> +	return clk_prepare_enable(phy->iface_clk);
> +}
> +
>  static const struct dev_pm_ops dsi_phy_pm_ops =3D {
> -	SET_RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
> +	RUNTIME_PM_OPS(dsi_phy_runtime_suspend, dsi_phy_runtime_resume, NULL)
>  };

[Severity: High]
Can calling clk_disable_unprepare() and clk_prepare_enable() from the
runtime PM callbacks cause an ABBA deadlock with the clock framework's
prepare_lock?

Because devm_pm_runtime_enable() runs before pll_init() registers the DSI
PHY PLL clocks, CCF sets core->rpm_enabled on those clocks.  Operations
on the PLL clocks or their downstream dispcc children acquire the global
prepare_lock and then call clk_pm_runtime_get() or clk_pm_runtime_put().

Before this patch, pm_clk_suspend()/pm_clk_resume() only called
clk_disable()/clk_enable(), which do not take prepare_lock.  Now the
callbacks take prepare_lock while runtime_status is RPM_SUSPENDING or
RPM_RESUMING:

CPU0                              CPU1
----                              ----
rpm_suspend(phy_dev)
  runtime_status =3D RPM_SUSPENDING
                                  lock(&prepare_lock)
                                  rpm_resume(phy_dev)
                                    wait_event(dev->power.wait_queue)
lock(&prepare_lock)

 *** DEADLOCK ***

CPU0: msm_dsi_phy_disable() -> pm_runtime_put() -> ...
        -> dsi_phy_runtime_suspend() -> clk_disable_unprepare()
CPU1: clk_prepare() -> clk_core_prepare() -> clk_pm_runtime_get()
        -> pm_runtime_resume_and_get() -> rpm_resume()

The same deadlock applies to dsi_phy_runtime_resume() when a concurrent
clock operation waits on RPM_RESUMING.  Once hit, both threads sleep
uninterruptibly and all system-wide clock prepare/rate operations wedge.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-drm-msm-ds=
i-phy-pm-v1-1-ae44dbc7e50b@foxmail.com?part=3D1
