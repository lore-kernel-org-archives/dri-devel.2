Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DB9606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUF7HPvN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4746810F459;
	Tue, 29 Dec 2026 09:05:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 100B810E96F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:04:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B3D9C4307B;
 Tue, 29 Dec 2026 09:04:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1A341F000DB;
 Tue, 29 Dec 2026 09:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798535078;
 bh=snMCaZcntU1xNumzOWnQSHfxCOIBeQM3O7uYOZirSko=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BUF7HPvNt0NNZ9RwqpU8gTaMFmTKle3YhLbo13ShKjRXX0Kzi2Fb1biLl01G4A16H
 Dl6U35AmC5+F6PMDGVWw/zpVUddDxy0LoLjgfZgA9mLrwE+UP6axciKt4L2yECaFRI
 mmhaqtVHrzdZ/dtEy5eifOrpPe5NpiZ8MtlWPgYlTd3SliGPhTgs/4Vv/np6hidxkE
 TiJG/7qy1KtdxOfeK0ZV94BbX9JHtxfwnmQJmUc21uj19KTU5sTZd2hkuM1X2CIAi6
 CYwiKS9yo4qcQdriZemwQjG8/vxehV0cYtwxw0OPu+eWpoYKVG0g5Nj2M9YxPiUEsC
 2Po2LxtF6pcNA==
Message-ID: <sashiko-outbox-291309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/6] drm/meson: cvbs: switch to PHY consumer API
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261229-cvbs-community-v3-4-04e920cf14ea@amlogic.com>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
 <20261229-cvbs-community-v3-4-04e920cf14ea@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 09:04:36 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/meson: UAF of devm-managed CVBS PHY in
  meson_encoder_cvbs_detach()
- [High] drm/meson: missing managed device link for fallback CVBS PHY
  causes unbind UAF
- [High] drm/meson: deferred-probe livelock in
  meson_encoder_cvbs_get_pdev_phy()
- [Medium] drm/meson: non-DT CVBS PHY fallback fails on async or
  deferred probe
- [Medium] drm/meson: removing VDAC disable in meson_venc_init() breaks
  resume/non-CVBS
--

commit 449b4557e987e8765fd1e08e913577fd6fdcfd5a
Author: Cheng Li <cheng.li@amlogic.com>

drm/meson: cvbs: switch to PHY consumer API

This commit switches the Meson CVBS encoder from direct HHI_VDAC_CNTL
register writes to the generic PHY consumer API, adding a dynamic
platform-device fallback for older DTBs and removing the VDAC disable
writes from meson_venc_init().

> diff --git a/drivers/gpu/drm/meson/meson_encoder_cvbs.c b/drivers/gpu/drm=
/meson/meson_encoder_cvbs.c
> index f5de3d5c2dfb0..02f5300fe3de3 100644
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
Can meson_encoder_cvbs_detach() use-after-free meson_encoder_cvbs->phy and
priv when the driver is unbound while a DRM fd is still open?

Both the PHY reference and priv are tied to priv->dev devres, whereas
meson_encoder_cvbs_detach() runs from drmm-managed
drm_mode_config_cleanup() -> drm_encoder_cleanup() -> drm_bridge_detach()
on the final drm_dev_put().

If userspace holds /dev/dri/cardX open during meson_drv_unbind(),
devres_release_group() puts the PHY, unregisters phy_pdev (destroying
phy->mutex and freeing struct phy in phy_release()), and frees priv.  When
the fd is later closed, phy_exit() locks the freed phy->mutex.

The error path also dereferences freed priv->dev, and modeset ioctls before
close can call phy_power_on() or phy_power_off() on the freed PHY.  Tying
the PHY lifetime to drmm would keep it alive until detach completes.

[ ... ]

> +static struct phy *meson_encoder_cvbs_get_pdev_phy(struct device *dev,
> +						   const char *phy_name)
> +{
> +	struct phy *phy;
> +	struct meson_encoder_cvbs_pdev_ctx *ctx;
> +	int ret;
> +
> +	ctx =3D devm_kzalloc(dev, sizeof(*ctx), GFP_KERNEL);
> +	if (!ctx)
> +		return ERR_PTR(-ENOMEM);
> +
> +	ctx->phy_pdev =3D platform_device_register_data(dev, phy_name,
> +						      PLATFORM_DEVID_NONE,
> +						      NULL, 0);
> +	if (IS_ERR(ctx->phy_pdev))
> +		return ERR_CAST(ctx->phy_pdev);
> +
> +	ret =3D devm_add_action_or_reset(dev, meson_encoder_cvbs_pdev_release,
> +				       ctx);
> +	if (ret)
> +		return ERR_PTR(ret);

[Severity: High]
Does registering ctx->phy_pdev here cause an infinite deferred-probe
livelock when a later step in meson_drv_bind_master() defers?

meson_drv_bind_master() calls meson_encoder_cvbs_probe() before
meson_encoder_hdmi_probe() and meson_encoder_dsi_probe().  Registering
ctx->phy_pdev synchronously binds phy-meson-cvbs-dac, incrementing
deferred_trigger_count in driver_bound().

If a later probe step returns -EPROBE_DEFER, devres teardown runs
meson_encoder_cvbs_pdev_release() to unregister ctx->phy_pdev, while
driver_probe_device() sees the changed deferred_trigger_count and
immediately re-queues the device onto deferred_probe_active_list.

This loops indefinitely re-creating and unregistering ctx->phy_pdev and
hangs boot in deferred_probe_initcall()'s flush_work().

> +	ctx->consumer_pdev =3D platform_device_register_data(dev, "cvbs-dac",
> +							   PLATFORM_DEVID_NONE,
> +							   NULL, 0);
> +	if (IS_ERR(ctx->consumer_pdev)) {
> +		devm_release_action(dev, meson_encoder_cvbs_pdev_release, ctx);
> +		return ERR_CAST(ctx->consumer_pdev);
> +	}
> +
> +	phy =3D phy_get(&ctx->consumer_pdev->dev, "cvbs-dac");

[Severity: High]
What prevents a use-after-free in phy-meson-cvbs-dac if ctx->phy_pdev is
unbound via sysfs while meson-drm remains bound?

phy_get() only adds a DL_FLAG_STATELESS link from the driverless
consumer_pdev to phy->dev, and ctx->phy_pdev has no of_node for
fw_devlink.  Because phy_meson_cvbs_dac_driver leaves sysfs unbind
enabled, unbinding ctx->phy_pdev frees priv and priv->regs[] via devres.

meson-drm stays bound with a dangling phy_get_drvdata(phy), so any later
modeset calling phy_power_on() or phy_power_off() dereferences freed
memory.  Setting suppress_bind_attrs on phy_meson_cvbs_dac_driver or
adding a managed device link would prevent this.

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

[Severity: Medium]
Can this fallback permanently disable CVBS output when phy-meson-cvbs-dac
probes asynchronously or defers?

If asynchronous probing is enabled (e.g. driver_async_probe=3D*),
platform_device_register_data() returns before phy_meson_cvbs_dac_probe()
runs phy_create_lookup().  Because consumer_pdev has no of_node, phy_get()
calls phy_find(), which returns -ENODEV rather than -EPROBE_DEFER.

meson_encoder_cvbs_get_pdev_phy() then immediately unregisters
ctx->phy_pdev (potentially while the async probe is running) and returns
-ENODEV, which meson_encoder_cvbs_get_phy() turns into a permanent CVBS
disablement instead of deferring.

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
non-CVBS boards and system PM resume?

On boards without a CVBS connector node in DT, meson_encoder_cvbs_probe()
returns early without acquiring the PHY, and phy_meson_cvbs_dac_probe()
does not disable the VDAC.  Any VDAC left enabled by the bootloader is
therefore never powered down.

On system resume, meson_drv_pm_resume() calls meson_venc_init() and
drm_mode_config_helper_resume() without re-running phy_init() or powering
off an inactive VDAC, and phy_meson_cvbs_dac_driver has no dev_pm_ops.

Because phy_meson_cvbs_dac_power_on() only updates HHI_VDAC_CNTL0 bits
0..23, bits 24..31 (which are only cleared once in
phy_meson_cvbs_dac_init()) are not re-cleared if HHI state is lost across
suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-cvbs-commu=
nity-v3-0-04e920cf14ea@amlogic.com?part=3D4
