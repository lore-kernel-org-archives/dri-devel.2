Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C9F606A688
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kqNyooQZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDE2A10EAD1;
	Tue, 22 Dec 2026 10:26:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECFD010EAD1;
 Tue, 22 Dec 2026 10:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797935191; x=1829471191;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=/X2dngvaKt2zWEwzuIh7P95cfc/KE5WWX+tOld3K3Uk=;
 b=kqNyooQZ5XZqvYC2nWNbJkfxXDMMSvPI10Zi0ULCeGgTAi3bxMXOxORt
 kMBicAvmRVoh4dITe6n3fMo0S2IMyV8RLC83jec1kBN5UGIOmjNXnf5V+
 0ug430bnnlnHw2d4PvaMvR2hkBQfJYAIl54FIt2+r+fXUKzQPGIPlqFKA
 9QF+pSpXHQpVLXyQ+PCkm+DFLYn5tmegGH8gDxi+MzQnClbvAlNsUEMMf
 WprzjwZTtTf6SPn4iYqwMErH9F+Vf4I1DPkFV6tpOWVgkl3I2hVwe8/iE
 FgGrvaY3ucczlHiJu/McWeet4D+T2OQT8CUvxcAN25cEiCpY3VwoW4eHC w==;
X-CSE-ConnectionGUID: LKvke5ciRDqijAhyxGpbYw==
X-CSE-MsgGUID: f4ccJPvrSJW5tGT1788b9w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1009560"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1009560"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:26:30 -0800
X-CSE-ConnectionGUID: xKECjwVKTgGLlu4Rdj6gTg==
X-CSE-MsgGUID: tZSd3cv5QHi+lxT9KkUDcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19335724"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.243])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:26:26 -0800
Date: Tue, 22 Dec 2026 12:26:22 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: qnncecil@gmail.com
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Aaron Erhardt <aer@tuxedocomputers.com>,
 Werner Sembach <wse@tuxedocomputers.com>,
 intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/vblank: Fix vblank count jumps from early restore
 timestamps
Message-ID: <aypQTgo_ITVRRjKS@intel.com>
References: <20261211-vblank-restore-signed-v1-1-577106b6ecd7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-vblank-restore-signed-v1-1-577106b6ecd7@gmail.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:33:41PM -0600, Quinn Valencia Cecil via B4 Relay wrote:
> From: Quinn Valencia Cecil <qnncecil@gmail.com>
> 
> drm_vblank_restore() estimates how many vblanks were missed while vblank
> interrupts were off from the difference between the current vblank
> timestamp and the last recorded one. That difference is kept in a u64,
> so a negative value wraps around and DIV_ROUND_CLOSEST_ULL() turns it
> into a huge frame count. The vblank counter then jumps forward by
> billions of frames (e.g. 2875957030 at 165 Hz).
> 
> A negative difference happens on Intel hardware with PSR. When PSR stops
> the timing generator, the scanline counter stalls and then jumps back to
> just before the start of active. The last timestamp, sampled just after
> vblank, gets adjusted forward to the next start of active, while the one
> sampled when vblank is enabled again gets adjusted backwards to the
> previous start of active. The difference can be almost a full frame
> negative.
> 
> Userspace waiting for a specific vblank, such as the X server's Present
> extension under a compositor with vsync, then never gets its event
> because the counter has jumped far past the target, and the display
> freezes.
> 
> Do the division signed. A result of -1 is expected in the case above and
> means no vblanks were missed. Anything more negative is unexpected, so
> warn once and treat it as 0 as well.
> 
> Fixes: d0bb96b4be69 ("drm/vblank: Restoring vblank counts after device PM events.")
> Reported-by: Aaron Erhardt <aer@tuxedocomputers.com>
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15621
> Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Quinn Valencia Cecil <qnncecil@gmail.com>

Thanks. Pushed to drm-misc-fixes.

> ---
> Some background on how I got here. picom (with vsync) kept freezing on
> my Arrow Lake laptop (165 Hz eDP, PSR1), often within minutes of normal
> use. It was always stuck waiting for a Present completion event, and it
> turned out the eDP vblank counter had jumped forward by about 2.9
> billion frames, so the MSC the X server was waiting for never came.
> 
> Tracing drm_vblank_restore() showed that the timestamp taken when vblank
> interrupts were turned back on was sometimes almost a full frame earlier
> than the last stored one. Every time, the scanline read back at that
> moment was 1199, one line before active on this 1200-line panel, and it
> only happened with PSR1 active. Ville explained why in the issue: PSR
> stops the timing generator and the scanline counter jumps back to just
> before active, so the new timestamp lands on the previous start of
> active. With the difference stored in a u64, that small negative number
> turned into a huge frame count.
> 
> Aaron sent an earlier patch that warned on any negative diff:
> https://lore.kernel.org/lkml/20260108165139.1381835-1-aer@tuxedocomputers.com/
> Now that we know where the -1 comes from, Ville suggested doing the
> division signed, treating -1 as 0 and only warning on anything more
> negative, which is what this patch does.
> 
> With it I've had no jumps and no WARN over several hours of use, an
> overnight suspend and docking. An earlier version of the fix also ran
> four days without a jump.
> 
> I used Claude to help with the analysis and the patch; I reviewed and
> tested everything myself.
> ---
>  drivers/gpu/drm/drm_vblank.c | 21 ++++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_vblank.c b/drivers/gpu/drm/drm_vblank.c
> index 258b78a29c..cd6501c646 100644
> --- a/drivers/gpu/drm/drm_vblank.c
> +++ b/drivers/gpu/drm/drm_vblank.c
> @@ -1591,7 +1591,7 @@ static void drm_vblank_restore(struct drm_device *dev, unsigned int pipe)
>  	ktime_t t_vblank;
>  	struct drm_vblank_crtc *vblank;
>  	int framedur_ns;
> -	u64 diff_ns;
> +	s64 diff_ns;
>  	u32 cur_vblank, diff = 1;
>  	u32 max_vblank_count = drm_max_vblank_count(dev, pipe);
>  
> @@ -1611,8 +1611,23 @@ static void drm_vblank_restore(struct drm_device *dev, unsigned int pipe)
>  					 &t_vblank, false);
>  
>  	diff_ns = ktime_to_ns(ktime_sub(t_vblank, vblank->time));
> -	if (framedur_ns)
> -		diff = DIV_ROUND_CLOSEST_ULL(diff_ns, framedur_ns);
> +	if (framedur_ns) {
> +		s64 frames = DIV_S64_ROUND_CLOSEST(diff_ns, framedur_ns);
> +
> +		/*
> +		 * The timestamp computed from the scanline position can be up
> +		 * to about a frame too early, e.g. when PSR has stopped the
> +		 * timing generator and the scanline counter has jumped
> +		 * backwards. A diff of -1 thus means no vblanks were missed.
> +		 * Anything more negative is unexpected.
> +		 */
> +		if (frames == -1)
> +			frames = 0;
> +		else if (drm_WARN_ON_ONCE(dev, frames < 0))
> +			frames = 0;
> +
> +		diff = frames;
> +	}
>  
>  
>  	drm_dbg_vbl(dev,
> 
> ---
> base-commit: 45ae4867a164093be3c14b5840f01bb833481f83
> change-id: 20261211-vblank-restore-signed-f8e169b508d9
> 
> Best regards,
> --  
> Quinn Valencia Cecil <qnncecil@gmail.com>
> 

-- 
Ville Syrjälä
Intel
