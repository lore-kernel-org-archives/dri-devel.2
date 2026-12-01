Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDE6606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+uHv5/E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0457910FD02;
	Tue,  1 Dec 2026 20:30:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEF6710FCFD
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 20:30:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9A5B140ABE;
 Tue,  1 Dec 2026 20:30:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673771F00899;
 Tue,  1 Dec 2026 20:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796157043;
 bh=IGt6eHwjfgrSaxHYxA5cGlHEf4NEuHE1WAqkeOqXt38=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=i+uHv5/EHKhk2baQ8cqLsTnoWts+KekzprmWNiA/bbqGHSR+fnaNDJ/uopiSDLACa
 WQupo8auki9NdzA0ZdB6FBeByFvlh7j84Az3JJtN+hTmld5qhtUuhJj2puHbuVCwEe
 xESVdIFAcxml6Nf8JrtgHTydzWSmEs7KAd3wWqQHPzCoU75Z/xzFNHff0NqA2Jh74a
 u4A3n2pcLM7iuKTopUPQ+9GepafJbOX+m2u6GNxYnBBoFIvFn7ySTWs6tJthE/Ggwb
 dX8b5NYk4wpyouIyXE706uNfVVv7gN8jQnTvfC5J8rfHha31DAdMpsHE+EBEmTt56t
 f+o0LzIg4ovog==
Message-ID: <sashiko-outbox-244204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 09/13] drm/meson: dw-hdmi: Use the generic PHY
 framework for the HDMI TX PHY
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-9-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-9-5ccdf57a6cf5@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:30:42 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/meson: dw-hdmi: devm_phy_optional_get() masks unbound aux
  PHY as legacy
- [Low] drm/meson: dw-hdmi: unmet COMMON_CLK dependency for
  PHY_MESON_HDMI_TX
--

commit 4a5d79bfd8030c336301e39697e95c82dc0bc195
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: dw-hdmi: Use the generic PHY framework for the HDMI TX PHY

This commit converts the Meson DW-HDMI driver to manage the HDMI TX PHY
through the generic PHY framework, with a legacy fallback for device
trees without a phys property, and adjusts suspend/resume ordering.

> diff --git a/drivers/gpu/drm/meson/Kconfig b/drivers/gpu/drm/meson/Kconfig
> index 6645665f60380..a91cf851314a6 100644
> --- a/drivers/gpu/drm/meson/Kconfig
> +++ b/drivers/gpu/drm/meson/Kconfig
> @@ -20,6 +20,7 @@ config DRM_MESON_DW_HDMI
>  	depends on PM
>  	default y if DRM_MESON
>  	select DRM_DW_HDMI
> +	select PHY_MESON_HDMI_TX
>  	imply DRM_DW_HDMI_I2S_AUDIO

[Severity: Low]
Can selecting PHY_MESON_HDMI_TX here cause an unmet direct dependency
warning on COMMON_CLK?

drivers/phy/amlogic/Kconfig:
    config PHY_MESON_HDMI_TX
    	tristate "Meson HDMI TX PHY driver"
    	depends on ARCH_MESON || COMPILE_TEST
    	depends on OF && COMMON_CLK

Neither DRM_MESON nor DRM_MESON_DW_HDMI depends on COMMON_CLK, so a
COMPILE_TEST=3Dy build with COMMON_CLK=3Dn and DRM_MESON_DW_HDMI enabled
selects PHY_MESON_HDMI_TX without its COMMON_CLK dependency satisfied.

> diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meso=
n/meson_dw_hdmi.c
> index 20a821936b3af..ec21d13775b70 100644
> --- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
> +++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
[ ... ]
> @@ -746,7 +663,26 @@ static int meson_dw_hdmi_bind(struct device *dev, st=
ruct device *master,
>  		return ret;
>  	}
> =20
> -	meson_dw_hdmi_init(meson_dw_hdmi);
> +	meson_dw_hdmi->phy =3D devm_phy_optional_get(dev, NULL);
> +	if (IS_ERR(meson_dw_hdmi->phy))
> +		return dev_err_probe(dev, PTR_ERR(meson_dw_hdmi->phy),
> +				     "failed to get HDMI PHY\n");
> +
> +	if (!meson_dw_hdmi->phy) {
> +		/* DEPRECATED: DT without "phys" */
> +		dev_warn(dev, "missing \"phys\", using legacy HDMI PHY\n");
> +		meson_dw_hdmi->phy =3D meson_hdmi_phy_create_legacy(dev, priv->hhi,
> +						meson_dw_hdmi->data->phy_soc);
> +		if (IS_ERR(meson_dw_hdmi->phy))
> +			return dev_err_probe(dev, PTR_ERR(meson_dw_hdmi->phy),
> +					     "failed to create legacy HDMI PHY\n");
> +
> +		meson_dw_hdmi->legacy_phy =3D true;
> +	}

[Severity: Medium]
Can devm_phy_optional_get() return NULL even when the DT has a "phys"
property, causing meson_dw_hdmi_bind() to fall back to
meson_hdmi_phy_create_legacy() instead of deferring probe?

meson_gx_hhi_sysctrl_probe() registers the OF PHY provider with
of_phy_simple_xlate before creating the auxiliary device:

drivers/soc/amlogic/meson-gx-hhi-sysctrl.c:meson_gx_hhi_sysctrl_probe() {
    ...
	phy_provider =3D devm_of_phy_provider_register(dev, of_phy_simple_xlate);
	if (IS_ERR(phy_provider))
		return dev_err_probe(dev, PTR_ERR(phy_provider),
				     "failed to register PHY provider\n");

	auxdev =3D devm_auxiliary_device_create(dev, phy_aux_name, NULL);
    ...
}

If meson_dw_hdmi_bind() runs after the provider is registered on the HHI
node but before meson_hdmi_phy_aux_driver binds to the auxiliary device
and creates the struct phy (for example when phy-meson-hdmi-tx is a
module or with asynchronous probing), of_phy_provider_lookup() succeeds
and calls of_phy_simple_xlate(), which returns -ENODEV because no device
in phy_class matches args->np yet.  devm_phy_optional_get() turns that
-ENODEV into NULL, so meson_dw_hdmi_bind() logs a false missing "phys"
warning and creates a duplicate legacy PHY on the same HHI registers
without a device link to the auxiliary PHY device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson-drm-=
create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr?part=3D9
