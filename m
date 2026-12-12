Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD12606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpKLgye4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 838AE10E5FE;
	Sat, 12 Dec 2026 18:45:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0861710E5FE
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:45:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C6A3E409D5;
 Sat, 12 Dec 2026 18:45:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4871F00936;
 Sat, 12 Dec 2026 18:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797101143;
 bh=lRpRlBnJNuur01YiIUQ+oVj24FHhsnP52NKPOitRckM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IpKLgye4J+5D4Ce4AiGcr6S8qqD90pjORIE1gyCCm33K9e1q8wXi5ofjD/SY2A5Rh
 RZhd8YOJumzn4LzrcXvx0JsIypExzpYJ8+DVSuonezBaM7LkIXNwM0WUTA1+WkodMN
 jvrcTvhzKcOyJ4qQeYFPVKnCsbeAfQm2kmQLdUWARAosQhxM6XvUFVQTO0VFOjusy8
 9pDJm61A/jDF/sWLgeZuwdrT64WVseEPrc2If9/JKaqsWB79xMjBMxGLGWh/Uazsa4
 n6ka0Iea2sRJTHQMSOy8cggjcSEFf4OQ2FBssuWAeF3vlDMx8YI1DhaPrtUiFl9LL1
 4Mfqtgx0mnX5g==
Message-ID: <sashiko-outbox-265913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 13/23] drm/rockchip: dw_dp: Implement out-of-band
 HPD handling
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-13-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-13-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:45:43 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/rockchip: race between OOB hotplug event and
  dw_dp_rockchip_unbind()
- [Low] drm/rockchip: unnecessary devm_kzalloc() for temporary
  dw_dp_plat_data
--

commit 9ad99b10051bd5b0c61dc246c1ada64458932c8e
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/rockchip: dw_dp: Implement out-of-band HPD handling

This commit wires up Rockchip VO GRF software HPD selection and
configuration callbacks in the dw_dp glue driver so the Synopsys DP bridge
can handle out-of-band USB-C hotplug events.

> diff --git a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c b/drivers/gpu/drm/=
rockchip/dw_dp-rockchip.c
> index f31c36640d91b..ee63674089f9d 100644
> --- a/drivers/gpu/drm/rockchip/dw_dp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/dw_dp-rockchip.c

[ ... ]

> @@ -132,19 +198,53 @@ static const struct component_ops dw_dp_rockchip_co=
mponent_ops =3D {
> =20
>  static int dw_dp_rockchip_probe(struct platform_device *pdev)
>  {
> -	const struct dw_dp_plat_data *plat_data;
> +	const struct rockchip_dw_dp_plat_data *plat_data_const;
> +	struct dw_dp_plat_data *plat_data;
>  	struct device *dev =3D &pdev->dev;
>  	struct rockchip_dw_dp *dp;
> +	struct resource *res;
> +	int id;
> =20
> -	plat_data =3D of_device_get_match_data(dev);
> -	if (!plat_data)
> +	plat_data_const =3D device_get_match_data(dev);
> +	if (!plat_data_const)
>  		return -ENODEV;
> =20
> +	plat_data =3D devm_kzalloc(dev, sizeof(*plat_data), GFP_KERNEL);
> +	if (!plat_data)
> +		return -ENOMEM;

[Severity: Low]
Does plat_data need to be allocated with devm_kzalloc()?

dw_dp_probe() copies every field of plat_data by value into struct dw_dp
without retaining the pointer, so the devm allocation stays pinned for
the device lifetime unused.  Using a stack-allocated struct dw_dp_plat_data
avoids the unused allocation and the extra -ENOMEM path.

[ ... ]

> +	plat_data->max_link_rate =3D plat_data_const->max_link_rate;
> +	plat_data->pixel_mode =3D plat_data_const->pixel_mode;
> +	plat_data->hpd_sw_sel =3D dw_dp_rockchip_hpd_sw_sel;
> +	plat_data->hpd_sw_cfg =3D dw_dp_rockchip_hpd_sw_cfg;
> +	plat_data->data =3D dp;
> =20
>  	dp->base =3D dw_dp_probe(pdev, plat_data);

[Severity: Medium]
Can an out-of-band USB-C hotplug event race with dw_dp_rockchip_unbind()
and use a destroyed or freed drm_encoder?

drm_connector_find_by_fwnode() only takes a connector reference and drops
connector_list_lock without synchronizing against drm_dev_unregister() or
component unbind.  If the device is unbound while an OOB hotplug event is
in flight:

CPU0                             CPU1
                                 drm_connector_oob_hotplug_event()
                                   drm_connector_find_by_fwnode()
dw_dp_rockchip_remove()
  ...
  dw_dp_rockchip_unbind()
    drm_encoder_cleanup()
      mutex_destroy(...)
      memset(encoder, 0, ...)
                                   drm_bridge_connector_oob_hotplug_event()
                                     drm_for_each_bridge_in_chain(...)
                                       <-- destroyed mutex / NULL bridge

drm_for_each_bridge_in_chain() then locks the destroyed
encoder->bridge_chain_mutex and sees a NULL bridge_chain.next, crashing in
drm_bridge_get().  If no DRM fd is open, rockchip_drm_unbind() also drops
the last drm_device reference and frees dp->encoder (use-after-free).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D13
