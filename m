Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5B3606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 02:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rx6yICcr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3860310EBA8;
	Fri,  4 Dec 2026 02:40:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE2CC10EBA8
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 02:40:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6905444E99;
 Fri,  4 Dec 2026 02:40:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA961F000C2;
 Fri,  4 Dec 2026 02:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796352033;
 bh=zTc5BIi7UC9u/jhnoHtG2pbC8nWhZpH85uERu2pT11Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Rx6yICcrSdBvN0ubz7U20sENVnMYnmlLJH4OGXUtAJN+8/os1c+xDEC7/+6+72O5m
 szdngGsw4rFSwzyjMp9DMGOcbCVORgC7qAqlV31ORZk7XYi4KShds8VK7o5YXNCQpS
 VGZghIh4l6Qu9JjRW27dTgb4n3Kn242tYicWDBsSEmpQE7cLLHJwrBv4vb2/O+5YlY
 f05frLb/I8HRkeE1WsiDM4zzHV1nJp75QYyZKUcBWR7Zwv5Sx2xk7VV9uptibLPxHn
 vDIYfEgF5KekAE/Ky6d004aOxVzrvfX6qtgHQ34lRn6/GP5hUehW0LCPFVkLNU1Q6U
 PUTQoVG6gtjWw==
Message-ID: <sashiko-outbox-248994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/rockchip: vop: use
 IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <179635110183.74470.16936220701661292951@163.com>
References: <179635110183.74470.16936220701661292951@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:40:32 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/rockchip: vop: Kconfig guard couples rockchipdrm.ko to
  analogix_dp.ko
--

commit 980649bcef71c0bdd585246e281f58fbe008efa0
Author: Pengpeng Hou <hppiscas@163.com>

drm/rockchip: vop: use IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)

This commit replaces #ifdef CONFIG_DRM_ANALOGIX_DP with
IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP) in rockchip_drm_vop.c so that the
Analogix DP header and eDP CRC callbacks are compiled when both VOP and
Analogix DP are built as modules.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c b/drivers/gpu/dr=
m/rockchip/rockchip_drm_vop.c
> index 69e72727da24f..0860b189918a6 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
> @@ -32,7 +32,7 @@
>  #include <drm/drm_self_refresh_helper.h>
>  #include <drm/drm_vblank.h>
> =20
> -#ifdef CONFIG_DRM_ANALOGIX_DP
> +#if IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)
>  #include <drm/bridge/analogix_dp.h>
>  #endif
> =20
> @@ -1669,7 +1669,7 @@ static struct drm_crtc_state *vop_crtc_create_state=
(struct drm_crtc *crtc)
>  	return &crtc_state->base;
>  }
> =20
> -#ifdef CONFIG_DRM_ANALOGIX_DP
> +#if IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)
>  static struct drm_connector *vop_get_edp_connector(struct vop *vop)
>  {
>  	struct drm_connector *connector;

[Severity: Medium]
Should these guards check IS_ENABLED(CONFIG_ROCKCHIP_ANALOGIX_DP) instead
of IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)?

Unrelated drivers like CONFIG_DRM_ANALOGIX_ANX6345 select
CONFIG_DRM_ANALOGIX_DP=3Dm even when CONFIG_ROCKCHIP_ANALOGIX_DP=3Dn.  With
CONFIG_DRM_ROCKCHIP=3Dm, rockchipdrm.ko now pulls in analogix_dp.ko via
analogix_dp_start_crc() and analogix_dp_stop_crc().

Enabling these callbacks without CONFIG_ROCKCHIP_ANALOGIX_DP also exposes
any non-Analogix eDP bridge attached to VOP to an invalid to_dp(bridge)
cast in analogix_dp_start_crc() and analogix_dp_stop_crc().

DRM_ROCKCHIP already selects DRM_ANALOGIX_DP when ROCKCHIP_ANALOGIX_DP is
enabled in drivers/gpu/drm/rockchip/Kconfig, so
IS_ENABLED(CONFIG_ROCKCHIP_ANALOGIX_DP) guarantees reachability in both
built-in and modular builds without this spurious dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179635110183.74470.=
16936220701661292951@163.com?part=3D1
