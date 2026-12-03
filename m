Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE09606A690
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JLo6Cm/7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01D9911291B;
	Thu,  3 Dec 2026 14:23:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BA8211291B
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 14:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796307775; x=1827843775;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=89lBwLcVkRhjDLMgLmXP1k23QRvmmmPjJ1+Tp4BojuI=;
 b=JLo6Cm/7uaoEdTrHsgIpBRJaxejAYQ//9bYtzEANcOeoyFBuKkEV3UoX
 QyigRmfAJyRuK5aFBNoW0+UnDRWBZiVp7QJLzLppz2PMsHy64GXCQOWdO
 FiTkViT/pcuLx/Ndf1D8FzYJRj05hvB+yDGlCw22ddaaKPIIuVpsQYTq5
 qEARjtfz/naz1I5IiGPNgvkm2UfAnWpzyMr/y4SoLDlj7nOOVLv2VQuC5
 ufXYqdLzGaTlKq0c3kN20j4zKIczK9LvwEYxtnUjZMCKdStoMMi3kpjO7
 FEU7Yant6qvUgP2VP/RJCZrvWu9CX1+Zet3Ig8ihH08CpVRy38vFEnuaE w==;
X-CSE-ConnectionGUID: jBYf8agmS22FMn6h5r2h+Q==
X-CSE-MsgGUID: ZcbJIWmDR2+MN8qscSqUeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5167168"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5167168"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 06:22:55 -0800
X-CSE-ConnectionGUID: rsbI6JFVQiCxBVyVbUXPwQ==
X-CSE-MsgGUID: /kQRnc2BQairIWxdvrYSkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="14376130"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.132])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 06:22:53 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Yaroslav
 Bolyukin <iam@lach.pw>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
Subject: Re: [PATCH v2] drm/edid: Don't mark DisplayID Type VII YCbCr 4:2:0
 timings preferred
In-Reply-To: <20261202-displayid-t7-y420-v2-1-de5f730655d2@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261202-displayid-t7-y420-v2-1-de5f730655d2@gmail.com>
Date: Thu, 03 Dec 2026 16:22:49 +0200
Message-ID: <4dc03a3615f8ed9272bf3982452fb81ac502c05b@intel.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026, Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org> wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>
> In a DisplayID Type VII timing data block of revision 2 or later, bit 7
> of the timing options means YCbCr 4:2:0 support, not preferred timing.
> Only treat it as preferred in Type I and older Type VII blocks.
>
> Fixes: 80ecb5d7c0f2 ("drm/edid: Support type 7 timings")
> Cc: stable@vger.kernel.org # v5.18+
> Reviewed-by: Jani Nikula <jani.nikula@intel.com>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Pushed to drm-misc-fixes, thanks for the patch.

BR,
Jani.

> ---
> edid-decode reads bit 7 the same way. Local KUnit case: a Type VII
> revision 2 timing with bit 7 set was preferred before and is not after;
> Type I and Type VII revisions 0 and 1 are unchanged. No such display tested.
>
> If "drm/edid: Add the modes of CTA Type VII video timing data blocks"
> lands first, I will send a new version that passes the revision there too.
>
> Developed with Claude (Anthropic), which wrote the code and commit message; I reviewed it.
> ---
> Changes in v2:
> - int block_rev, check the revision before the flag, Cc stable (Jani)
> - Link to v1: https://patch.msgid.link/20261201-displayid-t7-y420-v1-1-da4e2c15ec3f@gmail.com
> ---
>  drivers/gpu/drm/drm_edid.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b8f882a17c8f..93e7b1fb8e46 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -7053,7 +7053,7 @@ static void update_display_info(struct drm_connector *connector,
>  
>  static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *dev,
>  							    const struct displayid_detailed_timings_1 *timings,
> -							    bool type_7)
> +							    bool type_7, int block_rev)
>  {
>  	struct drm_display_mode *mode;
>  	unsigned int pixel_clock = (timings->pixel_clock[0] |
> @@ -7091,7 +7091,8 @@ static struct drm_display_mode *drm_mode_displayid_detailed(struct drm_device *d
>  	mode->flags |= vsync_positive ? DRM_MODE_FLAG_PVSYNC : DRM_MODE_FLAG_NVSYNC;
>  	mode->type = DRM_MODE_TYPE_DRIVER;
>  
> -	if (timings->flags & 0x80)
> +	/* Type VII block revision 2+ uses bit 7 for YCbCr 4:2:0, not preferred */
> +	if ((!type_7 || block_rev < 2) && (timings->flags & 0x80))
>  		mode->type |= DRM_MODE_TYPE_PREFERRED;
>  	drm_mode_set_name(mode);
>  
> @@ -7115,7 +7116,8 @@ static int add_displayid_detailed_1_modes(struct drm_connector *connector,
>  	for (i = 0; i < num_timings; i++) {
>  		struct displayid_detailed_timings_1 *timings = &det->timings[i];
>  
> -		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7);
> +		newmode = drm_mode_displayid_detailed(connector->dev, timings, type_7,
> +						      block->rev & 0x7);
>  		if (!newmode)
>  			continue;
>  
>
> ---
> base-commit: c408466a4dfaee4b12587e926c5b85e68c8b3c40
> change-id: 20261130-displayid-t7-y420-058c00501fb0
>
> Best regards,
> --  
> Arun Iyengar <aiyengar1990@gmail.com>
>
>

-- 
Jani Nikula, Intel
