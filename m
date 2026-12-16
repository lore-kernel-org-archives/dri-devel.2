Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B106606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHeirRkJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDC6910E99B;
	Wed, 16 Dec 2026 14:58:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDB9310E99B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:58:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9995F41982;
 Wed, 16 Dec 2026 14:58:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D8D61F01568;
 Wed, 16 Dec 2026 14:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797433108;
 bh=rqaIFRtyYMTmeQCo5igjrzrswE1I4GFhtHDFYlRwB5c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KHeirRkJZ6KkD5tfJCUh4SZB4bZpmjs2dOaPp4k0W/vqWY4UqDpPtcxZUL7i7yYlt
 TOQJ6VoNsCkUty5l0jpQwF6qMEr8u3Vwbtz3SbY1aLpL5tfbef8o/jgBpkQdGe+aU4
 inLesWBvNas4TWUWQHEgee60qE+/qI1MhaVHmYpdqqs0/ZgDoMxlfPdxOY4bIomjgi
 /DPz8DiawRD6EqPCB1mLSkVPIcQjCf36P2XaIdIi4T0tNQO22CzqK7jJUZIXcCLOlK
 VzMR5ZXIzQzvfAI8mL8Xb/S/h50VonOoisOCoCRpIcymjIs0bP35tL/e5vxp4qsH4O
 hF6/lZXkEbv3A==
Message-ID: <sashiko-outbox-273257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/11] drm/sun4i: set the panel orientation on the
 connector
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-drm-panel-orientation-v2-6-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-6-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:58:27 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/sun4i: missing drm_connector_cleanup() on orientation
  error path
--

commit fe5360d8166f933692b683166a78d26fc6356a3f
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/sun4i: set the panel orientation on the connector

This commit sets the connector panel orientation from the attached panel
in sun4i_lvds_init() and sun4i_rgb_init().

> diff --git a/drivers/gpu/drm/sun4i/sun4i_lvds.c b/drivers/gpu/drm/sun4i/s=
un4i_lvds.c
> index d4c391532bfb1..dcca8b9491382 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_lvds.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_lvds.c
> @@ -153,6 +153,13 @@ int sun4i_lvds_init(struct drm_device *drm, struct s=
un4i_tcon *tcon)
>  			goto err_cleanup_connector;
>  		}
> =20
> +		ret =3D drm_connector_set_orientation_from_panel(&lvds->connector,
> +							       lvds->panel);
> +		if (ret) {
> +			dev_err(drm->dev, "Couldn't set the lvds panel orientation\n");
> +			goto err_cleanup_connector;
> +		}
> +
>  		drm_connector_attach_encoder(&lvds->connector,
>  						  &lvds->encoder);
>  	}
> diff --git a/drivers/gpu/drm/sun4i/sun4i_rgb.c b/drivers/gpu/drm/sun4i/su=
n4i_rgb.c
> index 0376ea158107a..e5b8812bf3eda 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_rgb.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_rgb.c
> @@ -245,6 +245,13 @@ int sun4i_rgb_init(struct drm_device *drm, struct su=
n4i_tcon *tcon)
>  			goto err_cleanup_connector;
>  		}
> =20
> +		ret =3D drm_connector_set_orientation_from_panel(&rgb->connector,
> +							       rgb->panel);
> +		if (ret) {
> +			dev_err(drm->dev, "Couldn't set the rgb panel orientation\n");
> +			goto err_cleanup_connector;
> +		}
> +
>  		drm_connector_attach_encoder(&rgb->connector,
>  						  &rgb->encoder);
>  	}

[Severity: Medium]
Can these error paths leave lvds->connector or rgb->connector on
connector_list after the enclosing struct is freed?

Despite its name, err_cleanup_connector only calls drm_encoder_cleanup()
and omits drm_connector_cleanup().  If setting the orientation fails on
allocation in drm_property_create_enum(), component_bind() releases its
devres group on drm->dev and frees the devm_kzalloc_obj() allocation.

sun4i_drv_bind() then runs drm_mode_config_cleanup(), which walks
connector_list and hits a use-after-free putting and destroying the freed
connector.  Calling drm_connector_cleanup() before jumping to encoder
cleanup would remove it from the list first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-panel-=
orientation-v2-0-10f900a0d5c8@oss.qualcomm.com?part=3D6
