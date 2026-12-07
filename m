Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA537606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMqmc85G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44E9810E3EA;
	Mon,  7 Dec 2026 11:25:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4905D10E3EA
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 11:25:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6F15961351;
 Mon,  7 Dec 2026 11:25:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198D31F0093B;
 Mon,  7 Dec 2026 11:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796642711;
 bh=VSMP97j2fqUKL6kKRlzLyaLJykZU2RIB7PDAX2tMrH8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YMqmc85GmTCD7zKSCAbcvwigz2v9nPiL8ye6lTXVgrFcnOuX6WMvtod/WMY5ldv3j
 OgPt1wcqWYqSwXJ/24/Hm4S/4gyK+vc0tW2bj4jEPlw/OFFAQc78Ed1Lb6N95dIwwL
 D1TFnDZ8sC1AQRVHtXqpbrss5vMmZKhv+r0MGmdlDNNseo+/4hGzC08VZPr9whWOsu
 xuGbvJ6t69Kk+PN40nlQmcrOVva2G9AbYgfFyy39pwOxTy1STXTzoXxNAStMEbFTBC
 gey5I9nDL2P3leiaD7lT2fr6yvndun6UTwnb2094cBJLTlV8mYPpklgAfdbiWQTZap
 UgnhBsGLrrbBQ==
Message-ID: <sashiko-outbox-253897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 04/21] drm/bridge: analogix_dp: Restrict forced
 connected status to panel endpoints
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207110112.2487420-5-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
 <20261207110112.2487420-5-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:25:10 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/bridge: analogix_dp_bridge_detect() accesses MMIO without
  runtime PM
- [Low] drm/bridge: analogix_dp: missing Fixes tag for commit
  99a49ff5ef7a
--

commit b472b2d93e1a25b4fe16aaee251c152c2b3d74ae
Author: Damon Ding <damon.ding@rock-chips.com>

> drm/bridge: analogix_dp: Restrict forced connected status to panel endpoi=
nts
>
> Limit the forced connected status so that it only applies when the
> bridge chain ends with a panel and no downstream bridge supports
> DRM_BRIDGE_OP_DETECT, which is tracked by the new
> &analogix_dp_device.force_connected_mode. For all the other cases,
> rely on analogix_dp_detect_hpd() to report the accurate hotplug
> state.
>
> Background for the special handling:
> - If the chain ends with a DP connector bridge, the connector relies
>   on Analogix DP to perform detection. We must avoid hardcoding
>   connected status here.
> - For intermediate bridges such as PS8625 / PTN3460 without detect
>   support [1], historically the bridge connector defaults to
>   connected via drm_helper_probe_detect() when no per-bridge detect
>   callback exists.
>
> [1] https://lore.kernel.org/all/4939d55e-b560-4235-8295-adf8e48d9b74@sams=
ung.com/
>
> Reported-by: Heiko Stuebner <heiko@sntech.de>
> Link: https://lore.kernel.org/all/5209243.oAaWjsssbx@diego/
> Tested-by: Heiko Stuebner <heiko@sntech.de>
> Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

[Severity: Low]
This looks like a bug fix for the unconditional forced-connected behavior
introduced when applying the bridge connector helper.  Should this
include:

  Fixes: 99a49ff5ef7a ("drm/bridge: analogix_dp: Apply drm_bridge_connector=
 helper")

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.c
> index f658c6d55393c..ba80d4b37f3b4 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> @@ -905,7 +905,7 @@ analogix_dp_bridge_detect(struct drm_bridge *bridge, =
struct drm_connector *conne
>  	struct analogix_dp_device *dp =3D to_dp(bridge);
>  	enum drm_connector_status status =3D connector_status_disconnected;
> =20
> -	if (dp->bridge.next_bridge)
> +	if (dp->force_connected_mode)
>  		return connector_status_connected;
> =20
>  	if (!analogix_dp_detect_hpd(dp))

[Severity: Medium]
Can analogix_dp_detect_hpd() access hardware registers here while the DP
controller is runtime-suspended?

Previously, any non-NULL dp->bridge.next_bridge returned early.  Boards
with a non-panel downstream bridge (like dp-connector on RK3588) now
reach analogix_dp_get_plug_in_status(), which reads ANALOGIX_DP_SYS_CTL_3
without holding a runtime PM reference.

Because analogix_dp_probe() leaves the device runtime-suspended with its
clocks and power domains off, this can cause an SError or bus hang at
boot or during connector polling.

This regression is fixed by the later commit "drm/bridge: analogix_dp:
Take a runtime PM reference in bridge detect", so ordering that patch
before this one would preserve git bisectability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207110112.2487=
420-1-damon.ding@rock-chips.com?part=3D4
