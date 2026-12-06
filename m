Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5957606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 00:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iH0SNuvh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44FE910E427;
	Sun,  6 Dec 2026 00:05:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6A8710E427
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 00:05:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F0999600C8;
 Sun,  6 Dec 2026 00:05:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972E21F0093B;
 Sun,  6 Dec 2026 00:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796515533;
 bh=B5McdRs08Y1Os4bMyasqyOGIjH5f8z1kTIKEpcSoIvw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iH0SNuvh5OHYAyuMS6ACWMZQfR0rKL7r7vSaDrD6jTDqXWOSFwogXSnWDyCxBLkdO
 UbTl3Ffnm+4JptXH5FSvYHnVHYevGHh8CmbV7rKL15FT9Ffi6LHCs/JUsWjeVD8U4s
 XQ7GSrtVolNm5RIFYNvbDx7JWSAPBj3OQXmecf5YYbQ6QJJCKvF213Rjh3Nc6/3iO3
 OcOD2OvZ5rSXwZHEcU2K0dE0UJyCfzpbVDy+kcWlUiSxhmy8uQDY6ghy7Tqqf0HYAk
 Vz0esCiVQwK741poOG1xg+ftG+pb7+TabW/4HwNCz/Fx3fkyAIgvprn0qUfOH804Gg
 0TMmTS4omzdVQ==
Message-ID: <sashiko-outbox-252014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] drm/bridge: analogix_dp: deassert DP_PHY_PD on
 power-on for exynos
To: "Alexandre Marquet" <tb@a-marquet.fr>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-drm-misc-next-manta-auxbus-v2-1-390b739ce0db@a-marquet.fr>
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
 <20261206-drm-misc-next-manta-auxbus-v2-1-390b739ce0db@a-marquet.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 00:05:33 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/bridge: analogix_dp: inconsistent DP_INC_BG/DP_EXP_BG
  handling
- [Medium] drm/bridge: analogix_dp: race on ANALOGIX_DP_PHY_PD across
  usleep_range()
- [Low] drm/bridge: analogix_dp: duplicate phy_pd_addr selection
- [Low] drm/bridge: analogix_dp: missing Fixes trailer for commit
  3efe2ace7f5b
--

commit e3a21064f453e8400203ca43063c75345a3ecad6
Author: Alexandre Marquet <tb@a-marquet.fr>

> drm/bridge: analogix_dp: deassert DP_PHY_PD on power-on for exynos
>
> On exynos platforms at least, calling
> analogix_dp_set_analog_power_down() to power on (with enable=3Dfalse)
> AUX_BLOCK or CH[0-3] currently produces no effect, unless the function
> is first called to power on everything (by setting block to POWER_ALL or
> ANALOG_TOTAL). The reason for this is that DP_PHY_PD being asserted
> (which is its default state) renders every other register bit
> ineffective.
>
> This is particularly an issue for DP AUX channel initialization, that
> tends to happen before anything else (e.g., to request EDID), and thus,
> before anything has any chance to request a power on of the whole analog
> section of the chip.
>
> This commit allows analogix_dp_set_analog_power_down() to power on any
> block, by deasserting DP_PHY_PD if needed. Care is also taken to release
> the bandgap power-down bit DP_INC_BG, as appropriate, on power-on.
>
> Signed-off-by: Alexandre Marquet <tb@a-marquet.fr>

[Severity: Low]
This fixes the early AUX power-on regression introduced when commit
3efe2ace7f5b ("drm/bridge: analogix_dp: move basic controller init into
runtime PM") removed analogix_dp_init_analog_func() from
analogix_dp_init_dp().  Should this include:

  Fixes: 3efe2ace7f5b ("drm/bridge: analogix_dp: move basic controller init=
 into runtime PM")

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c b/drivers/=
gpu/drm/bridge/analogix/analogix_dp_reg.c
> index c1344a3f013ab..894be581a3902 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
> @@ -245,6 +245,47 @@ void analogix_dp_set_pll_power_down(struct analogix_=
dp_device *dp, bool enable)
>  	writel(reg, dp->reg_base + pd_addr);
>  }
> =20
> +static void analogix_dp_set_aux_ch_power_down(struct analogix_dp_device =
*dp,
> +					      u32 mask,
> +					      bool enable)
> +{
> +	u32 reg;
> +	u32 phy_pd_addr =3D ANALOGIX_DP_PHY_PD;
> +
> +	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
> +		phy_pd_addr =3D ANALOGIX_DP_PD;

[Severity: Low]
This isn't a bug, but analogix_dp_set_analog_power_down() is the only
caller and already computes phy_pd_addr.  Passing phy_pd_addr as an
argument would avoid duplicating the Rockchip check.

> +
> +	reg =3D readl(dp->reg_base + phy_pd_addr);
> +	if (enable) {
> +		reg |=3D mask;
> +	} else {
> +		if (dp->plat_data && (dp->plat_data->dev_type =3D=3D EXYNOS_DP)) {
> +			/* Make sure to release the bandgap power-down bit */
> +			if (reg & DP_INC_BG) {
> +				reg |=3D AUX_PD | CH0_PD | CH1_PD | CH2_PD | CH3_PD;
> +				writel(reg, dp->reg_base + phy_pd_addr);
> +				usleep_range(10, 15);
> +				reg &=3D ~DP_INC_BG;
> +				writel(reg, dp->reg_base + phy_pd_addr);
> +				usleep_range(10, 15);
> +			}
> +
> +			/* On exynos, register AUX_PD and CH[0-3]_PD have no
> +			 * effect if DP_PHY_PD is asserted. So, when powering
> +			 * any of them up, we need to deassert DP_PHY_PD first.
> +			 */
> +			if (reg & DP_PHY_PD) {
> +				reg |=3D AUX_PD | CH0_PD | CH1_PD | CH2_PD | CH3_PD;
> +				reg &=3D ~DP_PHY_PD;
> +			}
> +		}

[Severity: Medium]
As reported by Inki Dae on v1 [1], does this leave DP_EXP_BG set when
powering on AUX_BLOCK or CH[0-3]_BLOCK after POWER_ALL power-down?

POWER_ALL with enable=3Dtrue (such as in analogix_dp_enable_psr()) writes
DP_ALL_PD (0xff), setting both DP_INC_BG and DP_EXP_BG.  This path
clears DP_INC_BG and DP_PHY_PD but leaves DP_EXP_BG set, unlike
POWER_ALL with enable=3Dfalse which clears both via writel(0x00, ...).

In addition, case ANALOG_TOTAL uses DP_INC_BG as Rockchip's master
analog power-down bit (while Exynos uses DP_PHY_PD), so guarding the
DP_INC_BG release only under EXYNOS_DP leaves Rockchip unhandled if
bits 7:6 are Rockchip-only.

> +
> +		reg &=3D ~mask;
> +	}
> +
> +	writel(reg, dp->reg_base + phy_pd_addr);
> +}

[Severity: Medium]
Can a concurrent AUX error recovery race with POWER_ALL power-on across
the two usleep_range(10, 15) calls and power down CH0..CH3?

CPU0                                  CPU1
analogix_dp_bridge_atomic_enable()
  analogix_dp_set_bridge()
    ...POWER_ALL, 0
    writel(DP_ALL_PD, ...)
    usleep_range(10, 15)
                                      analogix_dpaux_transfer()
                                        analogix_dp_transfer()
                                          analogix_dp_init_aux()
                                            ...AUX_BLOCK, false
                                            reg =3D readl(...) /* 0xff */
                                            usleep_range(10, 15)
                                            writel(0x7f, ...)
                                            usleep_range(10, 15)
    writel(0x7f, ...)
    usleep_range(10, 15)
    writel(0x00, ...)
                                            writel(0x4f, ...)
                                            <-- powers down CH0..CH3

Nonblocking atomic commits run analogix_dp_set_bridge() without modeset
locks, while AUX transfers (such as EDID probing or /dev/drm_dp_aux*)
hold only dp->aux.hw_mutex.

Holding the stale register snapshot across two usleep_range(10, 15)
calls lets CPU1 overwrite CPU0's 0x00 with 0x4f and power down the
main-link lanes, causing link training failures or a blank display.
Serializing ANALOGIX_DP_PHY_PD updates with a mutex would prevent this.

[1] https://lore.kernel.org/r/CAAQKjZPYAn98+8Wtjesr7GCh1s_pX8mWizW=3DHoY5Pj=
9xO9St=3DQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-drm-misc-n=
ext-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr?part=3D1
