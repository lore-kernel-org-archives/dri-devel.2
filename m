Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F9E606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSa2B2kV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6AE710E5BC;
	Sat, 12 Dec 2026 18:43:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A0BA10E5FE
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:42:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0EAC660F40;
 Sat, 12 Dec 2026 18:42:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7771F00936;
 Sat, 12 Dec 2026 18:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797100975;
 bh=ThoAtpkPADGFf0zp2VjZ807nEz2ZEYqdmE15TWTrpf0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RSa2B2kVRODz0PeUQWYbcj1a289nT/eP5Dxb+0Gviboy2Iizf6VmokF5W6roNiSTf
 3P6O50di3QGNJEshlSNYOI3ZiBudbC4VxoVB69x1Pixar/asNhjoyoUoIe04ykL/ec
 vHGnfTizH4y2Q4zTexiUNPBRmneFheW7IQSIdbF6RuNQBsfvyVvtHC8/v0LmZt+jKh
 v6kg+ZBUROgduuhe0O8eHHJoRhgb678NSP8vunBX2OnbhM986BGkRqe7LoUzH7Sgr1
 FjBG/34SkBIINent+QSouPUAf+1tuxt6EF98UIU2Or6jRG4yg1ZEZIwDpjTIhZfSVw
 oVcqJ3KgOTF0Q==
Message-ID: <sashiko-outbox-265908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 10/23] drm/bridge: synopsys: dw-dp: Add follow-up
 bridge support
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-10-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-10-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:42:55 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/bridge: dw-dp: permanent probe defer in dw_dp_probe() on
  RK3588 boards
- [Medium] drm/rockchip: missing Kconfig dependency for mandatory
  dw_dp_probe() bridge
- [Low] drm/bridge: dw-dp: devm put of dp->next_bridge violates bridge
  lifetime
--

commit c817d26bf642f27e30b85fc30c91201edbd81216
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: synopsys: dw-dp: Add follow-up bridge support

This commit looks up a required downstream DRM bridge on port 1 endpoint 0
in dw_dp_probe() and attaches it to the encoder in dw_dp_bridge_attach()
to support USB-C DP altmode bridge chains.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/br=
idge/synopsys/dw-dp.c
> index 136032d441003..7d4bd9ef5d099 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c

[ ... ]

> @@ -2150,6 +2172,16 @@ struct dw_dp *dw_dp_probe(struct platform_device *=
pdev, const struct dw_dp_plat_
>  	if (ret)
>  		return ERR_PTR(ret);
> =20
> +	dp->next_bridge =3D of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
> +	if (IS_ERR(dp->next_bridge)) {
> +		dev_err_probe(dev, PTR_ERR(dp->next_bridge), "failed to get follow-up =
bridge\n");
> +		return ERR_CAST(dp->next_bridge);
> +	}

[Severity: High]
Can this permanently defer probing on RK3588 boards using the legacy
single-port usbdp_phy layout?

In-tree boards such as rk3588-lubancat-5io.dts connect dp0_out to
usbdp_phy0 using a single port node (endpoints 0..3).  Because
rk_udphy_probe() only calls drm_aux_bridge_register() when port 3
endpoint 0 exists, of_drm_get_bridge_by_endpoint() defers forever.

Because rockchip_drm_match_add() adds every enabled dw-dp device as a
required component, dw_dp_rockchip_probe() never reaches component_add()
and the entire rockchip-drm display subsystem fails to bind.

[Severity: Medium]
Should ROCKCHIP_DW_DP (or DRM_DW_DP) select or imply
DRM_DISPLAY_CONNECTOR now that a downstream bridge is required?

On boards wiring dw-dp port 1 to a dp-connector node such as
rk3576-evb2-v10.dts, previously working configurations with
CONFIG_ROCKCHIP_DW_DP=3Dy and CONFIG_DRM_DISPLAY_CONNECTOR=3Dn now defer
indefinitely in dw_dp_probe(), blocking rockchip-drm from binding.

> +
> +	ret =3D devm_add_action_or_reset(dev, dw_dp_put_next_bridge, dp);
> +	if (ret)
> +		return ERR_PTR(ret);

[Severity: Low]
Can this use dp->bridge.next_bridge instead of a separate dp->next_bridge
field and devm cleanup action?

Because dp is allocated with devm_drm_bridge_alloc(), dp->bridge can
outlive platform device unbind while DRM still holds a reference.
Releasing dp->next_bridge via devm_add_action_or_reset() drops the
reference at unbind time, leaving a dangling pointer in dp->next_bridge.

Storing it in dp->bridge.next_bridge lets __drm_bridge_free() put the
reference at bridge destroy time and removes the extra field and helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D10
