Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD3C606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lrQhE3V4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 415A110E9EF;
	Fri, 11 Dec 2026 21:23:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A2AA10E9EF
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797024177; x=1828560177;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=9gt7UVgdaiPOMGa3qMmFJKMb6vOsow2XKApX0cqkkDQ=;
 b=lrQhE3V4f41cxyuKEk2n+O/94q0VYCt4Ma6cOKri0m3SM6z4eEKBTg5r
 tNUCrKE1NVZp0iM4QqnXRGOOUXx+ucu34P/1sq0e3Y2RiWl3MrG+U3D19
 Bn0UUlW1jpfvh4KS75DenniAs/dYX4Culm4a78lIYCuBIsg3KGzFq7862
 BQrchfRQpsO+oIgIjEeDdpgy4sBMZMqy2wpX8CW+/4GqZtrhBHcl226iD
 OVmf20ZRQGb2Mzs+7K22qUYvUUZiBNEwbSYgd3IK3z5CkzpgUghfPRziu
 yFrZQdCVa35YNjqnfCt6nPgPll3EdE/9bpFEl7IQCPzH5SPLSN5EY5Bey g==;
X-CSE-ConnectionGUID: 3xorjXdrQlKcNgmWP1UTZA==
X-CSE-MsgGUID: NjKxMxFiS2WYTHopaout/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6066630"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6066630"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:22:57 -0800
X-CSE-ConnectionGUID: N3lVlsowQ1OPK8qmwqycyA==
X-CSE-MsgGUID: 8wlApeizSICBs3D6asAtyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16521321"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost)
 ([10.245.245.24])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:22:54 -0800
Date: Fri, 11 Dec 2026 23:22:49 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 lexander.deucher@amd.com, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/edid: Fix sync polarity of DMT 1920x1080@60Hz
Message-ID: <axxpqaKgYO3qQECh@intel.com>
References: <20261114180711.207722-1-jernej.skrabec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261114180711.207722-1-jernej.skrabec@gmail.com>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14, 2026 at 07:07:11PM +0100, Jernej Skrabec wrote:
> VESA DMT defines 1920x1080@60Hz (DMT ID 0x52) as the CTA-861 1080p
> timing (VIC 16), with positive horizontal and vertical sync. The DMT
> mode table has both polarities negative instead.
> 
> Since drm_match_cea_mode() also compares sync flags, a 1920x1080@60Hz
> mode created from an EDID standard timing doesn't match VIC 16 and ends
> up as a separate mode next to the one from the CTA Video Data Block. When
> userspace picks it, the sink receives the wrong sync polarities, and
> because the mode isn't recognized as a CTA format, the AVI InfoFrame
> carries no VIC and RGB output uses full instead of limited quantization
> range.
> 
> Use positive sync polarities, as defined by VESA DMT.
> 
> Fixes: bfcd74d2aeda ("drm/edid: Add DMT modes with ID > 0x50")
> Signed-off-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Thanks. Pushed to drm-misc-fixes.

> ---
>  drivers/gpu/drm/drm_edid.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b8f882a17c8f..7adaa428163f 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -607,7 +607,7 @@ static const struct drm_display_mode drm_dmt_modes[] = {
>  	/* 0x52 - 1920x1080@60Hz */
>  	{ DRM_MODE("1920x1080", DRM_MODE_TYPE_DRIVER, 148500, 1920, 2008,
>  		   2052, 2200, 0, 1080, 1084, 1089, 1125, 0,
> -		   DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC) },
> +		   DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC) },
>  	/* 0x44 - 1920x1200@60Hz RB */
>  	{ DRM_MODE("1920x1200", DRM_MODE_TYPE_DRIVER, 154000, 1920, 1968,
>  		   2000, 2080, 0, 1200, 1203, 1209, 1235, 0,
> -- 
> 2.43.0

-- 
Ville Syrjälä
Intel
