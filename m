Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BB5606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BkzjqqsY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 130EE10E347;
	Mon,  7 Dec 2026 12:12:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A9F510E347
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:12:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A08F06023D;
 Mon,  7 Dec 2026 12:12:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A5A91F00936;
 Mon,  7 Dec 2026 12:12:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796645520;
 bh=PkmEqGN5W4Negg+tfp+T44PphFxm9AQjdeeh7XiFo2M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BkzjqqsYNCwdyFj2+SrJyAUaHoiHXRCeYnYUYkBScvIcqq0ZpFAbtWOiXRXAtlLdU
 hkobvxqjNV/UG2dCKkwW2BgzV700v/nn+vQIwhlSQjI6aEkwXzYxqPMHoMep/dPlz8
 jHIJVbfy9pCGXElPERTX0PP8NxbSuo6ucYbgoEvU7jlhB35XSslp7xiT42wllLA6l3
 EzC7r+/GGKv+l9Mvt4VyM8QqbWLcCjcwiXAbHxkvxEPHg0Zar8GPAIsGDP1VRIkvy9
 ZqKAXZ7xxnzb8tS9bVJx7fd1/2WpFKRckjY0AIdbB6zjxluoDaBAk6MioXYiBWFb3B
 kTTv/4PDq8O6Q==
Message-ID: <sashiko-outbox-253993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 12/21] drm/bridge: analogix_dp: Use platform-specific
 HPD detection scheme
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207110112.2487420-13-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
 <20261207110112.2487420-13-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:11:59 +0000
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
- [Medium] drm/bridge: analogix_dp: HPD deglitch written before
  analogix_dp_swreset()
- [Low] drm/bridge: analogix_dp: inaccurate commit message and missing
  rationale
- [Low] drm/bridge: analogix_dp: inconsistent NULL check in
  analogix_dp_reset()
--

commit eaf37d031e300893a620a16beb9df86f925afa92
Author: Damon Ding <damon.ding@rock-chips.com>

> drm/bridge: analogix_dp: Use platform-specific HPD detection scheme
>
> The Analogix DP controller provides two sets of interrupt sources for
> hotplug detection: HOTPLUG_CHG for any HPD level change, and the
> PLUG/HPD_LOST pair for connect/disconnect transitions respectively.
>
> On Rockchip platforms, configure the HPD deglitch filter and use
> HOTPLUG_CHG interrupt for hotplug detection. Other platforms retain the
> original PLUG + HPD_LOST scheme with unchanged deglitch values.
>
> Move the HPD deglitch configuration into analogix_dp_reset() so that
> platform-specific values are set alongside the existing register
> defaults in a single location. Update the threaded IRQ handler to check
> the corresponding interrupt flag based on platform type.
>
> Tested-by: Heiko Stuebner <heiko@sntech.de>
> Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

[Severity: Low]
The third paragraph says this moves the HPD deglitch configuration into
analogix_dp_reset(), but those writes were already there before this
patch.

Neither the commit message nor the comment in
analogix_dp_config_interrupt() explains what goes wrong with PLUG +
HPD_LOST on Rockchip platforms to require HOTPLUG_CHG and a 2 ms
deglitch.

It would also help to document how 0x80 and 0xbb are derived (0xbb80 =3D
48000 cycles at 24 MHz =3D 2 ms) and why the 2 ms deglitch and masking
DP_IRQ_TYPE_IRQ_HPD apply across all Rockchip SoCs.

[ ... ]

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c b/drivers/=
gpu/drm/bridge/analogix/analogix_dp_reg.c
> index 0f1406e4a5d39..025da25463a83 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c
> @@ -160,8 +160,13 @@ void analogix_dp_reset(struct analogix_dp_device *dp)
>  	writel(0x0, dp->reg_base + ANALOGIX_DP_PKT_SEND_CTL);
>  	writel(0x0, dp->reg_base + ANALOGIX_DP_HDCP_CTL);
> =20
> -	writel(0x5e, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
> -	writel(0x1a, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
> +	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {

[Severity: Low]
As reported by Dan Carpenter on v7 [1], earlier in analogix_dp_reset()
dp->plat_data is checked for NULL before dereferencing
dp->plat_data->dev_type, while this new check dereferences it
unconditionally.

Although analogix_dp_probe() already rejects a NULL plat_data, the
inconsistency triggers a smatch error.  Removing the redundant NULL check
earlier in analogix_dp_reset() or caching the rockchip check in a local
bool avoids it.

> +		writel(0x80, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
> +		writel(0xbb, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
> +	} else {
> +		writel(0x5e, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
> +		writel(0x1a, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
> +	}

[Severity: Medium]
Can analogix_dp_swreset() overwrite these Rockchip HPD deglitch values?

analogix_dp_init_dp() calls analogix_dp_reset() immediately before
analogix_dp_swreset(), which writes RESET_DP_TX to
ANALOGIX_DP_TX_SW_RESET, and neither HPD deglitch register is written
again afterward.

As commit 75435c742bc9 ("video: exynos_dp: move setting analog parameter
and interrupt to after sw reset") notes, SW reset restores DP TX registers
to their initial values, which is why the other non-default settings run
after analogix_dp_swreset().

If RESET_DP_TX resets ANALOGIX_DP_HPD_DEGLITCH_L/H back to 0x5e and 0x1a,
the 2 ms deglitch filter paired with HOTPLUG_CHG is silently lost, risking
spurious hotplug events on HPD bounce.

Programming the deglitch registers after analogix_dp_swreset() (for
example in analogix_dp_init_hpd()) would ensure the values persist.

[1] https://lore.kernel.org/r/20261127191930.YPrJQfCE-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207110112.2487=
420-1-damon.ding@rock-chips.com?part=3D12
