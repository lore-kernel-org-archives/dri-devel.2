Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89CA7606A33C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTRCABzt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9FB610F335;
	Mon,  7 Dec 2026 12:48:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE38C10F335
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:48:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9556F41F33;
 Mon,  7 Dec 2026 12:48:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672B81F0093B;
 Mon,  7 Dec 2026 12:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796647690;
 bh=FQ47YZ0CKbqf4UDUvL0bE6NK2GIxtWCMRTUiCZLd8UE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MTRCABzt8fVtfE/ecshLwT8zCPk7JweSHe4aGx7KjAlQI7datiGGmznXQo/umTdoD
 E77SJn3vLKGZBeWEiRkTKzIDBBd8qcD48lUL1xsODE/BQ2K0st6GtrTjgaKedVEpAJ
 /OKQGvAesC89TPaQ6Kd610qT3iaYkaLaiqnivOjynfrab47ObmFwWyme0HoTuXI+nO
 67vreh1o+wFWZAKw6BJ55GZuyXUZy1E5VIhdbm6JJd/0U2bbPfCtHKeCXHqZAgaKpy
 toSy8FPT19p+PdTYVt0FxaJ0ZCxRpqu68xVwjoAD8Ld6LRgy3/rliKymjXz20H/FUv
 /BK+NuQtL0Evg==
Message-ID: <sashiko-outbox-254050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 18/21] drm/bridge: analogix_dp: Declare
 DRM_BRIDGE_OP_HPD for hotplug reporting
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207110112.2487420-19-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
 <20261207110112.2487420-19-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:48:09 +0000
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
- [High] drm/bridge: analogix_dp: empty hpd_disable() leaves IRQ active
  on suspend
- [Medium] drm/bridge: analogix_dp: no-op hpd_enable()/hpd_disable()
  keep IRQ/PM active
- [Low] drm/bridge: analogix_dp: race writing bridge->ops in
  analogix_dp_bind()
--

commit 0b5786929a727ea1b52959d56b9b47381c82a458
Author: Damon Ding <damon.ding@rock-chips.com>

drm/bridge: analogix_dp: Declare DRM_BRIDGE_OP_HPD for hotplug reporting

This commit advertises DRM_BRIDGE_OP_HPD on platforms that support
hotplug detection, adds hpd_enable and hpd_disable bridge callbacks, and
reports hotplug events via drm_bridge_hpd_notify() from the IRQ thread.

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.c
> index 6db2bb97ad1ca..a9112c6884413 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c

[ ... ]

> @@ -1284,6 +1286,14 @@ static void analogix_dp_bridge_atomic_post_disable=
(struct drm_bridge *bridge,
>  		DRM_ERROR("Failed to enable psr (%d)\n", ret);
>  }
> =20
> +static void analogix_dp_bridge_hpd_enable(struct drm_bridge *bridge)
> +{
> +}
> +
> +static void analogix_dp_bridge_hpd_disable(struct drm_bridge *bridge)
> +{
> +}
> +

[Severity: High]
Can leaving analogix_dp_bridge_hpd_disable() as a no-op cause unclocked
MMIO accesses from analogix_dp_irq_thread() during system suspend and
resume on RK3588 and RK3576?

On platforms using native HPD, analogix_dp_bind() keeps dp->irq enabled
and holds a runtime PM reference across the entire bind lifetime.  During
system suspend, rockchip_drm_sys_suspend() calls
drm_mode_config_helper_suspend() -> analogix_dp_bridge_hpd_disable(),
which does nothing, and rockchip_dp_pm_ops then runs
pm_runtime_force_suspend() while device IRQs are still enabled:

CPU0 (system suspend)               CPU1 (dp->irq thread)
drm_mode_config_helper_suspend()
  analogix_dp_bridge_hpd_disable()
    /* no-op: IRQ & PM ref kept */
pm_runtime_force_suspend()
  pm_runtime_disable()
  analogix_dp_suspend()
    /* PHY off, clocks gated */
  /* usage_count > 1: stays
     RPM_ACTIVE */
                                    analogix_dp_irq_thread()
                                      pm_runtime_resume_and_get() -> 0
                                      analogix_dp_get_irq_type()
                                        readl(dp->reg_base + ...)
                                          <-- unclocked MMIO access

Because analogix_dp_bind() still holds its runtime PM reference
(usage_count > 1), pm_runtime_force_suspend() skips
pm_runtime_set_suspended() and leaves both runtime_status and last_status
as RPM_ACTIVE.  When dp->irq fires before suspend_device_irqs() or on
resume before pm_runtime_force_resume(), rpm_resume() sees disable_depth
> 0 with both statuses still RPM_ACTIVE and returns 1, so
pm_runtime_resume_and_get() returns 0 without resuming the hardware.
analogix_dp_irq_thread() then reads and writes dp->reg_base while clocks
and the PHY are off, which can cause a bus hang or SError.

In addition, HPD interrupts arriving on resume before
drm_kms_helper_poll_enable() run while bridge->hpd_cb is NULL and are
silently dropped now that DRM_BRIDGE_OP_HPD disables connector polling.
If pm_runtime_resume_and_get() does fail while the level-triggered
IRQF_ONESHOT line is asserted, returning IRQ_HANDLED without clearing the
interrupt status can also trigger an interrupt storm.

Moving enable_irq()/disable_irq() and the native-HPD runtime PM get/put
into analogix_dp_bridge_hpd_enable() and analogix_dp_bridge_hpd_disable()
would synchronize the IRQ and release the PM reference before suspend.

[ ... ]

> @@ -1296,6 +1306,8 @@ static const struct drm_bridge_funcs analogix_dp_br=
idge_funcs =3D {
>  	.attach =3D analogix_dp_bridge_attach,
>  	.edid_read =3D analogix_dp_bridge_edid_read,
>  	.detect =3D analogix_dp_bridge_detect,
> +	.hpd_enable =3D analogix_dp_bridge_hpd_enable,
> +	.hpd_disable =3D analogix_dp_bridge_hpd_disable,
>  };

[Severity: Medium]
Do these empty callbacks violate the drm_bridge_funcs.hpd_disable
contract and keep the controller runtime-active when HPD is never enabled
on this bridge?

drm_bridge_funcs.hpd_disable requires the bridge to stop calling
drm_bridge_hpd_notify() once it returns, yet dp->irq remains enabled.
When booted with drm_kms_helper.poll=3D0 (or when a downstream bridge
declares both DRM_BRIDGE_OP_DETECT and DRM_BRIDGE_OP_HPD), DRM never
calls drm_bridge_hpd_enable() on this bridge, yet analogix_dp_bind()
still holds the native-HPD runtime PM reference and keeps dp->irq, the
PHY, and clocks active indefinitely.

drm_bridge_hpd_enable() and drm_bridge_hpd_disable() already NULL-check
these callbacks as optional, so managing dp->irq and the native-HPD
runtime PM reference here would both satisfy the contract and avoid
unnecessary power draw.

[ ... ]

> @@ -1613,7 +1625,6 @@ int analogix_dp_bind(struct analogix_dp_device *dp,=
 struct drm_device *drm_dev)
>  		return ret;
>  	}
> =20
> -	bridge->ops =3D DRM_BRIDGE_OP_EDID | DRM_BRIDGE_OP_DETECT;
>  	bridge->of_node =3D dp->dev->of_node;
>  	bridge->type =3D DRM_MODE_CONNECTOR_eDP;
>  	ret =3D devm_drm_bridge_add(dp->dev, &dp->bridge);
> @@ -1626,6 +1637,10 @@ int analogix_dp_bind(struct analogix_dp_device *dp=
, struct drm_device *drm_dev)
>  		goto err_unregister_aux;
>  	}
> =20
> +	bridge->ops =3D DRM_BRIDGE_OP_EDID | DRM_BRIDGE_OP_DETECT;
> +	if (analogix_dp_supports_hpd(dp))
> +		bridge->ops |=3D DRM_BRIDGE_OP_HPD;
> +

[Severity: Low]
Does populating bridge->ops after devm_drm_bridge_add() introduce a data
race with /sys/kernel/debug/dri/bridges?

devm_drm_bridge_add() publishes &dp->bridge on the global bridge_list
with bridge->ops set to 0.  analogix_dp_bind() then mutates bridge->ops
with two plain unlocked stores while a concurrent reader of
/sys/kernel/debug/dri/bridges calls allbridges_show() ->
drm_bridge_debugfs_show_bridge() under bridge_lock and performs multiple
plain reads of bridge->ops.

This is a KCSAN data race that can print inconsistent ops output in
debugfs, and if drm_bridge_attach() fails, the bridge remains registered
on bridge_list with bridge->ops left at 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207110112.2487=
420-1-damon.ding@rock-chips.com?part=3D18
