Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1ED7606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9tCclJE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C1CF10E658;
	Mon, 28 Dec 2026 05:28:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65E0C10E658
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:27:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4DABB4228E;
 Mon, 28 Dec 2026 05:27:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C42A71F000D9;
 Mon, 28 Dec 2026 05:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798435675;
 bh=DQFIMJV5pM3DUK++t7mX7DKiGiNxNFt7IqWSADdkj0I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d9tCclJE+rhJfA7R/7oxLDyUn4EK2XaI/LHJQ/UBnD+z7UZXhJJ4vuDXnllcI56cD
 jtrfeNLFBgNM2dn87JVz2m5a2IZANoq6A3rNWQEgsI6v0g8rb3an87xRyJPWgbAvAN
 nER6X9gxtbzlhKHenZeJAKksGCbzremfayShd/OlyIheplk1aGOuxP8pTyW/PT49Cd
 4wxyzEKYtiZKTbTCBI+48IYfAQi6yH/hCjCcpNHqoPmV5iHf49FdmQHjiHU2H4cmHP
 7i+QQEtFbISX5W9mp+8lZsMj0jsUnjIeSVF/XgIXU+epZzpUTsePvkd6QUoq/SGA8O
 vLXTeBno6ZVfQ==
Message-ID: <sashiko-outbox-290000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] drm/meson: cvbs: switch to PHY consumer API
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-cvbs-community-v2-4-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-4-aae2a041b48b@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:27:53 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/meson: weak imply PHY_MESON_CVBS_DAC causes permanent
  -EPROBE_DEFER
- [High] drm/meson: deferred-probe livelock in
  meson_encoder_cvbs_get_pdev_phy()
- [High] drm/meson: missing device_link causes UAF on CVBS PHY sysfs
  unbind
- [High] drm/meson: UAF in meson_encoder_cvbs_detach() when DRM fd
  outlives unbind
- [Medium] drm/meson: broken CVBS connector registered when DAC PHY is
  unavailable
- [Medium] drm/meson: leaked synthetic pdev and ctx on swallowed PHY
  error
- [Medium] drm/meson: fallback PHY drvdata bypass races unbind and omits
  device link
- [Medium] drm/meson: sync probe assumption breaks
  meson_encoder_cvbs_get_pdev_phy()
- [Medium] drm/meson: unlocked drvdata UAF race in
  meson_encoder_cvbs_get_pdev_phy()
- [Medium] drm/meson: unbalanced phy_power_off() in
  meson_encoder_cvbs_atomic_disable()
- [Medium] drm/meson: removing VDAC disable in meson_venc_init() breaks
  resume/non-CVBS
--

commit afec9a8a8d021f5bed204278b074b9750fd7efc1
Author: Cheng Li <cheng.li@amlogic.com>

drm/meson: cvbs: switch to PHY consumer API

This commit switches the Meson CVBS encoder from direct HHI_VDAC_CNTL
register writes to the generic PHY consumer API, adding a synthetic
platform device fallback for DTBs without a CVBS DAC PHY node.

> For backwards compatibility with old .dtbs that don't have a CVBS DAC
> PHY node, dynamically register a platform device (which creates a
> lookup entry to compensate for the missing .dtb entry) so the PHY
> driver can be probed via its platform_device_id table.

[Severity: Medium]
Is this description accurate?  Neither meson_encoder_cvbs.c nor
phy-meson-cvbs-dac.c calls phy_create_lookup().

Instead, phy_meson_cvbs_dac_probe() stashes the struct phy in driver data
via platform_set_drvdata(), and meson_encoder_cvbs_get_pdev_phy() and
meson_encoder_cvbs_phy_release() reach directly into phy->ops->owner and
&phy->dev, bypassing the PHY consumer API's locking and device-link
handling.

> diff --git a/drivers/gpu/drm/meson/Kconfig b/drivers/gpu/drm/meson/Kconfig
> index 417f79829cf8f..09312aa449d6c 100644
> --- a/drivers/gpu/drm/meson/Kconfig
> +++ b/drivers/gpu/drm/meson/Kconfig
> @@ -13,6 +13,7 @@ config DRM_MESON
>  	select REGMAP_MMIO
>  	select MESON_CANVAS
>  	select CEC_CORE if CEC_NOTIFIER
> +	imply PHY_MESON_CVBS_DAC

[Severity: High]
Does using imply here cause a permanent -EPROBE_DEFER regression that
breaks all Meson DRM outputs (HDMI, MIPI-DSI, and CVBS) on valid builds?

With imply, CONFIG_PHY_MESON_CVBS_DAC=3Dn (with GENERIC_PHY=3Dy or =3Dn) and
CONFIG_DRM_MESON=3Dy with CONFIG_PHY_MESON_CVBS_DAC=3Dm are all allowed.  W=
hen
the PHY driver is disabled or not yet loaded, devm_phy_optional_get() on a
DTB with a cvbs-dac node returns -EPROBE_DEFER from
of_phy_provider_lookup(), and meson_encoder_cvbs_get_pdev_phy() on a legacy
DTB sees NULL driver data and also returns -EPROBE_DEFER (and for a built-in
DRM_MESON with modular PHY_MESON_CVBS_DAC, MODULE_SOFTDEP has no effect
while devres immediately unregisters ctx->pdev before udev can autoload it).

Because meson_drv_bind_master() aborts on any non-zero return from
meson_encoder_cvbs_probe(), the entire Meson DRM driver fails to bind.

> diff --git a/drivers/gpu/drm/meson/meson_encoder_cvbs.c b/drivers/gpu/drm=
/meson/meson_encoder_cvbs.c
> index f5de3d5c2dfb0..32f35276e559f 100644
> --- a/drivers/gpu/drm/meson/meson_encoder_cvbs.c
> +++ b/drivers/gpu/drm/meson/meson_encoder_cvbs.c

[ ... ]

> +static void meson_encoder_cvbs_detach(struct drm_bridge *bridge)
> +{
> +	struct meson_encoder_cvbs *meson_encoder_cvbs =3D
> +					bridge_to_meson_encoder_cvbs(bridge);
> +	int ret;
> +
> +	if (!meson_encoder_cvbs->phy)
> +		return;
> +
> +	ret =3D phy_exit(meson_encoder_cvbs->phy);
> +	if (ret)
> +		dev_warn(meson_encoder_cvbs->priv->dev,
> +			"Failed to exit the CVBS DAC\n");
> +}

[Severity: High]
Can meson_encoder_cvbs_detach() hit a use-after-free on
meson_encoder_cvbs->phy when an open DRM fd outlives driver unbind?

The PHY release is tied to priv->dev devres via devm_phy_optional_get() or
devm_add_action_or_reset(), whereas drm_mode_config_cleanup() ->
drm_encoder_cleanup() -> drm_bridge_detach() -> meson_encoder_cvbs_detach()
is drmm-managed and runs only on the final drm_dev_put().

If meson_drv_unbind() runs while userspace holds /dev/dri/cardX open,
take_down_aggregate_device() immediately releases priv->dev devres, freeing
priv and destroying ctx->pdev and struct phy (or dropping the DT PHY
reference).  Closing the fd later then invokes phy_exit() on the freed or
put PHY and can dereference freed priv->dev on error.

[ ... ]

> +	if (encoder_cvbs->phy) {
> +		ret =3D phy_power_on(encoder_cvbs->phy);
> +		if (ret)
> +			dev_err(encoder_cvbs->priv->dev,
> +				"Failed to power on CVBS PHY: %d\n", ret);
>  	}
>  }
> =20
>  static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
>  					      struct drm_atomic_commit *state)
>  {
> -	struct meson_encoder_cvbs *meson_encoder_cvbs =3D
> -					bridge_to_meson_encoder_cvbs(bridge);
> -	struct meson_drm *priv =3D meson_encoder_cvbs->priv;
> +	struct meson_encoder_cvbs *encoder_cvbs =3D bridge_to_meson_encoder_cvb=
s(bridge);
> +	struct meson_drm *priv =3D encoder_cvbs->priv;
> =20
>  	/* Disable CVBS VDAC */
> -	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
> -		regmap_write(priv->hhi, HHI_VDAC_CNTL0_G12A, 0);
> -		regmap_write(priv->hhi, HHI_VDAC_CNTL1_G12A, 0);
> -	} else {
> -		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 0);
> -		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 8);
> -	}
> +	if (encoder_cvbs->phy)
> +		phy_power_off(encoder_cvbs->phy);

[Severity: Medium]
Can meson_encoder_cvbs_atomic_disable() call phy_power_off() without a
matching successful phy_power_on()?

If phy_power_on() fails in meson_encoder_cvbs_atomic_enable() (or an
earlier WARN_ON() returns early), phy->power_count stays at 0.
phy_power_off() does not guard against zero, so it decrements
phy->power_count to -1 and performs unbalanced phy_pm_runtime_put() and
regulator_disable() calls; the next phy_power_on() then sees power_count !=
=3D
0 and skips phy->ops->power_on(), leaving the VDAC unpowered.  Tracking
whether the PHY was powered on would avoid this imbalance.

[ ... ]

> +static struct phy *meson_encoder_cvbs_get_pdev_phy(struct device *dev,
> +						   const char *phy_name)
> +{
> +	int ret;
> +	struct phy *phy;
> +	struct platform_device *pdev;
> +	struct meson_encoder_cvbs_pdev_ctx *ctx;
> +
> +	ctx =3D kzalloc_obj(*ctx, GFP_KERNEL);
> +	if (!ctx)
> +		return ERR_PTR(-ENOMEM);
> +
> +	ret =3D devm_add_action_or_reset(dev, meson_encoder_cvbs_phy_release, c=
tx);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	pdev =3D platform_device_register_simple(phy_name, PLATFORM_DEVID_NONE,=
 NULL, 0);
> +	if (IS_ERR(pdev))
> +		return ERR_CAST(pdev);
> +	ctx->pdev =3D pdev;

[Severity: High]
Does registering a synthetic platform device here cause a deferred-probe
livelock that hangs kernel boot on legacy DTBs?

meson_encoder_cvbs_probe() runs in meson_drv_bind_master() before
component_bind_all(), meson_encoder_hdmi_probe(), and
meson_encoder_dsi_probe().  When platform_device_register_simple()
synchronously binds phy-meson-cvbs-dac, driver_bound() increments
deferred_trigger_count.  If a later step in meson_drv_bind_master() returns
-EPROBE_DEFER, devres teardown unregisters ctx->pdev, and
driver_probe_device() sees deferred_trigger_count changed and immediately
re-queues the deferred probe in an endless loop, blocking
deferred_probe_initcall() at flush_work(&deferred_probe_work).

> +	phy =3D platform_get_drvdata(pdev);
> +	if (!phy)
> +		return ERR_PTR(-EPROBE_DEFER);

[Severity: Medium]
Does reading platform_get_drvdata(pdev) immediately after
platform_device_register_simple() break when asynchronous probing is
enabled?

With driver_async_probe=3D* or driver_async_probe=3Dphy-meson-cvbs-dac,
__device_attach() schedules __device_attach_async_helper() and returns
before phy_meson_cvbs_dac_probe() executes.  platform_get_drvdata(pdev)
then sees NULL, returns -EPROBE_DEFER, and devres unwind unregisters
ctx->pdev before the async probe can settle, breaking display bind on
legacy DTBs.

> +	/*
> +	 * platform_get_drvdata() does not bump the module reference
> +	 * count like devm_phy_get() does, so do it manually here.
> +	 */
> +	if (!try_module_get(phy->ops->owner))
> +		return ERR_PTR(-ENODEV);
> +	get_device(&phy->dev);

[Severity: Medium]
Can concurrent unbind or module removal of phy-meson-cvbs-dac cause a
use-after-free between platform_get_drvdata(pdev) and get_device(&phy->dev)?

Neither device_lock(&pdev->dev) nor phy_provider_mutex is held across the
driver-data read and reference acquisition:

CPU0                              CPU1
meson_encoder_cvbs_get_pdev_phy()
  phy =3D platform_get_drvdata(pdev)
                                  sysfs unbind / rmmod
                                    device_unbind_cleanup()
                                      devres_release_all()
                                        phy_destroy() -> kfree(phy)
  try_module_get(phy->ops->owner) <-- use-after-free

device_unbind_cleanup() also runs devres_release_all() before
dev_set_drvdata(dev, NULL), so platform_get_drvdata(pdev) itself can return
a freed struct phy.  Using the mutex-synchronized PHY lookup API (or
holding device_lock(&pdev->dev) across the read and refcount acquisition)
would close this window.

> +	ctx->phy =3D phy;
> +
> +	return phy;
> +}

[Severity: High]
Can unbinding the synthetic platform device via sysfs cause a deterministic
use-after-free on the next modeset?

try_module_get() and get_device(&phy->dev) do not prevent sysfs unbind of
ctx->pdev (phy_meson_cvbs_dac_driver does not set suppress_bind_attrs), and
there is no managed device_link between dev and &pdev->dev (nor fw_devlink,
since pdev has no DT node).  Unbinding ctx->pdev frees
phy_meson_cvbs_dac_priv and priv->regs[] via devres_release_all(&pdev->dev)
while meson-drm remains bound, so the next phy_power_on() or
phy_power_off() dereferences the freed priv returned by
phy_get_drvdata(phy).

[ ... ]

> +	encoder_cvbs->phy =3D meson_encoder_cvbs_get_pdev_phy(priv->dev, phy_na=
me);
> +	if (IS_ERR(encoder_cvbs->phy)) {
> +		if (PTR_ERR(encoder_cvbs->phy) =3D=3D -EPROBE_DEFER)
> +			return -EPROBE_DEFER;
> +
> +		dev_warn(priv->dev, "CVBS DAC PHY unavailable, CVBS disabled\n");
> +		encoder_cvbs->phy =3D NULL;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does swallowing non-EPROBE_DEFER errors here leak ctx and the synthetic
platform_device for the lifetime of meson-drm?

meson_encoder_cvbs_get_pdev_phy() registers meson_encoder_cvbs_phy_release()
up front and returns ERR_PTR(-ENODEV) on try_module_get() failure without
unregistering pdev or calling devm_release_action().  Because
meson_encoder_cvbs_get_phy() then returns 0 and meson-drm finishes binding,
devres never unwinds, leaving the orphaned platform_device (and its bound
PHY instance) and ctx allocated until unbind.

[ ... ]

> +	/* CVBS Connector DAC PHY */
> +	ret =3D meson_encoder_cvbs_get_phy(meson_encoder_cvbs);
> +	if (ret)
> +		return dev_err_probe(priv->dev, ret, "Failed to get CVBS DAC PHY\n");
> +
> +	drm_bridge_add(&meson_encoder_cvbs->bridge);

[Severity: Medium]
Does meson_encoder_cvbs_probe() still register a broken Composite connector
when the CVBS DAC PHY is unavailable?

When meson_encoder_cvbs_get_phy() logs that CVBS is disabled, it leaves
encoder_cvbs->phy as NULL and returns 0.  Because
meson_encoder_cvbs_probe() does not return early on !meson_encoder_cvbs->ph=
y,
it still registers the bridge, encoder, and Composite connector advertising
PAL and NTSC modes whose atomic_enable() skips phy_power_on() and never
powers on the VDAC.

> diff --git a/drivers/gpu/drm/meson/meson_venc.c b/drivers/gpu/drm/meson/m=
eson_venc.c
> index 4abd0c09b442e..502e04f8064f6 100644
> --- a/drivers/gpu/drm/meson/meson_venc.c
> +++ b/drivers/gpu/drm/meson/meson_venc.c

[ ... ]

> @@ -1968,15 +1964,6 @@ void meson_venc_disable_vsync(struct meson_drm *pr=
iv)
> =20
>  void meson_venc_init(struct meson_drm *priv)
>  {
> -	/* Disable CVBS VDAC */
> -	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
> -		regmap_write(priv->hhi, HHI_VDAC_CNTL0_G12A, 0);
> -		regmap_write(priv->hhi, HHI_VDAC_CNTL1_G12A, 8);
> -	} else {
> -		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 0);
> -		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 8);
> -	}
> -
>  	/* Power Down Dacs */
>  	writel_relaxed(0xff, priv->io_base + _REG(VENC_VDAC_SETTING));

[Severity: Medium]
Does removing the HHI VDAC disable writes from meson_venc_init() regress
non-CVBS boards and system suspend/resume?

On boards without a CVBS connector in DT, meson_encoder_cvbs_probe() returns
early before acquiring the PHY, leaving any bootloader-enabled VDAC powered
on.  Across system suspend/resume, meson_drv_pm_resume() calls
meson_venc_init() without re-running phy_init() (and
phy_meson_cvbs_dac_driver defines no dev_pm_ops), so an inactive VDAC is
never disabled on wakeup and an active CVBS output never re-clears
HHI_VDAC_CNTL0 bits 31..24 that phy_meson_cvbs_dac_init() only zeroes once
at attach time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-cvbs-commu=
nity-v2-0-aae2a041b48b@amlogic.com?part=3D4
