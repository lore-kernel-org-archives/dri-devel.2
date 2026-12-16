Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A300C606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iHLYoRR+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C30D71129E0;
	Wed, 16 Dec 2026 15:01:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A1FB1129E1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:01:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 02B7443B51;
 Wed, 16 Dec 2026 15:01:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE7C21F00936;
 Wed, 16 Dec 2026 15:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797433302;
 bh=9jHju01z7vFdS8N95NcUGLxDoU/J2wp+xmdAwHKd+bA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iHLYoRR+YDbRp1XasP7IGaeq0wlsMXo6+OnK2GrHjWVJ99IbUgIn4NbVNjN/SYYCl
 I5w6sdnGBOntEv73WLAbAT0V6yiirmsR8MdKSbYB+qVrKaw6fFb/oTZrSQUFPfDPjY
 sL3F7T8CMInnZQQWmHlPcvce1vdpNiAQjpm5E85KqchpuE/JAcM6gP2CciJ0V1rcgo
 4HyOiMt7/Pxm7B/IvTko3XfR3bfbdLwakCz/kTSR18Vhfk6UmI+nEuu+GubPLBX5BY
 oMy46pk2szak65TYTNVB1IM/HDQppknBj+kQQbV0tBBg9DZpnouuq1pZrLve8uysfy
 kS2KeG4JbEMOg==
Message-ID: <sashiko-outbox-273261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/11] drm/stm: lvds: set the panel orientation on
 the connector
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-drm-panel-orientation-v2-5-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-5-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:01:40 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/stm: lvds: missing drm_connector_cleanup() on error in
  lvds_attach()
- [Low] drm/stm: missing Fixes trailer for lvds_attach() orientation fix
--

commit 4fe4280450df1e2b21935063134b5706ecad06de
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> drm/stm: lvds: set the panel orientation on the connector
>
> The panel is used directly, without the panel bridge, so nothing sets
> its orientation on the connector apart from the workaround in the
> get_modes() of some panel drivers, which runs too late.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This looks like a bug fix for missing panel orientation initialization
when binding directly to a panel.  Should this include:

  Fixes: aca1cbc1c986 ("drm/stm: lvds: add new STM32 LVDS Display Interface=
 Transmitter driver")

> diff --git a/drivers/gpu/drm/stm/lvds.c b/drivers/gpu/drm/stm/lvds.c
> index e72a64f14f47e..39359910dbad8 100644
> --- a/drivers/gpu/drm/stm/lvds.c
> +++ b/drivers/gpu/drm/stm/lvds.c
> @@ -975,6 +975,12 @@ static int lvds_attach(struct drm_bridge *bridge, st=
ruct drm_encoder *encoder,
> =20
>  	drm_connector_helper_add(connector, &lvds_conn_helper_funcs);
> =20
> +	ret =3D drm_connector_set_orientation_from_panel(connector, lvds->panel=
);
> +	if (ret < 0) {
> +		drm_err(bridge->dev, "Failed to set panel orientation: %d\n", ret);
> +		return ret;
> +	}

[Severity: Medium]
Does this error path leave lvds->connector registered without calling
drm_connector_cleanup()?

drm_connector_init() has already added lvds->connector (embedded in
struct stm_lvds) to bridge->dev->mode_config.connector_list.  If
drm_connector_set_orientation_from_panel() fails with -ENOMEM in
drm_property_create_enum(), returning early leaves it on that list.

drm_bridge_attach() then drops its bridge reference while ltdc_load()
holds none (of_drm_find_bridge() drops its reference before returning),
leaving struct stm_lvds unpinned until drm_mode_config_cleanup() runs:

CPU0                                CPU1
stm_drm_platform_probe()
  ... -> drm_bridge_attach()
    lvds_attach()
      drm_connector_init()
      drm_connector_set_orientation_from_panel() -> -ENOMEM
    drm_bridge_put(bridge)
                                    lvds_remove() / devres_release_all()
                                      __drm_bridge_free(lvds)
  drm_dev_put()
    drm_mode_config_cleanup()
      drm_connector_cleanup(&lvds->connector)  <-- use-after-free

Unbinding stm32-display-lvds in that window frees struct stm_lvds while
connector_list still points to lvds->connector, causing a use-after-free.
Calling drm_connector_cleanup(connector) before returning removes it
while drm_bridge_attach() still holds its bridge reference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-panel-=
orientation-v2-0-10f900a0d5c8@oss.qualcomm.com?part=3D5
