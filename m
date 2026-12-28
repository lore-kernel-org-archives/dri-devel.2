Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E458C606A335
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mntccYPj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3816D10F0FA;
	Mon, 28 Dec 2026 17:44:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1A2C10F0FA
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:44:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 159F760EFE;
 Mon, 28 Dec 2026 17:44:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 541731F008B4;
 Mon, 28 Dec 2026 17:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798479850;
 bh=Yvyxl5AFmsl9GAMVqnWWKKSdO3qbC5Qr4+trhYcxmkM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mntccYPjcLCbdTy//5faxOqGzpDl0677KpoUkRGW4NVDiQiUUNjd6UklUO4gL2rxv
 ytVQwb7ft3NSOyQAs8IVdUXDahpx1Mxv3xBgvdoRYGGNUp/l0sidDEk8J3oiQuBzWz
 iSpsSd12tZU5Kaf9pay8Yx2NML9t+4ssokFgIhCWMff+QK5EO1vBAG5xW1E35kW4WR
 iND58sJyI1Zq4ZHgG1krNHQ5ceYH7IgVohrrk2I7Ww5M4knmeDHKwmgMZE/p3D3sua
 ETMFTDpBfQgomxKNd5BBT+xREtlX35aqDGGgf+G7myXdb+/SDMPgIRi8QcZyEbSQFh
 4ghdX0tr0Sstg==
Message-ID: <sashiko-outbox-290688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/11] drm/meson: dw-hdmi: Drop manual HHI clock and
 memory PD setup
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-7-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-7-69cab331c28c@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:44:09 +0000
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
- [High] drm/meson: dropped HHI setup breaks HDMI state restore on
  system resume
- [Medium] drm/meson: dw-hdmi: meson_dw_hdmi_init() HHI removal breaks
  pre-v6.11 DTBs
- [Medium] drm/meson: Kconfig PM dependency breaks !PM bind without
  ensuring genpd
--

commit 112fc58ba8b376a6580ce37750b2fea0f8938413
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: dw-hdmi: Drop manual HHI clock and memory PD setup

This commit removes the open-coded HHI_HDMI_CLK_CNTL and HHI_MEM_PD_REG0
writes from meson_dw_hdmi_init(), takes a runtime PM reference in
meson_dw_hdmi_probe(), and makes DRM_MESON_DW_HDMI depend on PM.

> diff --git a/drivers/gpu/drm/meson/Kconfig b/drivers/gpu/drm/meson/Kconfig
> index 417f79829cf8f..6645665f60380 100644
> --- a/drivers/gpu/drm/meson/Kconfig
> +++ b/drivers/gpu/drm/meson/Kconfig
> @@ -17,6 +17,7 @@ config DRM_MESON
>  config DRM_MESON_DW_HDMI
>  	tristate "HDMI Synopsys Controller support for Amlogic Meson Display"
>  	depends on DRM_MESON
> +	depends on PM
>  	default y if DRM_MESON
>  	select DRM_DW_HDMI
>  	imply DRM_DW_HDMI_I2S_AUDIO

[Severity: Medium]
Can adding depends on PM only to DRM_MESON_DW_HDMI prevent meson-drm from
binding on !PM builds, while still allowing builds without a power domain
provider?

When CONFIG_PM=3Dn and CONFIG_DRM_MESON=3Dy, DRM_MESON_DW_HDMI is silently
disabled, but meson_drv_probe() still adds any enabled dw-hdmi DT node to
the component match list.  As a result, meson_drv_bind() never runs and no
display outputs (including CVBS or MIPI-DSI) bind.

Conversely, when CONFIG_PM=3Dy, MESON_EE_PM_DOMAINS is still an optional
tristate, so disabling it leaves pm_runtime_resume_and_get() as a no-op
without the removed HHI_MEM_PD_REG0 write.

> diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meso=
n/meson_dw_hdmi.c
> index 24889ff917c8c..d2b897504e7ff 100644
> --- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
> +++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c

[ ... ]

> @@ -601,12 +600,6 @@ static void meson_dw_hdmi_init(struct meson_dw_hdmi =
*meson_dw_hdmi)
>  {
>  	struct meson_drm *priv =3D meson_dw_hdmi->priv;
> =20
> -	/* Enable clocks */
> -	regmap_update_bits(priv->hhi, HHI_HDMI_CLK_CNTL, 0xffff, 0x100);
> -
> -	/* Bring HDMITX MEM output of power down */
> -	regmap_update_bits(priv->hhi, HHI_MEM_PD_REG0, 0xff << 8, 0);
> -
>  	/* Reset HDMITX APB & TX & PHY */
>  	reset_control_reset(meson_dw_hdmi->hdmitx_apb);
>  	reset_control_reset(meson_dw_hdmi->hdmitx_ctrl);

[Severity: High]
Does dropping these writes break HDMI restore on system resume?

meson_dw_hdmi_init() is called from meson_dw_hdmi_pm_resume() right before
dw_hdmi_resume().  DT assigned-clocks are only applied once in
platform_probe() via of_clk_set_defaults(), the isfr clock is not
re-enabled on resume, and the Meson clock drivers do not restore
HHI_HDMI_CLK_CNTL after suspend.

For HHI_MEM_PD_REG0, when U-Boot leaves the VPU on at boot,
meson_ee_pwrc_init_domain() marks the domain GENPD_FLAG_ALWAYS_ON and
meson_ee_pwrc_driver has no system PM callbacks.  genpd_sync_power_off()
skips always-on domains and leaves genpd->status as GENPD_STATE_ON, so
genpd_sync_power_on() returns early on resume without calling
meson_ee_pwrc_on() to power up HDMITX memory.

After suspend-to-RAM, meson_dw_hdmi_pm_resume() and dw_hdmi_resume() then
access HDMITX_TOP and DW-HDMI registers with the HDMI system clock
unconfigured or gated off and HDMITX memory potentially still powered
down, breaking HDMI reinitialization, HPD, and DDC recovery.

[Severity: Medium]
Does unconditionally dropping these writes regress pre-v6.11 DTBs?

power-domains and assigned-clocks are both optional in
amlogic,meson-dw-hdmi.yaml and were only added to in-tree DTBs in v6.11
(along with mapping isfr to CLKID_HDMI instead of CLKID_HDMI_PCLK on
GXBB/GXL/GXM).  Without them, meson_enable_clk(dev, "isfr") and
pm_runtime_resume_and_get() leave HHI_HDMI_CLK_CNTL unconfigured (or gated
off on GX) and HHI_MEM_PD_REG0 unchanged before dw_hdmi_probe().

Assuming U-Boot already programmed both registers does not hold for U-Boot
builds without CONFIG_VIDEO, headless boots where HDMI is hotplugged later
under Linux, or vendor bootloaders.  HDMI controller initialization, HPD,
and DDC setup will fail on those systems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-meson-drm-=
create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr?part=3D7
