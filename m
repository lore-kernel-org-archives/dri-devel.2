Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B000C606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN2OY+DA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 236B510E484;
	Sat, 12 Dec 2026 18:41:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B401D10E484
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:41:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 48EB8406E8;
 Sat, 12 Dec 2026 18:41:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F183F1F00936;
 Sat, 12 Dec 2026 18:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797100893;
 bh=Y3VRJ9r5zszLiQ/dFgFaYHHTgN5GhSQzDUOMC4L557M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BN2OY+DASkklHyi4zCiGbHuNOwHOiwQWJrNSisZT9+xrEad/TEgnH3AuF9O0Aslob
 sf6Ca2cBQG5FEP6EA2lY5h65fWyOCgxftIP6aoeBynlZwI/B8MswWyDgOGIdlCZL80
 w6iPkCJtRepOF8L5mBIHdNpMqCpgsoMF+NkoDy6bS8MK1cTuGX9ehMczuP6LAJSrL+
 klTptM1xfmLJ4/ZcDULXpsw7eCs25nfqg9RV875ZL5W+3Ggtv7IRiGl4yS7PsEsB+X
 8jE8DXaMs+57chVll5wJJ3A6HOjleSXWoGh8afiR8FHZW84uxzhuCJeshpOLqDNxhD
 5fEpuldqrI+bA==
Message-ID: <sashiko-outbox-265904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 01/23] drm/bridge: synopsys: dw-dp: Register DP AUX
 on bridge attach
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-synopsys-dw-dp-improvements-v13-1-0570a9844237@collabora.com>
References: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
 <20261212-synopsys-dw-dp-improvements-v13-1-0570a9844237@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:41:32 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: dw-dp: UAF on DP AUX access after component
  devres teardown
--

commit 7fa097384b02dddfeaf4910d7c02922a4cc9c7cb
Author: Sebastian Reichel <sebastian.reichel@collabora.com>

drm/bridge: synopsys: dw-dp: Register DP AUX on bridge attach

This commit moves DP AUX registration and unregistration into the dw_dp
bridge attach and detach callbacks, and drops dw_dp_unbind() along with
the Rockchip glue unbind callback.

> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-dp.c b/drivers/gpu/drm/br=
idge/synopsys/dw-dp.c
> index cc613c7ee28d0..b31131c86900e 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-dp.c
> @@ -1813,7 +1813,36 @@ static struct drm_bridge_state *dw_dp_bridge_atomi=
c_duplicate_state(struct drm_b
>  	return &state->base;
>  }
> =20
> +static int dw_dp_bridge_attach(struct drm_bridge *bridge,
> +			       struct drm_encoder *encoder,
> +			       enum drm_bridge_attach_flags flags)
> +{
> +	struct dw_dp *dp =3D bridge_to_dp(bridge);
> +	struct device *dev =3D dp->dev;
> +	int ret;
> +
> +	dp->aux.dev =3D dev;
> +	dp->aux.drm_dev =3D encoder->dev;
> +	dp->aux.name =3D dev_name(dev);
> +	dp->aux.transfer =3D dw_dp_aux_transfer;
> +
> +	ret =3D drm_dp_aux_register(&dp->aux);
> +	if (ret)
> +		dev_err(dev, "Aux register failed: %d\n", ret);
> +
> +	return ret;
> +}
> +
> +static void dw_dp_bridge_detach(struct drm_bridge *bridge)
> +{
> +	struct dw_dp *dp =3D bridge_to_dp(bridge);
> +
> +	drm_dp_aux_unregister(&dp->aux);
> +}
> +
>  static const struct drm_bridge_funcs dw_dp_bridge_funcs =3D {
> +	.attach =3D dw_dp_bridge_attach,
> +	.detach =3D dw_dp_bridge_detach,

[Severity: Medium]
Can moving drm_dp_aux_unregister() to dw_dp_bridge_detach() cause a
use-after-free on dp->regmap during unbind?

dw_dp_rockchip_bind() initializes the encoder with drmm_encoder_init(),
so drm_bridge_detach() only runs when drm_dev_put() drops the final
drm_device reference.  In rockchip_drm_unbind(), component_unbind_all()
runs first and releases the component devres group.

That frees dp->regmap and unmaps MMIO while dp->aux stays registered,
which lasts indefinitely if userspace holds /dev/dri/card* open.  Any
subsequent /dev/drm_dp_aux* or I2C access then enters
dw_dp_aux_transfer() and dereferences the freed dp->regmap.

Error paths in dw_dp_bind() after drm_bridge_attach() hit the same
teardown inversion when component_bind() unwinds devres.

This regression is fixed later in the series by commit "drm/bridge:
synopsys: dw-dp: Fix incorrect resource lifetimes in bind callback".
Reordering that fix ahead of this patch would avoid breaking bisection
and standalone backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-synopsys-d=
w-dp-improvements-v13-0-0570a9844237@collabora.com?part=3D1
