Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018A1606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C4QBkEnP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C40301129FF;
	Wed, 16 Dec 2026 15:29:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E37FE112A05
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797434946; x=1828970946;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=3M3g584CvxM9ph+QRg3xNiy4xhSmSDWeznOOb2SqA0Y=;
 b=C4QBkEnPvHa4/L3lDvdpvBFHlKwZZwZWVkyOyymU/oDrlkhUZPb90v0/
 lWcKaPXi1aZ9Qw5Qy5N7QYuYQBeZ38lO0hMV483KTCavFpiWwzZL20YcA
 HegUOikOniw7RvaUVyVxRqzr8Ba/rJe6K41vCFrRFVctAOMwbeDjNDhLz
 ItNq1gUYAHf7+t3cLocoX/2LdDl6KxaNkkszZZkREpmaMYv1Cov6/gxT7
 5/Y2xv84Ocz+IgMrUFbVINI8TFOKhF4mcaJAwyS7Q1LSFKNuKfl7YsH+V
 5hVSGSUToRwiyO34DjNHpkAXwisipzX9s1RYU1Jufv0YpByo2I5sHTZdI Q==;
X-CSE-ConnectionGUID: /ZLNwzhvQwaTiXz8a3BJiw==
X-CSE-MsgGUID: ge75UdQURYeg6eIEiyFYrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6566406"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6566406"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:29:00 -0800
X-CSE-ConnectionGUID: h2XkJ1f8QneGBqZTtHOVcQ==
X-CSE-MsgGUID: nwo9Hwk1QMqNVpB1ycp1YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="8896731"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.20])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:28:57 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Eriksen Xie <xiaolu.xie@intel.com>, dri-devel@lists.freedesktop.org
Cc: Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, Maarten
 Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org, Eriksen Xie
 <xiaolu.xie@intel.com>
Subject: Re: [PATCH] drm/edid: Don't prefer reduced blanking for standard
 timings on EDID < 1.4
In-Reply-To: <20261203170755.3958928-1-xiaolu.xie@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203170755.3958928-1-xiaolu.xie@intel.com>
Date: Wed, 16 Dec 2026 17:28:55 +0200
Message-ID: <463714b756be633e7cfd7ab9561664f598f7199b@intel.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026, Eriksen Xie <xiaolu.xie@intel.com> wrote:
> drm_monitor_supports_rb() can only read the reduced blanking flag from
> the range limits descriptor on EDID 1.4. For older EDIDs it just assumes
> that every digital sink supports reduced blanking.
>
> drm_mode_std() uses that to prefer the reduced blanking variant of a
> standard timing. The preference was added by
> commit f6e252bac45c ("drm/edid: Allow drm_mode_find_dmt to hunt for reduced-blanking modes")
> and only took effect once
> commit 383a6d5fdd9a ("drm/edid: Add the reduced blanking DMT modes to the DMT list")
> added the RB entries to the DMT table.
>
> As a result a sink that lists, for example, 1920x1200@60 as a standard
> timing (DMT 0x45, 193.25 MHz) gets DMT 0x44 (154.0 MHz, RB) instead,
> even if its EDID is 1.3 with only GTF range limits and never claims RB
> support. 1680x1050@60 and 1280x800@60 are replaced the same way. A DELL
> P2715Q (EDID 1.3) is one such sink.
>
> Where the support is only a guess, keep the plain DMT mode if it is
> within the sink's range limits and only fall back to the reduced
> blanking mode when it is not, or when there is no range limits
> descriptor. That keeps RB for sinks that need it to fit their pixel
> clock limit. EDID 1.4 sinks that explicitly declare reduced blanking are
> unchanged.
>
> Signed-off-by: Eriksen Xie <xiaolu.xie@intel.com>
> ---
>  drivers/gpu/drm/drm_edid.c | 54 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 54 insertions(+)
>
> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b8f882a17..a657da8c5 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -3402,6 +3402,45 @@ drm_gtf2_mode(struct drm_device *dev,
>  	return mode;
>  }
>  
> +static bool mode_in_range(const struct drm_display_mode *mode,
> +			  const struct drm_edid *drm_edid,
> +			  const struct detailed_timing *timing);
> +
> +struct std_dmt_range_closure {
> +	const struct drm_display_mode *mode;
> +	const struct drm_edid *drm_edid;
> +	bool found;
> +	bool in_range;
> +};
> +
> +static void std_dmt_in_range(const struct detailed_timing *timing, void *data)
> +{
> +	struct std_dmt_range_closure *closure = data;
> +
> +	if (!is_display_descriptor(timing, EDID_DETAIL_MONITOR_RANGE))
> +		return;
> +
> +	closure->found = true;
> +	closure->in_range = mode_in_range(closure->mode, closure->drm_edid, timing);
> +}
> +
> +/*
> + * True only if the sink has a range limits descriptor and the plain
> + * (non-reduced-blanking) DMT mode is inside it.
> + */
> +static bool std_dmt_mode_in_monitor_range(const struct drm_edid *drm_edid,
> +					  const struct drm_display_mode *mode)
> +{
> +	struct std_dmt_range_closure closure = {
> +		.mode = mode,
> +		.drm_edid = drm_edid,
> +	};
> +
> +	drm_for_each_detailed_block(drm_edid, std_dmt_in_range, &closure);
> +
> +	return closure.found && closure.in_range;
> +}
> +
>  /*
>   * Take the standard timing params (in this case width, aspect, and refresh)
>   * and convert them into a real mode using CVT/GTF/DMT.
> @@ -3473,6 +3512,21 @@ static struct drm_display_mode *drm_mode_std(struct drm_connector *connector,
>  
>  	/* check whether it can be found in default mode table */
>  	if (drm_monitor_supports_rb(drm_edid)) {
> +		/*
> +		 * Before EDID 1.4 reduced blanking support is only guessed, so
> +		 * don't let the guess replace the timing the sink listed: keep
> +		 * the plain DMT mode if it is within the sink's range limits.
> +		 */
> +		if (drm_edid->edid->revision < 4) {
> +			mode = drm_mode_find_dmt(dev, hsize, vsize,
> +						 vrefresh_rate, false);
> +			if (mode) {
> +				if (std_dmt_mode_in_monitor_range(drm_edid, mode))
> +					return mode;

drm_mode_std() is already called from a drm_for_each_detailed_block()
loop. This adds a nested drm_for_each_detailed_block() loop.

I don't think we want that.

BR,
Jani.


> +				drm_mode_destroy(dev, mode);
> +			}
> +		}
> +
>  		mode = drm_mode_find_dmt(dev, hsize, vsize, vrefresh_rate,
>  					 true);
>  		if (mode)

-- 
Jani Nikula, Intel
