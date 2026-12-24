Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBF1606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFqnHtka
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A122810E221;
	Thu, 24 Dec 2026 13:24:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D077C10E221
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 13:23:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 52AE440271;
 Thu, 24 Dec 2026 13:23:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D171F000D9;
 Thu, 24 Dec 2026 13:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798118636;
 bh=brDMicpDGi1/3FoHAhYr6oQ4cvvs6IbtoqAC4yAqNEA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oFqnHtkaopNsUcIiK3aZfXyrD5oQxgTJ+wtOEVoegTrfC6UU8EbzqcN1JHlZqVGak
 Kuh9vEY3CYq4Z1V70K1SY8UWfG00H7CIM9P9x+0e/DkpeFnkWKAUsSjvxX2y34P3dN
 VbdvrQPGpf/U5EUY3Eg/NzYdwGImnt7Z+65gJ53RjXHR7XTNPi5tXWpsGUTS6MMpTb
 JlxVaBta41yJmFrxZ8u/o52yelbXd4scGgfh+hXT3ASZRn6abfn/h4yZcIp7x3oztm
 OCMUYNu3l4w639hq0zLIDHWVLE7ImRCJUvCQpMBdhUp+/SXl6drzaoGmdLu3zTM90/
 wdWqJAeNP6yGA==
Message-ID: <sashiko-outbox-287372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 13:23:55 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] phy: rockchip: prepare_lock deadlock in hdptx runtime PM
  regulator calls
- [Medium] phy: rockchip: ignored regulator_bulk_disable() error in
  runtime suspend
- [Medium] phy: rockchip: runtime suspend cuts PHY rails while leaving
  GRF PLL active
- [Medium] phy: rockchip: unbind can put enabled hdptx supplies while
  RPM_ACTIVE
--

commit d1330b090be358e7976f5d219479670d1071b302
Author: Alexey Charkov <alchark@flipper.net>

phy: rockchip: samsung-hdptx: Manage the PHY supplies

This commit acquires the avdd-0v75 and vddio-1v8 supplies in
rk_hdptx_phy_probe() and enables/disables them in the PHY init/exit and
runtime PM suspend/resume callbacks.

> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/=
phy/rockchip/phy-rockchip-samsung-hdptx.c
> index 515646f9cb649..dbfa7e8e53c92 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c

[ ... ]

> @@ -2480,6 +2509,7 @@ static int rk_hdptx_phy_runtime_suspend(struct devi=
ce *dev)
>  	struct rk_hdptx_phy *hdptx =3D dev_get_drvdata(dev);
> =20
>  	clk_bulk_disable_unprepare(hdptx->nr_clks, hdptx->clks);
> +	regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies), hdptx->suppli=
es);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can ignoring the return value of regulator_bulk_disable() leak a regulator
enable reference on every supply?

When regulator_bulk_disable() fails, it re-enables any supplies it already
disabled, leaving enable_count unchanged.  Returning 0 lets rpm_suspend()
mark the device RPM_SUSPENDED, so the next resume leaks an enable reference
per supply and hits WARN_ON(regulator->enable_count) on unbind.

Propagating the error after re-enabling the clocks (or disabling the suppli=
es
before the clocks) would keep runtime PM state aligned with the hardware.

[Severity: Medium]
Does cutting the PHY rails here wipe CMN_REG state while leaving
HDPTX_I_PLL_EN set in GRF_HDPTX_CON0 and pll_config_dirty cleared?

When clk_set_rate() runs on an unprepared PHY clock without phy_init() held,
clk_change_rate() resumes the PHY, rk_hdptx_pll_cmn_config() programs
CMN_REG and clears pll_config_dirty, and clk_pm_runtime_put() immediately
cuts the supplies.

Because GRF_HDPTX_CON0 lives in a separate syscon and keeps HDPTX_I_PLL_EN
set, a later rk_hdptx_phy_clk_recalc_rate() reads reset-default CMN_REG
values, and rk_hdptx_phy_power_on() skips retrying PLL configuration.

Separately, rk_hdptx_phy_clk_register() during probe triggers a
clk_pm_runtime_get()/put() cycle before any consumer calls phy_init(),
cutting a boot-on supply under a bootloader-active HDMI link.

> @@ -2489,9 +2519,19 @@ static int rk_hdptx_phy_runtime_resume(struct devi=
ce *dev)
>  	struct rk_hdptx_phy *hdptx =3D dev_get_drvdata(dev);
>  	int ret;
> =20
> +	ret =3D regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> +				    hdptx->supplies);
> +	if (ret) {
> +		dev_err(hdptx->dev, "Failed to enable supplies: %d\n", ret);
> +		return ret;
> +	}
> +
>  	ret =3D clk_bulk_prepare_enable(hdptx->nr_clks, hdptx->clks);
> -	if (ret)
> +	if (ret) {
>  		dev_err(hdptx->dev, "Failed to enable clocks: %d\n", ret);
> +		regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> +				       hdptx->supplies);
> +	}
> =20
>  	return ret;
>  }

[Severity: High]
Can calling regulator_bulk_enable() from rk_hdptx_phy_runtime_resume()
deadlock on the common clock framework's prepare_lock?

Because rk_hdptx_phy_probe() enables runtime PM before registering the
clock, clock operations such as __clk_core_init() and clk_recalc() call
clk_pm_runtime_get() while holding prepare_lock.  regulator_bulk_enable()
runs regulator_bulk_enable_async() on a kworker and waits for it.

On RK3588 boards where the RK806 PMIC sits on spi2 with auto_runtime_pm,
waking the SPI controller calls clk_prepare_enable() on the kworker, where
current !=3D prepare_owner:

CPU0                               kworker
clk_prepare_lock()
clk_pm_runtime_get()
  rk_hdptx_phy_runtime_resume()
    regulator_bulk_enable()
      async_schedule_domain(...)
      async_synchronize_full_domain()
                                   regulator_bulk_enable_async()
                                     ...
                                       rockchip_spi_runtime_resume()
                                         clk_prepare_enable()
                                           clk_prepare_lock() <-- deadlock

Both runtime resume and synchronous runtime suspend also acquire
regulator_list_mutex and rdev->mutex under prepare_lock.  This inverts the
ordering against any regulator path that takes prepare_lock (such as RK806
over suspended spi2), creating an ABBA deadlock on the global clock lock.

> @@ -2557,6 +2597,11 @@ static int rk_hdptx_phy_probe(struct platform_devi=
ce *pdev)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to get resets\n");
> =20
> +	ret =3D devm_regulator_bulk_get_const(dev, ARRAY_SIZE(rk_hdptx_phy_supp=
lies),
> +					    rk_hdptx_phy_supplies, &hdptx->supplies);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to get supplies\n");
> +
>  	hdptx->grf =3D syscon_regmap_lookup_by_phandle(dev->of_node,
>  						     "rockchip,grf");
>  	if (IS_ERR(hdptx->grf))

[Severity: Medium]
Can unbinding the driver release hdptx->supplies while they are still
enabled?

There is no .remove() callback or devm cleanup to suspend an RPM_ACTIVE
device before devm_pm_runtime_enable() disables runtime PM.  If power/contr=
ol
is set to on (pm_runtime_forbid()), __device_release_driver() leaves
usage_count non-zero and never runs rk_hdptx_phy_runtime_suspend().

The subsequent devres teardown of devm_regulator_bulk_get_const() then calls
_regulator_put() with enable_count still non-zero, triggering
WARN_ON(regulator->enable_count) and permanently leaking rdev->use_count in
destroy_regulator().

This can also happen under power/control=3Dauto if a consumer's phy_exit()
leaves the child PHY's asynchronous pm_runtime_put() pending when
pm_runtime_put_sync() runs on the parent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rk3576-hdm=
i-supplies-v1-0-de2670cf7eb9@flipper.net?part=3D2
