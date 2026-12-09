Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7419606A335
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RwFVMaJ1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30CC610E86C;
	Wed,  9 Dec 2026 15:32:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0EA210E23A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 15:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796830318; x=1828366318;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=Gee3Tf/uIfwZDlIPqh0DjutEXIap/7Pi78TOqPIwsdo=;
 b=RwFVMaJ1osINIbD7nsZR1j+tFPH/z9GZ4Nu0eISXoBMN016iyzFUy25H
 MXVdRHu+6mYyEgdjfAoex6K295kO6qvE8mDKy9yFuGOrcZBQwD6lD/iKS
 NXiuOjdLx9NusCzroW214HLtWWuNNRcbcURZah3R2XjHHsZojOSS2vBD2
 YkSEhWkvNqkzFTs1X/jSSTaa7X7NQarOSC8zEXKat5YK4uEs+azDyNpxL
 Wo6UqwCKX3RXfSy2WzQYx/I9B9DanDpY4O5qPnyBs0CSz0uVHGp5mAzPC
 VcrFETdDPTGBZu0dnGG5dZDVXChgMxxYvI18tgXfxwjIif2YnwbNAo4N7 w==;
X-CSE-ConnectionGUID: vQLFpeD0Q1aqwRGAnywEkg==
X-CSE-MsgGUID: mxmrDca5SXKYli0gvuLZzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5694447"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5694447"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 07:28:12 -0800
X-CSE-ConnectionGUID: Id2+uryUS4GxIIJzZ6RKCg==
X-CSE-MsgGUID: Dj6qlhMAQMOcSTgr9rZplQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17240954"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 07:28:08 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Pengpeng Hou <hppiscas@163.com>, Sandy Huang <hjc@rock-chips.com>, Heiko
 =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding
 <damon.ding@rock-chips.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Pengpeng Hou <hppiscas@163.com>
Subject: Re: [PATCH] drm/rockchip: vop: use
 IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)
In-Reply-To: <179635110183.74470.16936220701661292951@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <179635110183.74470.16936220701661292951@163.com>
Date: Wed, 09 Dec 2026 17:28:05 +0200
Message-ID: <6bf7ea3e4aaeb3690d13cf3184eaf25484717b18@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026, Pengpeng Hou <hppiscas@163.com> wrote:
> Rockchip VOP's eDP CRC callbacks return the unavailable result if
> Analogix DP is modular, even when VOP is itself in a module. The
> provider exports the start and stop interfaces.
>
> Use the same reachability test for both callbacks. Retain the existing
> output and chip checks.
>
> The issue was found by our static-analysis tool and manually reviewed.

Arguably, using IS_REACHABLE() is almost always an error.

The actual problem seems to be using plain #ifdef on a tristate
DRM_ANALOGIX_DP config symbol.


BR,
Jani.

>
> Fixes: 6cca3869c598 ("drm/rockchip: Fix link error when CONFIG_DRM_ANALOGIX_DP undefined")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built rockchip_drm_vop.o for arm64 with Clang 18 and W=1, with
> DRM_ROCKCHIP=m and DRM_ANALOGIX_DP=m. The patched object references both
> Analogix CRC entry points; the original did not reference both. No
> display CRC was measured.
>
>  drivers/gpu/drm/rockchip/rockchip_drm_vop.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
> index 69e72727da24f33ced4724b673babb594ab96d07..0860b189918a64a6a5eb1b00545caffbd14b53c6 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
> @@ -32,7 +32,7 @@
>  #include <drm/drm_self_refresh_helper.h>
>  #include <drm/drm_vblank.h>
>  
> -#ifdef CONFIG_DRM_ANALOGIX_DP
> +#if IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)
>  #include <drm/bridge/analogix_dp.h>
>  #endif
>  
> @@ -1669,7 +1669,7 @@ static struct drm_crtc_state *vop_crtc_create_state(struct drm_crtc *crtc)
>  	return &crtc_state->base;
>  }
>  
> -#ifdef CONFIG_DRM_ANALOGIX_DP
> +#if IS_REACHABLE(CONFIG_DRM_ANALOGIX_DP)
>  static struct drm_connector *vop_get_edp_connector(struct vop *vop)
>  {
>  	struct drm_connector *connector;
>
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
>

-- 
Jani Nikula, Intel
