Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE60606A324
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNQeucmi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7199B10E5EC;
	Mon,  7 Dec 2026 11:23:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E2C810E3EA
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 11:23:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 96A3F611B9;
 Mon,  7 Dec 2026 11:23:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D3C11F00936;
 Mon,  7 Dec 2026 11:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796642624;
 bh=Ln5p/WFIpPZf53W/iSQMlOOs0sHkW19zNDtZdeosAvA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HNQeucmitGI2fkH6XejUawqNn87OWwJGY+LjVGAWfzNxPf9AxmxJ3dpgRAXBHZpaw
 Ev5RB2yrPryB2rC7IxZLUmc8pk7WDjvm5JuSfZP3Uy1tuQy7F1v8uQ9SCuk541SOxu
 t3xQa9nH7He2rkjLQmTMN7UjmT6F0IZYi49WefS8UxYOy43FeOvVFCY1Twq8iRLZ0K
 2ztwBzu58c8MGdfoWi/p4A+7bISY/q0PG6ygPhwBeMQ0bsi/2ODwOo9kfM21SRk7B7
 I0qEWxIVw88ux+Z2Ow8Nz0bV5I9mcaLPYViJvSfSkk1+nUqOHbVe9yri4DA9tI2i2g
 34NZyeO9JhTWA==
Message-ID: <sashiko-outbox-253894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/21] drm/bridge: analogix_dp: Use
 bridge->next_bridge instead of plat_data field
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207110112.2487420-4-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
 <20261207110112.2487420-4-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:23:43 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge: analogix_dp: leak and ERR_PTR in
  bridge->next_bridge on reprobe
- [Low] drm/bridge: analogix_dp: unused video/of_display_timing.h
  include
--

commit 10d36dcde7773d0e88aadbcc474f1113f845ebe8
Author: Damon Ding <damon.ding@rock-chips.com>

drm/bridge: analogix_dp: Use bridge->next_bridge instead of plat_data field

This commit drops plat_data->next_bridge in favor of dp->bridge.next_bridge
and moves the Exynos display-timings bridge creation into
analogix_dp_aux_done_probing().

Link: https://lore.kernel.org/all/5609825.iZASKD2KPV@diego/

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.c
> index 1d2733e5eea40..f658c6d55393c 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c

[ ... ]

> @@ -32,6 +33,8 @@
>  #include <drm/drm_print.h>
>  #include <drm/drm_probe_helper.h>
> =20
> +#include <video/of_display_timing.h>
> +
>  #include "analogix_dp_core.h"
>  #include "analogix_dp_reg.h"

[Severity: Low]
Is <video/of_display_timing.h> still needed here?  After switching to
of_get_child_by_name() and devm_drm_of_display_mode_bridge(), nothing in
analogix_dp_core.c uses it.

[ ... ]

> @@ -1635,37 +1638,40 @@ struct drm_dp_aux *analogix_dp_get_aux(struct ana=
logix_dp_device *dp)
>  }
>  EXPORT_SYMBOL_GPL(analogix_dp_get_aux);
> =20
> -static void analogix_dp_put_bridge(void *data)
> -{
> -	drm_bridge_put(data);
> -}
> -
>  static int analogix_dp_aux_done_probing(struct drm_dp_aux *aux)
>  {
>  	struct analogix_dp_device *dp =3D to_dp(aux);
>  	struct analogix_dp_plat_data *plat_data =3D dp->plat_data;
> +	struct drm_bridge *bridge =3D &dp->bridge, *next_bridge;
> +	struct device_node *timings_np;
>  	int port =3D plat_data->dev_type =3D=3D EXYNOS_DP ? 0 : 1;
> -	int ret;
> +
> +	if (plat_data->dev_type =3D=3D EXYNOS_DP) {
> +		timings_np =3D of_get_child_by_name(dp->dev->of_node, "display-timings=
");
> +		of_node_put(timings_np);
> +		if (timings_np) {
> +			next_bridge =3D devm_drm_of_display_mode_bridge(dp->dev,
> +								      dp->dev->of_node,
> +								      DRM_MODE_CONNECTOR_eDP);
> +			if (IS_ERR(next_bridge))
> +				return PTR_ERR(next_bridge);
> +			bridge->next_bridge =3D drm_bridge_get(next_bridge);
> +
> +			return component_add(dp->dev, plat_data->ops);
> +		}
> +	}
> =20
>  	/*
>  	 * If of_drm_get_bridge_by_endpoint() returns -ENODEV, there may be no
>  	 * valid panel or bridge nodes. The driver should go on for the
>  	 * driver-free bridge or the DP mode applications.
>  	 */
> -	plat_data->next_bridge =3D of_drm_get_bridge_by_endpoint(dp->dev->of_no=
de,
> -							       port, 0);
> -	if (IS_ERR(plat_data->next_bridge)) {
> -		if (PTR_ERR(plat_data->next_bridge) =3D=3D -ENODEV)
> -			plat_data->next_bridge =3D NULL;
> +	bridge->next_bridge =3D of_drm_get_bridge_by_endpoint(dp->dev->of_node,=
 port, 0);
> +	if (IS_ERR(bridge->next_bridge)) {
> +		if (PTR_ERR(bridge->next_bridge) =3D=3D -ENODEV)
> +			bridge->next_bridge =3D NULL;
>  		else
> -			return PTR_ERR(plat_data->next_bridge);
> -	}
> -
> -	if (plat_data->next_bridge) {
> -		ret =3D devm_add_action_or_reset(dp->dev, analogix_dp_put_bridge,
> -					       plat_data->next_bridge);
> -		if (ret)
> -			return ret;
> +			return PTR_ERR(bridge->next_bridge);
>  	}
> =20
>  	return component_add(dp->dev, plat_data->ops);

[Severity: Medium]
Can this leak a drm_bridge reference or leave an ERR_PTR in
bridge->next_bridge?

If component_add() fails in dp_aux_ep_probe(), only the child aux
endpoint fails while dp->dev stays bound, so __drm_bridge_free() does
not run.  A retry or panel rebind then overwrites bridge->next_bridge
without putting the old reference, leaking it.

Overwriting bridge->next_bridge while dp->dev is bound also races
without synchronization with analogix_dp_bridge_detect().

In addition, assigning of_drm_get_bridge_by_endpoint() directly into
bridge->next_bridge leaves an ERR_PTR there on non-ENODEV errors.  Since
analogix_dp_bridge_attach() only checks for non-NULL, it passes that
ERR_PTR to drm_bridge_attach(), crashing on bridge->container.

Assigning into the local next_bridge first and calling
drm_bridge_clear_and_put(&bridge->next_bridge) before overwriting or on
component_add() failure would avoid the leak and ERR_PTR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207110112.2487=
420-1-damon.ding@rock-chips.com?part=3D3
