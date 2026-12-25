Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7A3606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 05:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kb81WBGM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E8AD10E266;
	Fri, 25 Dec 2026 05:30:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23A6B10E1E9
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 05:30:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 80B7960DEF;
 Fri, 25 Dec 2026 05:30:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2EE81F000DA;
 Fri, 25 Dec 2026 05:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798176652;
 bh=5dOenXUDgHAWB/yXaMXqBrPspTHkaXvm1cKmOax5l+U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Kb81WBGMXzbMOSvdTqAhkHLWKjOMXKRmS/bESTogT6i9Cldrkh6R0byROBQjaIbR1
 /4JfSg4EmMLS/4D0WSJ0iX1FLodgQZV9L8dBLIPzoc86TtVoogJt6yTRg6B4+IGMhK
 zQ/MIzSC3hHmffVK20e3GfXuWbm2BWgGdt3wUfFIqDWxHdXNdsXMSw+oY93DICQfE/
 UdoQT/J92aU62z9t7dCbZnFkaDi3ZpUHeis8SF47doS8dZWEs3HrD+Z1hqWxNmFKzo
 7a+OdCGjxQcJau/w1f6I9XK38ZWW7EES092u7HUT88BAtOqjXnGgMTS5/7x9BimrS1
 i3ruhtf+WZFsQ==
Message-ID: <sashiko-outbox-287927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] drm/meson: cvbs: switch to PHY consumer API
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261225-cvbs-community-v1-4-d672929ce26f@amlogic.com>
References: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
 <20261225-cvbs-community-v1-4-d672929ce26f@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 05:30:51 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/meson: undeclared variable priv in
  meson_encoder_cvbs_atomic_disable()
- [High] drm/meson: missing GENERIC_PHY select and weak imply cause
  permanent defer
- [High] drm/meson: UAF in meson_encoder_cvbs_phy_release() and bypassed
  PHY API
- [High] drm/meson: UAF in meson_encoder_cvbs_phy_release() after pdev
  unregister
- [High] drm/meson: UAF in meson_encoder_cvbs on sysfs unbind of CVBS
  PHY driver
- [High] drm/meson: UAF in meson_encoder_cvbs_detach() when DRM fd stays
  open
- [High] drm/meson: deferred-probe livelock and boot hang in
  meson_encoder_cvbs_get_pdev_phy()
- [Medium] drm/meson: non-functional CVBS connector registered when PHY
  unavailable
- [Medium] drm/meson: TOCTOU UAF race in
  meson_encoder_cvbs_get_pdev_phy()
- [Medium] drm/meson: leaked pdev and ctx on error in
  meson_encoder_cvbs_get_pdev_phy()
- [Medium] drm/meson: removing VDAC disable in meson_venc_init() breaks
  resume and non-CVBS boards
- [Medium] drm/meson: missing drm_bridge_remove() in
  meson_encoder_cvbs_probe()
--

commit 9759e5ab39d95c55fd4d7e7b3093488270a38976
Author: Cheng Li <cheng.li@amlogic.com>

drm/meson: cvbs: switch to PHY consumer API

This commit switches the Amlogic Meson CVBS encoder from direct
HHI_VDAC_CNTL register writes to the generic PHY consumer API, removes the
direct VDAC disable from meson_venc_init(), and adds a fallback platform
device registration for older DTBs without a CVBS DAC PHY node.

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
Can weak imply and the missing GENERIC_PHY select break all Meson DRM
outputs?

PHY_MESON_CVBS_DAC in drivers/phy/amlogic/Kconfig does not select
GENERIC_PHY, and drivers/phy/Makefile only builds amlogic/ when
CONFIG_GENERIC_PHY=3Dy.  When CONFIG_GENERIC_PHY=3Dn,
CONFIG_PHY_MESON_CVBS_DAC=3Dn, or CONFIG_DRM_MESON=3Dy with
CONFIG_PHY_MESON_CVBS_DAC=3Dm, no driver binds to the fallback platform
device and meson_encoder_cvbs_get_pdev_phy() returns -EPROBE_DEFER
permanently (on new DTBs, devm_phy_optional_get() does the same when
CONFIG_PHY_MESON_CVBS_DAC=3Dn).

Because meson_encoder_cvbs_probe() propagates -EPROBE_DEFER to
meson_drv_bind_master(), the entire DRM bind aborts before HDMI,
MIPI-DSI, and drm_dev_register() run, rather than only disabling CVBS.

> diff --git a/drivers/gpu/drm/meson/meson_encoder_cvbs.c b/drivers/gpu/drm=
/meson/meson_encoder_cvbs.c
> index f5de3d5c2dfb0..cb71705a003b6 100644
> --- a/drivers/gpu/drm/meson/meson_encoder_cvbs.c
> +++ b/drivers/gpu/drm/meson/meson_encoder_cvbs.c

[ ... ]

> @@ -87,9 +84,40 @@ static int meson_encoder_cvbs_attach(struct drm_bridge=
 *bridge,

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
>  }

[Severity: High]
Can meson_encoder_cvbs_detach() run after meson_encoder_cvbs->phy and priv
have already been released?

The PHY is tied to priv->dev devres (via devm_phy_optional_get() or
meson_encoder_cvbs_phy_release()), and priv is allocated with
devm_kzalloc_obj().  If meson_drv_unbind() runs while userspace holds an
open DRM fd, drm_dev_put() defers drm_mode_config_cleanup() until the fd
closes, while take_down_aggregate_device() immediately tears down devres
and frees both phy (on the fallback path) and priv.

When the fd later closes, drm_encoder_cleanup() -> drm_bridge_detach() ->
meson_encoder_cvbs_detach() calls phy_exit() on the freed or already-put
PHY and can dereference freed priv->dev.  Tying the PHY cleanup to drmm
instead of devm would avoid this.

[ ... ]

> @@ -176,34 +205,22 @@ static void meson_encoder_cvbs_atomic_enable(struct=
 drm_bridge *bridge,

[ ... ]

>  static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
>  					      struct drm_atomic_commit *state)
>  {
> -	struct meson_encoder_cvbs *meson_encoder_cvbs =3D
> -					bridge_to_meson_encoder_cvbs(bridge);
> -	struct meson_drm *priv =3D meson_encoder_cvbs->priv;
> +	struct meson_encoder_cvbs *encoder_cvbs =3D bridge_to_meson_encoder_cvb=
s(bridge);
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
> =20
>  	writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
>  	priv->venc.current_mode =3D MESON_VENC_MODE_NONE;

[Severity: High]
Does this fail to compile because priv was removed while priv->io_base and
priv->venc.current_mode are still referenced below?

[ ... ]

> @@ -221,6 +239,104 @@ static const struct drm_bridge_funcs meson_encoder_=
cvbs_bridge_funcs =3D {
>  	.atomic_create_state =3D drm_atomic_helper_bridge_create_state,
>  };
> =20
> +struct meson_encoder_cvbs_pdev_ctx {
> +	struct platform_device *pdev;
> +	struct phy *phy;
> +};
> +
> +static void meson_encoder_cvbs_phy_release(void *data)
> +{
> +	struct meson_encoder_cvbs_pdev_ctx *ctx =3D data;
> +
> +	if (ctx->pdev)
> +		platform_device_unregister(ctx->pdev);
> +
> +	if (ctx->phy)
> +		module_put(ctx->phy->ops->owner);
> +
> +	kfree(ctx);
> +}

[Severity: High]
Does calling platform_device_unregister(ctx->pdev) before
module_put(ctx->phy->ops->owner) cause a deterministic use-after-free?

phy_meson_cvbs_dac_probe() allocates phy with devm_phy_create() and no
extra get_device(&phy->dev) reference is held, so
platform_device_unregister() synchronously runs devm_phy_consume() ->
phy_destroy() -> phy_release() -> kfree(phy).  Dereferencing
ctx->phy->ops->owner on the next line then reads freed memory during probe
unwind or driver unbind.

> +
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
Can registering the platform device here cause a deferred-probe livelock
and hang boot?

When phy_meson_cvbs_dac_driver is already registered,
platform_device_register_simple() synchronously binds it, which calls
driver_bound() and increments deferred_trigger_count.  If a later step in
meson_drv_bind_master() (such as meson_encoder_hdmi_probe() or
meson_encoder_dsi_probe()) returns -EPROBE_DEFER, devres unregisters the
temporary platform device, and driver_probe_device() sees the changed
deferred_trigger_count and immediately re-queues the probe.

deferred_probe_work_func() then loops endlessly creating and tearing down
the platform device, so flush_work(&deferred_probe_work) in
deferred_probe_initcall() blocks boot indefinitely.

> +
> +	phy =3D platform_get_drvdata(pdev);
> +	if (!phy)
> +		return ERR_PTR(-EPROBE_DEFER);
> +
> +	/*
> +	 * platform_get_drvdata() does not bump the module reference
> +	 * count like devm_phy_get() does, so do it manually here.
> +	 */
> +	if (!try_module_get(phy->ops->owner))
> +		return ERR_PTR(-ENODEV);

[Severity: Medium]
Is there a use-after-free race between reading platform_get_drvdata(pdev)
and calling try_module_get(phy->ops->owner)?

CPU0                             CPU1
meson_encoder_cvbs_get_pdev_phy()
  platform_device_register_simple()
  phy =3D platform_get_drvdata(pdev)
                                 sysfs unbind / rmmod phy-meson-cvbs-dac
                                   device_unbind_cleanup()
                                     devres_release_all()
                                       phy_destroy(phy) -> kfree(phy)
                                     dev_set_drvdata(dev, NULL)
  try_module_get(phy->ops->owner)  <-- use-after-free

device_unbind_cleanup() frees the devm-allocated phy before clearing
driver_data, and neither device_lock(&pdev->dev) nor phy_provider_mutex is
held here.  With asynchronous probing enabled, platform_get_drvdata() can
also race with phy_meson_cvbs_dac_probe() and spuriously observe NULL.

> +	ctx->phy =3D phy;
> +
> +	return phy;
> +}

[Severity: High]
What happens if the synthetic platform device is unbound via sysfs while
meson-drm is still active?

try_module_get() prevents module unload but does not block
/sys/bus/platform/drivers/phy-meson-cvbs-dac/unbind, and
phy_meson_cvbs_dac_driver does not set suppress_bind_attrs.  Because no
get_device(&phy->dev) reference or managed device link is taken, unbinding
the PHY platform device destroys phy->mutex and frees struct phy while
encoder_cvbs->phy remains live, causing a use-after-free on the next
modeset in phy_power_on() or phy_power_off().

[Severity: High]
Should the legacy DTB fallback register a PHY lookup via
phy_create_lookup() and consume it through devm_phy_optional_get() instead
of reading platform_get_drvdata()?

The commit message states that registering the platform device creates a
lookup entry to compensate for the missing DTB entry, but neither
meson_encoder_cvbs.c nor phy-meson-cvbs-dac.c calls phy_create_lookup().
Bypassing the PHY consumer API leaves struct phy without device reference
counting, a supplier-consumer device link, or lifetime synchronization,
which leads to the use-after-free in meson_encoder_cvbs_phy_release().

[ ... ]

> +static int meson_encoder_cvbs_get_phy(struct meson_encoder_cvbs *encoder=
_cvbs)
> +{
> +	const char *phy_name;
> +	struct meson_drm *priv =3D encoder_cvbs->priv;
> +
> +	encoder_cvbs->phy =3D devm_phy_optional_get(priv->dev, "cvbs-dac");
> +	if (IS_ERR(encoder_cvbs->phy))
> +		return PTR_ERR(encoder_cvbs->phy);
> +	if (encoder_cvbs->phy)
> +		return 0;
> +
> +	phy_name =3D meson_encoder_cvbs_get_pdev_phy_name(priv->compat);
> +	if (!phy_name) {
> +		dev_info(priv->dev, "CVBS DAC PHY not supported, CVBS disabled\n");
> +		return 0;
> +	}
> +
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
Does swallowing non--EPROBE_DEFER errors here leak the registered platform
device and ctx until meson-drm is unbound?

When meson_encoder_cvbs_get_pdev_phy() fails after registering the devm
action or pdev (for example, try_module_get() returning -ENODEV), it relies
on probe failure to unwind devres.  Returning 0 here lets probe succeed,
leaving the unused platform device and ctx allocated for the lifetime of
the DRM driver.

[Severity: Medium]
Does returning 0 with encoder_cvbs->phy =3D NULL still register a
non-functional CVBS connector?

Both the unsupported-SoC path and the non--EPROBE_DEFER error path log that
CVBS is disabled and return 0, but meson_encoder_cvbs_probe() only checks
if (ret) and proceeds to initialize the encoder, attach the bridge, and
create a Composite connector advertising PAL and NTSC modes whose
enable/disable callbacks never power on or off the VDAC.

[ ... ]

> @@ -263,6 +379,11 @@ int meson_encoder_cvbs_probe(struct meson_drm *priv)
> =20
>  	meson_encoder_cvbs->priv =3D priv;
> =20
> +	/* CVBS Connector DAC PHY */
> +	ret =3D meson_encoder_cvbs_get_phy(meson_encoder_cvbs);
> +	if (ret)
> +		return dev_err_probe(priv->dev, ret, "Failed to get CVBS DAC PHY\n");
> +
>  	/* Encoder */
>  	ret =3D drm_encoder_init(priv->drm, &meson_encoder_cvbs->encoder,
>  			       &meson_encoder_cvbs_funcs,

[Severity: Medium]
Does returning early on meson_encoder_cvbs_get_phy() failure leak the
bridge on bridge_list?

drm_bridge_add() has already been called above, raising bridge->refcount to
2, while priv->encoders[MESON_ENC_CVBS] is not set until the end of
meson_encoder_cvbs_probe().  On -EPROBE_DEFER, meson_drv_bind_master()
calls meson_encoder_cvbs_remove(), which sees NULL and skips
drm_bridge_remove(), leaking meson_encoder_cvbs and its next_bridge
reference on every deferred retry.  Moving meson_encoder_cvbs_get_phy()
before drm_bridge_add() (or using devm_drm_bridge_add()) would avoid this.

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
Does removing the VDAC disable writes from meson_venc_init() regress
suspend/resume and boards without a CVBS connector?

On boards without a CVBS output connector node, meson_encoder_cvbs_probe()
returns early without acquiring the PHY, so a bootloader-enabled VDAC is
never powered down.  Across system suspend/resume, meson_drv_pm_resume()
calls meson_venc_init() without re-running phy_init(), so an inactive VDAC
is not disabled on wakeup and an active CVBS output never re-clears
HHI_VDAC_CNTL0[31:24] (which phy_meson_cvbs_dac_power_on() does not write).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cvbs-commu=
nity-v1-0-d672929ce26f@amlogic.com?part=3D4
