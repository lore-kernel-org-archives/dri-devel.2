Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC2B606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/5yRVQ+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C2C810F33A;
	Mon,  7 Dec 2026 12:55:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2682310F31D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:55:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 56110620F1;
 Mon,  7 Dec 2026 12:55:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0065D1F00A07;
 Mon,  7 Dec 2026 12:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796648125;
 bh=oZDioaRWENVL5UR864p48giXeJgORuCGo9EkKZbo8j8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L/5yRVQ+KDMCqtYySY3fHFLDXNObhiS7mO2IWaqJ+B7HcgkhRT8/VfFgOlWc9oEvF
 zCmrUiNXqQoxtJX7Q/iHg+VlQSrxsGoJ0Dkt6mRrimtdRRFUrZUA+GhNc7uD+3GP7z
 2EJtBF7TejcK7QECVkpDSi/pnuuUneLfeDDCIYerJ6bGRsFmIezzeVXzfsILH91P/2
 COknuuvPT0Hx5PRAZ32jbMCddeMOpqMQnkRbHztsQ+e9JqNRxp6pAHw9+m1hhtnvTO
 UdsqxPQ9eAsz/LzyhbPkjM1LDpvWFHntYc7BUFUWvKe7mEBZ6k9gldHL8VIKrtcZTa
 gdh4iK1mI3bNg==
Message-ID: <sashiko-outbox-254069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 19/21] drm/bridge: analogix_dp: Drop plug status
 polling in analogix_dp_detect_hpd()
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207110112.2487420-20-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
 <20261207110112.2487420-20-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:55:24 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/bridge: analogix_dp_detect_hpd() breaks non-aux-bus eDP
  panel enable
- [High] drm/bridge: analogix_dp_detect_hpd() single-shot read races
  with HPD deglitch
- [Medium] drm/bridge: analogix_dp_detect_hpd() breaks on short IRQ_HPD
  pulses
- [Medium] drm/bridge: analogix_dp_aux_done_probing() leaks next_bridge
  reference
--

commit e1b3b986be91b10bfb4956d64d49cf04f4ba35fc
Author: Damon Ding <damon.ding@rock-chips.com>

drm/bridge: analogix_dp: Drop plug status polling in analogix_dp_detect_hpd=
()

This commit removes the 100 ms plug status polling loop from
analogix_dp_detect_hpd(), applying force-hpd up front when configured
and reading the HPD status once.

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.c
> index a9112c6884413..7ce70e067b03e 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> @@ -88,40 +88,14 @@ static void analogix_dp_init_dp(struct analogix_dp_de=
vice *dp)
> =20
>  static int analogix_dp_detect_hpd(struct analogix_dp_device *dp)
>  {
> -	int timeout_loop =3D 0;
> -
> -	while (timeout_loop < DP_TIMEOUT_LOOP_COUNT) {
> -		if (analogix_dp_get_plug_in_status(dp) =3D=3D 0)
> -			return 0;
> -
> -		timeout_loop++;
> -		usleep_range(1000, 1100);
> -	}
> -
> -	/*
> -	 * Some edp screen do not have hpd signal, so we can't just
> -	 * return failed when hpd plug in detect failed, DT property
> -	 * "force-hpd" would indicate whether driver need this.
> -	 */
> -	if (!dp->force_hpd)
> -		return -ETIMEDOUT;
> -
> -	/*
> -	 * The eDP TRM indicate that if HPD_STATUS(RO) is 0, AUX CH
> -	 * will not work, so we need to give a force hpd action to
> -	 * set HPD_STATUS manually.
> -	 */
> -	dev_dbg(dp->dev, "failed to get hpd plug status, try to force hpd\n");
> -
> -	analogix_dp_force_hpd(dp);
> +	if (dp->force_hpd)
> +		analogix_dp_force_hpd(dp);

[Severity: High]
Does removing the polling loop unconditionally break enable on
non-aux-bus eDP panels that do not use force-hpd?

For platform-probed eDP panels without panel hpd-gpios or no-hpd,
panel_edp_platform_probe() passes aux =3D NULL, so
panel_edp_can_read_hpd() is false and panel_edp_prepare_once() returns
without waiting for HPD assertion.

On boards like rk3288-veyron-edp with innolux,n116bge (zero hpd_reliable
delay), analogix_dp_bridge_atomic_enable() retries
analogix_dp_set_bridge() only 5 times with usleep_range(10, 11).  This
fails before the panel asserts HPD, leaving the display blank.

Handling dp->force_hpd before the polling loop would avoid the 100 ms
delay on force-hpd boards without regressing other boards.

[Severity: High]
Can a single read of HPD_STATUS race with the hardware HPD deglitch
filter right after runtime PM resume?

All callers resume the controller right before calling
analogix_dp_detect_hpd().  During resume, analogix_dp_reset() clears
ANALOGIX_DP_SYS_CTL_3 and sets the HPD deglitch filter to 2 ms on
Rockchip (0xbb80 at 24 MHz) or ~281 us on Exynos (0x1a5e).

Only usleep_range(10, 11) in analogix_dp_init_aux() elapses before
HPD_STATUS is read, so it returns 0 even when HPD is asserted.  Bridge
detect then reports disconnected, I2C-over-AUX EDID reads abort on
-EINVAL, and analogix_dp_set_bridge() fails to enable the link.

>  	if (analogix_dp_get_plug_in_status(dp) !=3D 0) {
> -		dev_err(dp->dev, "failed to get hpd plug in status\n");
> +		dev_dbg(dp->dev, "hpd status is detected as disconnected\n");
>  		return -EINVAL;
>  	}

[Severity: Medium]
Will a single HPD sample also return -EINVAL if it lands during a valid
0.5-1.0 ms DisplayPort IRQ_HPD low pulse?

On GPIO HPD boards (dp->hpd_gpiod), analogix_dp_get_plug_in_status()
reads the raw GPIO without deglitching, and Exynos native HPD only
deglitches ~281 us.

Commit 606c5e64c6bc ("drm/bridge: analogix_dp: Extend hpd check time to
100ms") extended polling specifically for short HPD pulses; without it,
an IRQ_HPD pulse can trigger spurious AUX, enable, or detect failures.

[Severity: Medium]
In analogix_dp_aux_done_probing() (modified earlier in this series by
commit "drm/bridge: analogix_dp: Use bridge->next_bridge instead of
plat_data field"), can bridge->next_bridge leak a drm_bridge reference?

drivers/gpu/drm/bridge/analogix/analogix_dp_core.c:analogix_dp_aux_done_pro=
bing() {
	...
	bridge->next_bridge =3D of_drm_get_bridge_by_endpoint(dp->dev->of_node, po=
rt, 0);
	if (IS_ERR(bridge->next_bridge)) {
		if (PTR_ERR(bridge->next_bridge) =3D=3D -ENODEV)
			bridge->next_bridge =3D NULL;
		else
			return PTR_ERR(bridge->next_bridge);
	}

	return component_add(dp->dev, plat_data->ops);
}

If component_add() fails, bridge->next_bridge is not released while
dp->dev remains bound.  Likewise, unbinding and rebinding the aux-bus
panel driver invokes done_probing() again and overwrites
bridge->next_bridge without putting the previous reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207110112.2487=
420-1-damon.ding@rock-chips.com?part=3D19
