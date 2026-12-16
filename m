Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C61606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hF5Hcwi/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F1FD1129D9;
	Wed, 16 Dec 2026 14:59:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B23D61129D9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:59:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9AB90443BA;
 Wed, 16 Dec 2026 14:59:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6146F1F01569;
 Wed, 16 Dec 2026 14:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797433149;
 bh=UqlC0X1rmiVmr23c5nRZXd4PrH56/QGiaxUULW/BZdA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hF5Hcwi/e1B0tBouNuRO07CIeaMLmLQ5m1UxDsCMSUHV29nQpkcnCsTEsTOY3Z5n0
 R7IYcNpeUFsg46n0NMAgsKkMIqp0qVwZFbS32Re+MIXAtajSrT1YfM4UKQVrgaDLjd
 nxcfFtj0wzCARN1tMn3zCLK81AK2X2swxVc+kv9YAhO+TdtTw9DBnWTBld+LyBkdGa
 nCZTdfju1soyyAevSJ/yodFAkE8Lhfd3EjJ5M5hMlTmoVkdEhuMz9UVY8RiKluhS/B
 1CxqNLf38wVl0ymKKQzqyoEcCglsel0q+vjUdNobBEPpI8j+ovzHrOD+hMJVhppwOF
 hEAr7eyb2OpQQ==
Message-ID: <sashiko-outbox-273258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/11] drm/panel: drop the orientation workaround
 from get_modes()
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261216-drm-panel-orientation-v2-8-10f900a0d5c8@oss.qualcomm.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-8-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:59:08 +0000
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
- [Medium] drm/bridge: tc358767: missing panel orientation on legacy
  connector
--

commit 372ecf08c5170ab8cf78b5f832e2abee84c6aa98
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/panel: drop the orientation workaround from get_modes()

This commit removes the drm_connector_set_panel_orientation() workaround fr=
om
get_modes() in eight DRM panel drivers.

[ ... ]

> diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/pa=
nel-edp.c
> index 66bef06f2c5e3..cf857b6a31f1d 100644
> --- a/drivers/gpu/drm/panel/panel-edp.c
> +++ b/drivers/gpu/drm/panel/panel-edp.c
> @@ -637,12 +637,6 @@ static int panel_edp_get_modes(struct drm_panel *pan=
el,
>  	else if (!num)
>  		dev_warn(p->base.dev, "No display modes\n");
> =20
> -	/*
> -	 * TODO: Remove once all drm drivers call
> -	 * drm_connector_set_orientation_from_panel()
> -	 */
> -	drm_connector_set_panel_orientation(connector, p->orientation);
> -
>  	return num;
>  }
> =20

[Severity: Medium]
Does this leave eDP panels behind tc358767 without panel orientation on
legacy connector paths?

When a host attaches tc358767 without DRM_BRIDGE_ATTACH_NO_CONNECTOR,
tc_edp_bridge_attach() attaches tc->bridge.next_bridge with
DRM_BRIDGE_ATTACH_NO_CONNECTOR set, so panel_bridge_attach() returns early
without creating a connector or setting orientation:

drivers/gpu/drm/bridge/tc358767.c:tc_edp_bridge_attach() {
    ...
	if (tc->bridge.next_bridge) {
		/* If a connector is required then this driver shall create it */
		ret =3D drm_bridge_attach(tc->bridge.encoder, tc->bridge.next_bridge,
					&tc->bridge, flags | DRM_BRIDGE_ATTACH_NO_CONNECTOR);
		if (ret)
			return ret;
	}
    ...
}

tc_edp_bridge_attach() then creates tc->connector directly via
drm_connector_init() and never calls drm_panel_bridge_set_orientation().
Previously, tc_connector_get_modes() -> drm_bridge_get_modes() reached
panel_edp_get_modes() (or panel_simple_get_modes()) to set the orientation.

Without this workaround, rotated panels behind tc358767 on legacy hosts lose
their panel orientation property and display unrotated output.  This is also
an exception missing from the commit message's list of drivers that still
rely on it.

Should tc_edp_bridge_attach() call drm_panel_bridge_set_orientation() for
tc->bridge.next_bridge before dropping this workaround?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-panel-=
orientation-v2-0-10f900a0d5c8@oss.qualcomm.com?part=3D8
