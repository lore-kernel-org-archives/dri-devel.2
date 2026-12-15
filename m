Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17AE606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Yv/zMi7W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF4E710FF1E;
	Tue, 15 Dec 2026 13:59:38 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 266C110FF36
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:59:33 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 11E321477
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:59:30 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id
 7D2AA3F8C6
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797343172; bh=DjT7IlaiaaU/oDnljd26LA58c3RMkTGLobk4s51O88U=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=Yv/zMi7WM214RFWizdaAIh4T1ETw+KHrhNE8cMxIKCBV5aYBcqPq6JW+L56ysQhtL
 tQ8HS56jW0rS4ppnG8q14X7794xAUFDIRMERLFPDW7v4W4p8Kew+Vmr+PuLqL0hWyT
 PAL2wl5pmgoEd8a7xqhHataJ3L/1S85u/VgU5nZ0=
Date: Tue, 15 Dec 2026 13:59:25 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/malidp: Reject AFBC SPLIT modifiers on hardware
 without SPLIT support
Message-ID: <ayFHvcpkBEh9Z29a@e142607>
References: <179707868623.2589857.9992492716752404063@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179707868623.2589857.9992492716752404063@gmail.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 12:31:26PM +0000, Alex Guo wrote:
> malidp_format_mod_supported() checks a modifier against the global
> malidp_format_modifiers list, which includes the SPLIT variants, and never
> looks at the device's MALIDP_DEVICE_AFBC_SUPPORT_SPLIT feature. The
> driver already removes the SPLIT modifiers from the list it advertises for
> devices without that feature (malidp_de_planes_init()), but
> drm_plane_has_format() relies only on this callback.
> 
> On a DP500, which has no SPLIT support, userspace can therefore create an
> AFBC framebuffer with the SPLIT bit and attach it to a plane. The display
> engine is then programmed with block-split AFBC it cannot decode, and the
> plane scans out corrupted data.
> 
> Return false for SPLIT modifiers when the device does not have the
> feature.
> 
> Fixes: 25570b5e333f ("drm/arm/malidp: Added support for AFBC modifiers for all layers except DE_SMART")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Thanks for the fix!

Best regards,
Liviu

> ---
> 
>     Evidence that the bug can trigger:
>       DRM_IOCTL_MODE_ADDFB2 / atomic commit -> drm_atomic_plane_check() ->
>       drm_plane_has_format() (drm_plane.c:926) ->
>       malidp_format_mod_supported_per_plane() -> malidp_format_mod_supported()
>       (drivers/gpu/drm/arm/malidp_planes.c:141) accepts SPLIT modifiers on DP500
>       (features only LV_HAS_3_STRIDES, malidp_hw.c:984) ->
>       malidp_de_set_plane_afbc() sets MALIDP_AD_BS (:774).
>     
>     Similar fixes: same driver, malidp_de_planes_init() (:942-955) already drops
>     SPLIT modifiers for devices without MALIDP_DEVICE_AFBC_SUPPORT_SPLIT; the
>     callback was the part left out. The YUV420 10-bit SPLIT test just below uses the
>     same map->features style.
> 
>  drivers/gpu/drm/arm/malidp_planes.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/malidp_planes.c
> index 38db3d192773..974f7b4bbe8c 100644
> --- a/drivers/gpu/drm/arm/malidp_planes.c
> +++ b/drivers/gpu/drm/arm/malidp_planes.c
> @@ -217,6 +217,11 @@ bool malidp_format_mod_supported(struct drm_device *drm,
>  	}
>  
>  	if (modifier & AFBC_SPLIT) {
> +		if (!(map->features & MALIDP_DEVICE_AFBC_SUPPORT_SPLIT)) {
> +			DRM_DEBUG_KMS("SPLIT is not supported by this device\n");
> +			return false;
> +		}
> +
>  		if (!info->is_yuv) {
>  			if (info->cpp[0] <= 2) {
>  				DRM_DEBUG_KMS("RGB formats <= 16bpp are not supported with SPLIT\n");
> -- 
> 2.43.0
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
