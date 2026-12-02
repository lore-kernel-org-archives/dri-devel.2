Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448B5606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5Jxo31R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A12EF10E2E0;
	Wed,  2 Dec 2026 16:39:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BADD711234D
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 16:39:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7090140759;
 Wed,  2 Dec 2026 16:39:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 105831F00919;
 Wed,  2 Dec 2026 16:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796229541;
 bh=W6YCuoJAtSW9G4lVNxJ5Q+YFM+HLYxgiGZZWm2s6BKM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=I5Jxo31RSgooaMWgeKLMl966zYjAdNhqECcpS03Dp/XEClPZielf5OvHuqrj2HyzH
 sQo5xD9qlPdcsIv/2GBinfvgp+3bBiAMKpFMe/a0GNTtYJpPMHHKAoorSOO3lXkBD7
 L5/6FYFiB7MOWnXGp0w2b8BLCHbRAdBZ0i/lsOGBxq4tMnjymH3TapUq7McezWfxdr
 NoXqKV2CkC0e+AXCphTVZDpueQLC6i+HBI+16F+ZjBe3N8KhMX45yMTHJgBYzzPwxm
 IEIscGjzJw+trd6085kFMyqGGM/OKdDHrrcKs/9jDEadfjPwt6QJ4xBBIBLsTSqOzV
 kreRu2yQy20pQ==
Message-ID: <sashiko-outbox-246236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/16] drm/bridge: inno-hdmi: Make the PHY
 configuration table optional
To: "Michal Wilczynski" <m.wilczynski@samsung.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202-jh7110-clean-send-v9-9-6e546abf0ee8@samsung.com>
References: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
 <CGME20261202162827eucas1p21db7ed0b30a922f56a02db5876cabc5f@eucas1p2.samsung.com>
 <20261202-jh7110-clean-send-v9-9-6e546abf0ee8@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:39:00 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: inno-hdmi: asymmetric integrated PHY register
  accesses when phy_configs is NULL
--

commit b5c37672b7fcadb9307812a7844f27f900f814d0
Author: Michal Wilczynski <m.wilczynski@samsung.com>

drm/bridge: inno-hdmi: Make the PHY configuration table optional

This commit makes plat_data->phy_configs optional so platforms with a
separate PHY device can skip the table lookup in .mode_valid and the
PHY register writes in inno_hdmi_power_up().

> diff --git a/drivers/gpu/drm/bridge/inno-hdmi.c b/drivers/gpu/drm/bridge/=
inno-hdmi.c
> index da6f8f693c58b..70766dff23b5e 100644
> --- a/drivers/gpu/drm/bridge/inno-hdmi.c
> +++ b/drivers/gpu/drm/bridge/inno-hdmi.c
> @@ -533,8 +533,14 @@ static void inno_hdmi_power_up(struct inno_hdmi *hdm=
i,
>  			       unsigned long mpixelclock)
>  {
>  	struct inno_hdmi_phy_config *phy_config;
> -	int ret =3D inno_hdmi_find_phy_config(hdmi, mpixelclock);
> +	int ret;
> +
> +	inno_hdmi_sys_power(hdmi, false);
> +
> +	if (!hdmi->plat_data->phy_configs)
> +		goto out;
> =20
> +	ret =3D inno_hdmi_find_phy_config(hdmi, mpixelclock);
>  	if (ret < 0) {
>  		phy_config =3D hdmi->plat_data->default_phy_config;
>  		DRM_DEV_ERROR(hdmi->dev,
> @@ -544,8 +550,6 @@ static void inno_hdmi_power_up(struct inno_hdmi *hdmi,
>  		phy_config =3D &hdmi->plat_data->phy_configs[ret];
>  	}
> =20
> -	inno_hdmi_sys_power(hdmi, false);
> -
>  	hdmi_writeb(hdmi, HDMI_PHY_PRE_EMPHASIS, phy_config->pre_emphasis);
>  	hdmi_writeb(hdmi, HDMI_PHY_DRIVER, phy_config->voltage_level_control);
>  	hdmi_writeb(hdmi, HDMI_PHY_SYS_CTL, 0x15);
> @@ -555,6 +559,7 @@ static void inno_hdmi_power_up(struct inno_hdmi *hdmi,
>  	hdmi_writeb(hdmi, HDMI_PHY_SYNC, 0x00);
>  	hdmi_writeb(hdmi, HDMI_PHY_SYNC, 0x01);
> =20
> +out:
>  	inno_hdmi_sys_power(hdmi, true);
>  };

[Severity: Medium]
Should inno_hdmi_standby() and inno_hdmi_config_video_timing() also skip
integrated PHY register writes when hdmi->plat_data->phy_configs is NULL?

inno_hdmi_power_up() skips HDMI_PHY_PRE_EMPHASIS, HDMI_PHY_DRIVER,
HDMI_PHY_SYS_CTL, HDMI_PHY_CHG_PWR, and HDMI_PHY_SYNC, but the companion
power-down path in inno_hdmi_standby() (called from inno_hdmi_init_hw()
and inno_hdmi_bridge_atomic_disable()) still writes to those registers:

drivers/gpu/drm/bridge/inno-hdmi.c:inno_hdmi_standby() {
	inno_hdmi_sys_power(hdmi, false);

	hdmi_writeb(hdmi, HDMI_PHY_DRIVER, 0x00);
	hdmi_writeb(hdmi, HDMI_PHY_PRE_EMPHASIS, 0x00);
	hdmi_writeb(hdmi, HDMI_PHY_CHG_PWR, 0x00);
	hdmi_writeb(hdmi, HDMI_PHY_SYS_CTL, 0x15);
};

Likewise, inno_hdmi_config_video_timing() still writes
HDMI_PHY_PRE_DIV_RATIO, HDMI_PHY_FEEDBACK_DIV_RATIO_LOW, and
HDMI_PHY_FEEDBACK_DIV_RATIO_HIGH unconditionally.  If the controller on
platforms with a separate PHY does not implement these registers, probe
and modeset still write to unowned offsets; if HDMI_PHY_CHG_PWR or
HDMI_PHY_SYS_CTL do affect the hardware, inno_hdmi_standby() powers them
down and inno_hdmi_power_up() never re-enables them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-jh7110-cle=
an-send-v9-0-6e546abf0ee8@samsung.com?part=3D9
