Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D993606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIcBaedU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E15910E3EB;
	Mon,  7 Dec 2026 12:42:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D8C910E3EB
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:42:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A9E4041B24;
 Mon,  7 Dec 2026 12:42:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6751F0093B;
 Mon,  7 Dec 2026 12:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796647359;
 bh=oHyFwgnp6pIAEEqkF2fyk2hktlyZZ2BBCUV19ZpUvns=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dIcBaedU2XvnmW++kv+4TmUbi3Uu0eC+1JmHIf+no0bVk2MTsrLUhdN8oloY0kawq
 mdoc6SYGKllMtPllMGcRNfXnRtZDK7vaFFwJNH/3mdLnkZ8hU7sij8ok8GwRO2E+2W
 FgL7aq0d0Shx1EgCwYr2Jq5j4t4YPpOn9tYQCPp8VahC9fNmmTqJjFA3QBr9Qld3NQ
 rGP2ED0ARGAvrRHZCfiV7eg9cEl5JIQkacRle/ppJMMcUBR5CS0IkxsZg51RxUWtop
 7+ca3Y4lBiPaReeO8MY2S3wAdDC25SKpde3upwtXBGsEWD4F5vUU5oVLjkQ2rGxnYC
 111mcwSnKfp1g==
Message-ID: <sashiko-outbox-254040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 17/21] drm/bridge: analogix_dp: Manage pm runtime and
 IRQ for native HPD pin detection
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207110112.2487420-18-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
 <20261207110112.2487420-18-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:42:39 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/bridge: analogix_dp: bind PM ref skips suspend/PHY teardown
  on disable
- [Medium] drm/bridge: analogix_dp: HPD PM/IRQ in bind() instead of
  hpd_enable()
- [Medium] drm/bridge: analogix_dp: native HPD IRQ left enabled across
  system sleep
--

commit 5c1fa7c32d3a07e8fd4cddf16f59765e9ce482d3
Author: Damon Ding <damon.ding@rock-chips.com>

drm/bridge: analogix_dp: Manage pm runtime and IRQ for native HPD pin detec=
tion

This commit holds a runtime PM reference across analogix_dp_bind() and
analogix_dp_unbind() on RK3576 and RK3588 platforms using native HPD, and
limits hotplug IRQ enabling to configurations that support HPD.

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.c
> index e89c690984508..6db2bb97ad1ca 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c

[ ... ]

> @@ -1599,7 +1626,14 @@ int analogix_dp_bind(struct analogix_dp_device *dp=
, struct drm_device *drm_dev)
>  		goto err_unregister_aux;
>  	}
> =20
> -	enable_irq(dp->irq);
> +	if (analogix_dp_require_pm_for_hpd_irq(dp)) {
> +		ret =3D pm_runtime_resume_and_get(dp->dev);
> +		if (ret)
> +			goto err_unregister_aux;
> +	}

[Severity: High]
Does holding a runtime PM reference from bind to unbind break hardware
teardown and re-initialization across display disable/enable cycles on
RK3576 and RK3588?

analogix_dp_bridge_disable() writes DP_ALL_PD to ANALOGIX_DP_PD, then
calls pm_runtime_put_sync() without triggering analogix_dp_suspend() since
usage_count stays >=3D 1.  A later analogix_dpaux_transfer() on replug skips
analogix_dp_resume() and runs AUX while ANALOGIX_DP_PD still has DP_ALL_PD.

Because analogix_dp_stop_video() only runs via analogix_dp_resume() ->
analogix_dp_reset(), video stays enabled across disable and re-training.
Similarly, phy_power_off(dp->phy) only runs in analogix_dp_suspend(), so
the HDPTX PHY PLL and TX lanes stay powered on and unreset while idle.

> +
> +	if (analogix_dp_supports_hpd(dp))
> +		enable_irq(dp->irq);

[Severity: Medium]
Should the native HPD runtime PM reference and dp->irq be managed in
drm_bridge_funcs.hpd_enable() and hpd_disable() instead of
analogix_dp_bind() and analogix_dp_unbind()?

If a downstream bridge implements both DRM_BRIDGE_OP_HPD and
DRM_BRIDGE_OP_DETECT, drm_bridge_connector_init() selects the downstream
bridge as bridge_hpd and never enables HPD on analogix_dp, leaving dp->irq
enabled and unused while runtime suspend stays permanently blocked.

Tying PM and IRQ to bind() also leaves dp->irq enabled after
drm_mode_config_helper_suspend() calls drm_bridge_hpd_disable(), exposing
unclocked MMIO in analogix_dp_irq_thread() during sleep.  Moving them to
hpd_enable()/hpd_disable() fixes both without deadlocking the IRQ thread.

[Severity: Medium]
Can leaving dp->irq enabled across system sleep cause unclocked MMIO
accesses and an interrupt storm in analogix_dp_irq_thread()?

Because analogix_dp_bind() holds a runtime PM reference, usage_count is at
least 2 during suspend, so pm_runtime_force_suspend() disables clocks and
PHY while leaving runtime_status as RPM_ACTIVE.  With disable_depth > 0,
rpm_resume() then makes pm_runtime_resume_and_get() return 0 immediately.

CPU0 (system resume)              CPU1 (IRQ thread)
dpm_resume_noirq()
  resume_device_irqs()
                                  analogix_dp_irq_thread()
                                    pm_runtime_resume_and_get() -> 0
dpm_resume()
  pm_runtime_force_resume()
    rockchip_dp_pre_init()
      reset_control_assert(rst)
                                    analogix_dp_get_irq_type()
                                      <-- unclocked / under-reset MMIO
                                    return IRQ_HANDLED
                                      <-- level-high IRQ storm

The same unclocked window opens on suspend before suspend_device_irqs().
Since the RK3588 and RK3576 eDP IRQs are IRQ_TYPE_LEVEL_HIGH with
IRQF_ONESHOT, failing to clear an asserted line causes it to re-trigger in
a tight loop.

Disabling dp->irq around pm_runtime_force_suspend() and
pm_runtime_force_resume() in system sleep callbacks avoids both this race
and any deadlock with the IRQ thread.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207110112.2487=
420-1-damon.ding@rock-chips.com?part=3D17
