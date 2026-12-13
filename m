Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0AC606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 20:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAKdJH+X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00C4710E3A8;
	Sun, 13 Dec 2026 20:54:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A85110E3A8
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 20:54:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B1A1C43335;
 Sun, 13 Dec 2026 20:54:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795161F01562;
 Sun, 13 Dec 2026 20:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797195245;
 bh=GJZFUZNP5hJ5KX0Z4RdxWU9ZyvjWqttSWdemNDwPvl0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TAKdJH+X8jFPCAcrtcMhwQ32kjgHbrNqM1V0Ztw1RriZzj4ZscyXywFd5OXTT1iVR
 7d8hEgOXEc7ZpW+mYLxe2hkegnE5dMwNUBaQkRXbGoHaJDEjVIW5vPEKPVoBNXfv7F
 mIlnhYgRp4UE7LxAUNAu8ttCcrNLBgBbIJg0UeoJWfZo+4HZiI/PQrNlCZXjExXPUo
 TTUXWd6Atb6WPhvBCcL93pkPTeP7KfyefzZTyaTLMqmdljHnkXv9RwZbPbtbVE2ZyZ
 S7QeQctT3u55mHtN6uxGWtxMIvLMOAnxUaQvPVp1n0mhE60h9PVIXalB5TFEVHVFq4
 OD069haUUWX3g==
Message-ID: <sashiko-outbox-267257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/msm/dsi: reparent the DISPCC link clocks at runtime
To: "Yong Zhang" <zy349931@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213203638.30074-1-zy349931@163.com>
References: <20261213203638.30074-1-zy349931@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:54:05 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/msm/dsi: dsi_link_clk_set_rate_6g() reprograms live PHY PLL
  before lock
- [Medium] drm/msm/dsi: optional clock init weakens v2.9/v2.10 checks
  and mismatches DT
- [Medium] drm/msm/dsi: dsi_link_clk_set_rate_6g() ignores PLL enable
  and reparent errors
- [Medium] drm/msm/dsi: unsynchronized clock_master pointer causes UAF
  on host removal
- [Medium] drm/msm/dsi: msm_dsi_manager_unregister() clears peer
  clock_master too early
- [Medium] drm/msm/dsi: unlocked msm_dsim_glb access in
  msm_dsi_manager_unregister()
--

commit 63baca88b61f0cad908df04c48353d0f96249f70
Author: Yong Zhang <zy349931@163.com>

drm/msm/dsi: reparent the DISPCC link clocks at runtime

This commit consolidates DSI 6G v2 and v2.9/v2.10 clock handling by fetching
the byte/pixel source and PHY PLL clocks optionally in dsi_clk_init_6g_v2()
and preparing and reparenting them in dsi_link_clk_set_rate_6g().  It also
tracks a clock_master host pointer so bonded DSI slaves reparent to the
clock master's PHY PLLs.

> diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi=
/dsi_host.c
> index 486cbc53223e4..24bae250888b1 100644
> --- a/drivers/gpu/drm/msm/dsi/dsi_host.c
> +++ b/drivers/gpu/drm/msm/dsi/dsi_host.c

[ ... ]

> @@ -275,41 +279,36 @@ int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_hos=
t)
>  		ret =3D PTR_ERR(msm_host->byte_intf_clk);
>  		pr_err("%s: can't find byte_intf clock. ret=3D%d\n",
>  			__func__, ret);
> -	}
> -
> -	return ret;
> -}
> -
> -int dsi_clk_init_6g_v2_9(struct msm_dsi_host *msm_host)
> -{
> -	struct device *dev =3D &msm_host->pdev->dev;
> -	int ret;
> -
> -	ret =3D dsi_clk_init_6g_v2(msm_host);
> -	if (ret)
>  		return ret;
> +	}
> =20
> -	msm_host->byte_src_clk =3D devm_clk_get(dev, "byte_src");
> +	/*
> +	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
> +	 * PLLs while the PLLs run, so platforms that reparent them at runtime
> +	 * provide these clocks explicitly.  Older platforms rely on
> +	 * assigned-clock-parents and do not have them.
> +	 */
> +	msm_host->byte_src_clk =3D devm_clk_get_optional(dev, "byte_src");
>  	if (IS_ERR(msm_host->byte_src_clk))
>  		return dev_err_probe(dev, PTR_ERR(msm_host->byte_src_clk),
> -				     "can't get byte_src clock\n");
> +				     "failed to get byte_src clock\n");
> =20
> -	msm_host->dsi_pll_byte_clk =3D devm_clk_get(dev, "dsi_pll_byte");
> -	if (IS_ERR(msm_host->dsi_pll_byte_clk))
> -		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
> -				     "can't get dsi_pll_byte clock\n");
> -
> -	msm_host->pixel_src_clk =3D devm_clk_get(dev, "pixel_src");
> +	msm_host->pixel_src_clk =3D devm_clk_get_optional(dev, "pixel_src");
>  	if (IS_ERR(msm_host->pixel_src_clk))
>  		return dev_err_probe(dev, PTR_ERR(msm_host->pixel_src_clk),
> -				     "can't get pixel_src clock\n");
> +				     "failed to get pixel_src clock\n");
> +
> +	msm_host->dsi_pll_byte_clk =3D devm_clk_get_optional(dev, "dsi_pll_byte=
");
> +	if (IS_ERR(msm_host->dsi_pll_byte_clk))
> +		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
> +				     "failed to get dsi_pll_byte clock\n");
> =20
> -	msm_host->dsi_pll_pixel_clk =3D devm_clk_get(dev, "dsi_pll_pixel");
> +	msm_host->dsi_pll_pixel_clk =3D devm_clk_get_optional(dev, "dsi_pll_pix=
el");
>  	if (IS_ERR(msm_host->dsi_pll_pixel_clk))
>  		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_pixel_clk),
> -				     "can't get dsi_pll_pixel clock\n");
> +				     "failed to get dsi_pll_pixel clock\n");
> =20
> -	return 0;
> +	return ret;
>  }

[Severity: Medium]
Does switching byte_src, pixel_src, dsi_pll_byte, and dsi_pll_pixel to
devm_clk_get_optional() drop mandatory probe-time checks for DSI 6G v2.9
and v2.10 (SM8750 and Kaanapali)?

With msm_dsi_6g_v2_9_host_ops removed and no partial-set check here, a
missing or misnamed clock silently succeeds at probe and skips reparenting
at runtime, leaving the RCGs stuck on BI_TCXO.

On mainline SM8550, Documentation/devicetree/bindings/display/msm/
dsi-controller-main.yaml also restricts qcom,sm8550-dsi-ctrl to 6 clocks
with assigned-clock-parents, and arch/arm64/boot/dts/qcom/sm8550.dtsi does
not provide these four clocks, so this path stays inactive on compliant
SM8550 DTBs.

[ ... ]

> @@ -383,16 +382,62 @@ int msm_dsi_runtime_resume(struct device *dev)
> =20
>  int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
>  {
> +	struct msm_dsi_host *clk_master =3D msm_host->clock_master;
>  	unsigned long byte_intf_clk_rate;
>  	long rounded_byte_clk_rate;
> +	bool byte_pll_on =3D false;
> +	bool pixel_pll_on =3D false;
>  	int ret;
> =20
> +	if (!clk_master)
> +		clk_master =3D msm_host;
> +
> +	/*
> +	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
> +	 * PLLs while the PLLs are running, and the PLLs are held in reset until
> +	 * they are prepared.  Prepare them for the reparent and for the rate
> +	 * changes below.  A bonded DSI slave is clocked by the PLLs of the
> +	 * clock master.
> +	 */
> +	if (msm_host->byte_src_clk && clk_master->dsi_pll_byte_clk) {
> +		ret =3D clk_prepare_enable(clk_master->dsi_pll_byte_clk);
> +		if (ret) {
> +			dev_err(&msm_host->pdev->dev,
> +				"Failed to enable dsi_pll_byte: %d\n", ret);
> +		} else {
> +			byte_pll_on =3D true;
> +			ret =3D clk_set_parent(msm_host->byte_src_clk,
> +					     clk_master->dsi_pll_byte_clk);
> +			if (ret)
> +				dev_err(&msm_host->pdev->dev,
> +					"Failed to parent byte_src -> dsi_pll_byte: %d\n",
> +					ret);
> +		}
> +	}
> +
> +	if (msm_host->pixel_src_clk && clk_master->dsi_pll_pixel_clk) {
> +		ret =3D clk_prepare_enable(clk_master->dsi_pll_pixel_clk);
> +		if (ret) {
> +			dev_err(&msm_host->pdev->dev,
> +				"Failed to enable dsi_pll_pixel: %d\n", ret);
> +		} else {
> +			pixel_pll_on =3D true;
> +			ret =3D clk_set_parent(msm_host->pixel_src_clk,
> +					     clk_master->dsi_pll_pixel_clk);
> +			if (ret)
> +				dev_err(&msm_host->pdev->dev,
> +					"Failed to parent pixel_src -> dsi_pll_pixel: %d\n",
> +					ret);
> +		}
> +	}

[Severity: Medium]
Should errors from clk_prepare_enable() and clk_set_parent() jump to out
instead of falling through?

If enabling or reparenting fails, clk_round_rate() runs against the wrong
parent and overwrites msm_host->byte_clk_rate, and the later rate calls
overwrite ret so dsi_link_clk_set_rate_6g() can still return 0 to
msm_dsi_host_power_on().

>  	rounded_byte_clk_rate =3D clk_round_rate(msm_host->byte_clk,
>  					       msm_host->byte_clk_rate);
>  	if (rounded_byte_clk_rate < 0) {
>  		pr_err("%s: failed to round byte clock rate, %ld\n",
>  		       __func__, rounded_byte_clk_rate);
> -		return rounded_byte_clk_rate;
> +		ret =3D rounded_byte_clk_rate;
> +		goto out;
>  	}
> =20
>  	msm_host->byte_clk_rate =3D rounded_byte_clk_rate;
> @@ -404,13 +449,13 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *m=
sm_host)
>  				  msm_host->byte_clk_rate);
>  	if (ret) {
>  		pr_err("%s: dev_pm_opp_set_rate failed %d\n", __func__, ret);
> -		return ret;
> +		goto out;
>  	}
> =20
>  	ret =3D clk_set_rate(msm_host->pixel_clk, msm_host->pixel_clk_rate);
>  	if (ret) {
>  		pr_err("%s: Failed to set rate pixel clk, %d\n", __func__, ret);
> -		return ret;
> +		goto out;
>  	}
> =20
>  	if (msm_host->byte_intf_clk) {
> @@ -422,31 +467,17 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *m=
sm_host)
>  		if (ret) {
>  			pr_err("%s: Failed to set rate byte intf clk, %d\n",
>  			       __func__, ret);
> -			return ret;
> +			goto out;
>  		}
>  	}
> =20
> -	return 0;
> -}
> -
> -int dsi_link_clk_set_rate_6g_v2_9(struct msm_dsi_host *msm_host)
> -{
> -	struct device *dev =3D &msm_host->pdev->dev;
> -	int ret;
> -
> -	/*
> -	 * DSI PHY PLLs have to be enabled to allow reparenting to them, so
> -	 * cannot use assigned-clock-parents.
> -	 */
> -	ret =3D clk_set_parent(msm_host->byte_src_clk, msm_host->dsi_pll_byte_c=
lk);
> -	if (ret)
> -		dev_err(dev, "Failed to parent byte_src -> dsi_pll_byte: %d\n", ret);
> -
> -	ret =3D clk_set_parent(msm_host->pixel_src_clk, msm_host->dsi_pll_pixel=
_clk);
> -	if (ret)
> -		dev_err(dev, "Failed to parent pixel_src -> dsi_pll_pixel: %d\n", ret);
> +out:
> +	if (pixel_pll_on)
> +		clk_disable_unprepare(clk_master->dsi_pll_pixel_clk);
> +	if (byte_pll_on)
> +		clk_disable_unprepare(clk_master->dsi_pll_byte_clk);
> =20
> -	return dsi_link_clk_set_rate_6g(msm_host);
> +	return ret;
>  }

[Severity: High]
Does holding dsi_pll_byte_clk and dsi_pll_pixel_clk enabled across
dev_pm_opp_set_rate() reprogram a live 7nm/4nm/3nm PHY PLL?

clk_prepare_enable() invokes dsi_pll_7nm_vco_prepare(), which starts the
PLL and waits for lock, and dev_pm_opp_set_rate() then propagates into
dsi_pll_7nm_vco_set_rate().  dsi_pll_7nm_vco_set_rate() writes VCO
dividers, analog/band controls, and SSC registers directly assuming the VCO
is unprepared, risking PLL unlock and clock glitches.

This also regresses SM8750 and Kaanapali, whose DISPCC byte and pixel RCGs
already set CLK_OPS_PARENT_ENABLE so CCF prepares the parent around
clk_set_parent() and child set_rate() without holding the VCO running
during VCO rate changes.  On SM8550, the missing CLK_OPS_PARENT_ENABLE on
disp_cc_mdss_byte{0,1}_clk_src and disp_cc_mdss_pclk{0,1}_clk_src in
drivers/clk/qcom/dispcc-sm8550.c appears to be the root cause of the RCG
update failures.

In addition, if an earlier dsi_mgr_bridge_power_on() fails after
msm_dsi_phy_pll_restore_state() clears phy->state_saved, a retry resets the
PLL registers without restoring them, so calling clk_prepare_enable()
before dev_pm_opp_set_rate() tries to lock an unprogrammed VCO and fails
with -ETIMEDOUT.

[ ... ]

> @@ -2387,6 +2418,21 @@ void msm_dsi_host_set_phy_mode(struct mipi_dsi_hos=
t *host,
>  	msm_host->cphy_mode =3D src_phy->cphy_mode;
>  }
> =20
> +void msm_dsi_host_set_clock_master(struct mipi_dsi_host *host,
> +				   struct mipi_dsi_host *master)
> +{
> +	struct msm_dsi_host *msm_host =3D to_msm_dsi_host(host);
> +
> +	msm_host->clock_master =3D master ? to_msm_dsi_host(master) : msm_host;
> +}
> +
> +void msm_dsi_host_clear_clock_master(struct mipi_dsi_host *host)
> +{
> +	struct msm_dsi_host *msm_host =3D to_msm_dsi_host(host);
> +
> +	msm_host->clock_master =3D NULL;
> +}

[Severity: Medium]
Can an in-flight dsi_link_clk_set_rate_6g() on a bonded slave host suffer a
use-after-free on clk_master and its devm clock handles when the clock
master is unbound?

msm_host->clock_master is an un-refcounted cross-device pointer, and
dsi_host_transfer() reaches dsi_link_clk_set_rate_6g() holding only the
slave's cmd_mutex (never dev_mutex).  msm_dsi_host_clear_clock_master()
clears the pointer without waiting for active callers before
devres_release_all() frees the clock master and its devm-managed clocks:

CPU0 (slave transfer)             CPU1 (clock master remove)
dsi_host_transfer(dsi1)
  mutex_lock(&dsi1->cmd_mutex)
  ... -> dsi_link_clk_set_rate_6g()
    clk_master =3D dsi1->clock_master
    clk_prepare_enable(clk_master->...)
                                  dsi_dev_remove(pdev0)
                                    ... -> msm_dsi_manager_unregister(dsi0)
                                      msm_dsi_host_clear_clock_master(dsi1)
                                    devres_release_all(dev0)
                                      /* frees clk_master and its clks */
    clk_disable_unprepare(
      clk_master->dsi_pll_byte_clk)  <-- use-after-free

> diff --git a/drivers/gpu/drm/msm/dsi/dsi_manager.c b/drivers/gpu/drm/msm/=
dsi/dsi_manager.c
> index 531d4ff78f56a..630d7193cd0a2 100644
> --- a/drivers/gpu/drm/msm/dsi/dsi_manager.c
> +++ b/drivers/gpu/drm/msm/dsi/dsi_manager.c

[ ... ]

> @@ -597,6 +607,16 @@ int msm_dsi_manager_register(struct msm_dsi *msm_dsi)
>  void msm_dsi_manager_unregister(struct msm_dsi *msm_dsi)
>  {
>  	struct msm_dsi_manager *msm_dsim =3D &msm_dsim_glb;
> +	int i;
> +
> +	/*
> +	 * The other host may reparent its clocks through this one, drop the
> +	 * reference before the host goes away.
> +	 */
> +	for (i =3D 0; i < DSI_MAX; i++) {
> +		if (msm_dsim->dsi[i] && msm_dsim->dsi[i] !=3D msm_dsi)
> +			msm_dsi_host_clear_clock_master(msm_dsim->dsi[i]->host);
> +	}
> =20
>  	if (msm_dsi->host)
>  		msm_dsi_host_unregister(msm_dsi->host);

[Severity: Medium]
Does clearing the peer's clock_master before msm_dsi_host_unregister()
break bonded DSI shutdown?

When DSI_0 is removed, msm_dsi_host_unregister() synchronously triggers
component_del() -> msm_drm_unbind() -> drm_atomic_helper_shutdown().
Panel disable callbacks then send DCS commands over DSI_1 through
dsi_link_clk_set_rate_6g(), which sees clock_master =3D=3D NULL and falls b=
ack
to DSI_1's own unconfigured slave PHY PLL (skipped by msm_dsi_phy_enable()
for MSM_DSI_PHY_SLAVE), causing a PLL lock timeout and broken shutdown
transfers.

This loop also runs from dsi_init() on early probe failures before
registration and clears clock_master on any peer host without checking that
it actually points to msm_dsi->host.  Clearing peer clock_master only after
msm_dsi_host_unregister() completes, and only when it matches
msm_dsi->host, would avoid both problems.

[Severity: Medium]
Can this unlocked loop over msm_dsim->dsi[] race with concurrent removal or
probe failure of the peer DSI platform device?

DSI_0 and DSI_1 are independent platform devices whose probe and remove
paths only hold per-device device_lock(dev), and msm_dsim_glb has no lock
protecting msm_dsim->dsi[] or msm_dsi->host.  Reading msm_dsim->dsi[i]
twice without synchronization and passing msm_dsim->dsi[i]->host without a
NULL check to msm_dsi_host_clear_clock_master() can dereference NULL or
freed memory:

CPU0 (dsi1 teardown)              CPU1 (dsi0 remove)
msm_dsi_manager_unregister(dsi1)
  if (msm_dsim->dsi[0] && ...)
                                  dsi_dev_remove(pdev0)
                                    ... -> msm_dsi_manager_unregister(dsi0)
                                      msm_dsim->dsi[0] =3D NULL
                                    dsi0->host =3D NULL
                                    devres_release_all(dev0)
                                      /* frees dsi0 and dsi0_host */
  msm_dsi_host_clear_clock_master(
    msm_dsim->dsi[0]->host)  <-- NULL deref / use-after-free

Similarly, dsi_mgr_setup_components() can read clk_master_dsi concurrently
with msm_dsi_manager_unregister() and store a dangling clock_master pointer
after the peer's clear loop has already run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213203638.3007=
4-1-zy349931@163.com?part=3D1
