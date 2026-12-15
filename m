Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A91606A32E
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CHnWUfxL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD9ED10ED0F;
	Tue, 15 Dec 2026 16:30:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAE581120D4;
 Tue, 15 Dec 2026 16:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797352224; x=1828888224;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=DBqtunTYrn2MFMV2yyX+knsKNhhsEh78bHsczRYh2Bw=;
 b=CHnWUfxLpR4j5nmGU0PZ5lRdzFljBKQ/G+edYUM3RtSrNNwEnW1A1cLT
 zd50P33p4TW/yZ/UZyqnI6725U1cbSkOjAwrsKd9y++3nkmJXJHJbplj0
 5voJlsDB1Y32G6oyFqBgjGjGbbRH9lgC+jATHM1ULrX0d0CepWcFJdhNP
 QaEUWGMZZkWBEuZ9KPXJcv+Ti5JD5YLo97N9hPty2En7hXXqAEQpvDkB9
 lMikE1ZDVFwj6xqE5dFUUsYwlSLnHYsG6WOySZqFt5ZzPN2XMXl9HkFTT
 bIeJsLJvszQIRwS19jxfnyB6oDXJ3qxS+pi0iQWWFWoR1e/14opDsG/Ig w==;
X-CSE-ConnectionGUID: 0CirfFmoTMuQBSHThw1erA==
X-CSE-MsgGUID: RFb2YkbOSeGwkw9mvhQ2mQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6273601"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6273601"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 08:30:23 -0800
X-CSE-ConnectionGUID: jLNxTDsSQ2Oi42pKYXqYUg==
X-CSE-MsgGUID: 3Hnfs4TPRw21I2Bx4fdVIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16981037"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.164])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 08:30:20 -0800
Date: Tue, 15 Dec 2026 18:30:15 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Alexandre Bury <alexandre.bury@gmail.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 jani.nikula@linux.intel.com, chaitanya.kumar.borah@intel.com,
 ankit.k.nautiyal@intel.com
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI, SPD and vendor
 infoframe changes
Message-ID: <ayFrF5p8OV8gA8cB@intel.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-3-alexandre.bury@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215012727.785000-3-alexandre.bury@gmail.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 08:27:26PM -0500, Alexandre Bury wrote:
> On HDMI, any change in the AVI, SPD or vendor infoframe forces a full
> modeset, which blanks some sinks for seconds. Two common cases:

The video DIPs may not be double buffered, and the transmission
line (and/or double buffer update point if the DIP is double
buffered) may be different for each DIP. Live updates of the
DIPs might therefore result in corrupted infoframes being sent
out.

To make this sort of stuff actually safe we'd need to figure out
the double buffer behavior and transmission line of each DIP, and
then come up with a way to make sure the update is atomic.
Unfortunately that stuff isn't really documented for older hardware
so this would potentially require some amount of reverse
engineering.

> 
> - Setting the "content type" connector property, which only changes the
>   content type and IT content fields of the AVI infoframe, as gamescope
>   does when it starts.
> - The first commit after boot, if the firmware sends other infoframes
>   than i915 computes: e.g. AVI only, or an AVI infoframe that differs
>   in scan mode, active aspect or RGB quantization range. i915 also sends
>   the vendor infoframe to sinks whose EDID has an HF-VSDB or HF-SCDB, or sets
>   HDMI_Video_present, even for VIC 0 without 3D.
> 
> The transcoder can send new infoframes without a modeset, so program
> the change instead. On DDI platforms, let a fastset turn these
> infoframes on or off and change their data, and write those that
> changed in intel_hdmi_fastset_infoframes(), which now runs in the vblank
> evasion critical section. Writing one turns its DIP off while the data
> is loaded, as hsw_write_infoframe() always does ("Data should be loaded
> before enabling the transmission through the DIP type enable bit",
> VIDEO_DIP_DATA), so the sink may miss one transmission of it. The
> post-commit state checker still compares all the infoframes with the
> hardware.
> 
> Rewrite the HDR (DRM) infoframe the same way, only if its data changed,
> so that a fastset that changes no infoframe doesn't touch the DIPs. Its
> enable bit still can't change on a fastset.
> 
> This also makes fastsets of the "aspect ratio", "Colorspace" and
> "Broadcast RGB" connector properties, as
> intel_digital_connector_atomic_check() already intends. A new AVI
> quantization range or colorimetry is then written in the same critical
> section as the CSC change.
> 
> Only HDMI outputs are affected: DP and LSPCON outputs don't have the
> INTEL_OUTPUT_HDMI type. Platforms without DDI keep requiring a full
> modeset, as intel_hdmi_fastset_infoframes() only handles the DIP
> registers of DDI platforms.
> 
> Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18095
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Alexandre Bury <alexandre.bury@gmail.com>
> ---
>  drivers/gpu/drm/i915/display/intel_display.c |  20 +++-
>  drivers/gpu/drm/i915/display/intel_hdmi.c    | 104 +++++++++++++++----
>  drivers/gpu/drm/i915/display/intel_hdmi.h    |   1 +
>  3 files changed, 99 insertions(+), 26 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index 008c593aa..c6b35c1e6 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -5253,6 +5253,7 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
>  	struct intel_crtc *crtc = to_intel_crtc(pipe_config->uapi.crtc);
>  	struct drm_printer p;
>  	u32 exclude_infoframes = 0;
> +	u32 fastset_infoframes = 0;
>  	bool ret = true;
>  
>  	if (fastset)
> @@ -5607,11 +5608,22 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
>  	if (current_config->vrr.enable || pipe_config->vrr.enable)
>  		exclude_infoframes |= intel_hdmi_infoframe_enable(DP_SDP_ADAPTIVE_SYNC);
>  
> -	PIPE_CONF_CHECK_X_WITH_MASK(infoframes.enable, ~exclude_infoframes);
> +	/* rewritten on the live transcoder by intel_hdmi_fastset_infoframes() */
> +	if (fastset)
> +		fastset_infoframes = intel_hdmi_fastset_infoframes_mask(pipe_config);
> +
> +	PIPE_CONF_CHECK_X_WITH_MASK(infoframes.enable,
> +				    ~(exclude_infoframes | fastset_infoframes));
>  	PIPE_CONF_CHECK_X(infoframes.gcp);
> -	PIPE_CONF_CHECK_INFOFRAME(avi);
> -	PIPE_CONF_CHECK_INFOFRAME(spd);
> -	PIPE_CONF_CHECK_INFOFRAME(hdmi);
> +	if (!(fastset_infoframes &
> +	      intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_AVI)))
> +		PIPE_CONF_CHECK_INFOFRAME(avi);
> +	if (!(fastset_infoframes &
> +	      intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_SPD)))
> +		PIPE_CONF_CHECK_INFOFRAME(spd);
> +	if (!(fastset_infoframes &
> +	      intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_VENDOR)))
> +		PIPE_CONF_CHECK_INFOFRAME(hdmi);
>  	if (!fastset) {
>  		PIPE_CONF_CHECK_INFOFRAME(drm);
>  		PIPE_CONF_CHECK_DP_AS_SDP(as_sdp);
> diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/i915/display/intel_hdmi.c
> index f98d574a9..0d60e36e6 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdmi.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
> @@ -1237,28 +1237,82 @@ static void vlv_set_infoframes(struct intel_encoder *encoder,
>  			      &crtc_state->infoframes.hdmi);
>  }
>  
> +/**
> + * intel_hdmi_fastset_infoframes_mask - infoframes that a fastset can change
> + * @crtc_state: the new CRTC state
> + *
> + * Returns: the infoframes.enable bits of the infoframes that
> + * intel_hdmi_fastset_infoframes() can turn on or off and rewrite on the live
> + * transcoder, so that a change in them doesn't need a full modeset. The data
> + * of the HDR (DRM) infoframe can change on any fastset, but not its enable bit.
> + */
> +u32 intel_hdmi_fastset_infoframes_mask(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +
> +	if (!HAS_DDI(display) ||
> +	    !intel_crtc_has_type(crtc_state, INTEL_OUTPUT_HDMI))
> +		return 0;
> +
> +	return intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_AVI) |
> +		intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_SPD) |
> +		intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_VENDOR);
> +}
> +
> +static bool infoframe_is_enabled(const struct intel_crtc_state *crtc_state,
> +				 unsigned int type)
> +{
> +	return crtc_state->infoframes.enable & intel_hdmi_infoframe_enable(type);
> +}
> +
> +static void hsw_update_infoframe(struct intel_encoder *encoder,
> +				 const struct intel_crtc_state *old_crtc_state,
> +				 const struct intel_crtc_state *new_crtc_state,
> +				 enum hdmi_infoframe_type type,
> +				 const union hdmi_infoframe *old_frame,
> +				 const union hdmi_infoframe *new_frame)
> +{
> +	struct intel_display *display = to_intel_display(encoder);
> +	bool was_enabled = infoframe_is_enabled(old_crtc_state, type);
> +	bool is_enabled = infoframe_is_enabled(new_crtc_state, type);
> +	intel_reg_t reg;
> +
> +	if (was_enabled == is_enabled &&
> +	    (!is_enabled || memcmp(old_frame, new_frame, sizeof(*new_frame)) == 0))
> +		return;
> +
> +	if (!is_enabled) {
> +		reg = HSW_TVIDEO_DIP_CTL(display, new_crtc_state->cpu_transcoder);
> +		intel_de_rmw(display, reg, hsw_infoframe_enable(type), 0);
> +		intel_de_posting_read(display, reg);
> +		return;
> +	}
> +
> +	/* turns the infoframe off while it writes the data, then back on */
> +	intel_write_infoframe(encoder, new_crtc_state, type, new_frame);
> +}
> +
>  static void hsw_fastset_infoframes(struct intel_encoder *encoder,
> +				   const struct intel_crtc_state *old_crtc_state,
>  				   const struct intel_crtc_state *crtc_state,
>  				   const struct drm_connector_state *conn_state)
>  {
> -	struct intel_display *display = to_intel_display(encoder);
> -	intel_reg_t reg = HSW_TVIDEO_DIP_CTL(display,
> -					    crtc_state->cpu_transcoder);
> -	u32 val = intel_de_read(display, reg);
> -
> -	if ((crtc_state->infoframes.enable &
> -		intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_DRM)) == 0 &&
> -			(val & VIDEO_DIP_ENABLE_DRM_GLK) == 0)
> -		return;
> -
> -	val &= ~(VIDEO_DIP_ENABLE_DRM_GLK);
> -
> -	intel_de_write(display, reg, val);
> -	intel_de_posting_read(display, reg);
> -
> -	intel_write_infoframe(encoder, crtc_state,
> -			      HDMI_INFOFRAME_TYPE_DRM,
> -			      &crtc_state->infoframes.drm);
> +	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
> +			     HDMI_INFOFRAME_TYPE_AVI,
> +			     &old_crtc_state->infoframes.avi,
> +			     &crtc_state->infoframes.avi);
> +	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
> +			     HDMI_INFOFRAME_TYPE_SPD,
> +			     &old_crtc_state->infoframes.spd,
> +			     &crtc_state->infoframes.spd);
> +	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
> +			     HDMI_INFOFRAME_TYPE_VENDOR,
> +			     &old_crtc_state->infoframes.hdmi,
> +			     &crtc_state->infoframes.hdmi);
> +	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
> +			     HDMI_INFOFRAME_TYPE_DRM,
> +			     &old_crtc_state->infoframes.drm,
> +			     &crtc_state->infoframes.drm);
>  }
>  
>  /**
> @@ -1266,14 +1320,20 @@ static void hsw_fastset_infoframes(struct intel_encoder *encoder,
>   * @state: the atomic state of the fastset
>   * @crtc: the CRTC
>   *
> - * Rewrites the HDR (DRM) infoframe of the HDMI output of @crtc. Called in the
> - * vblank evasion critical section, so that no vblank falls between the
> - * infoframe writes and the pipe register writes of the fastset.
> + * Turns on or off and rewrites the AVI, SPD and vendor infoframes that the
> + * fastset changes, and rewrites the HDR (DRM) infoframe if its data changed, of
> + * the HDMI output of @crtc. intel_pipe_config_compare() only lets a fastset
> + * turn on or off those in intel_hdmi_fastset_infoframes_mask(), and change
> + * their data and that of the HDR infoframe. Called in the vblank evasion
> + * critical section, so that no vblank falls between the infoframe writes and
> + * the pipe register writes of the fastset.
>   */
>  void intel_hdmi_fastset_infoframes(struct intel_atomic_state *state,
>  				   struct intel_crtc *crtc)
>  {
>  	struct intel_display *display = to_intel_display(state);
> +	const struct intel_crtc_state *old_crtc_state =
> +		intel_atomic_get_old_crtc_state(state, crtc);
>  	const struct intel_crtc_state *crtc_state =
>  		intel_atomic_get_new_crtc_state(state, crtc);
>  	const struct drm_connector_state *conn_state;
> @@ -1289,7 +1349,7 @@ void intel_hdmi_fastset_infoframes(struct intel_atomic_state *state,
>  			continue;
>  
>  		hsw_fastset_infoframes(to_intel_encoder(conn_state->best_encoder),
> -				       crtc_state, conn_state);
> +				       old_crtc_state, crtc_state, conn_state);
>  	}
>  }
>  
> diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.h b/drivers/gpu/drm/i915/display/intel_hdmi.h
> index f94a1fcf0..0b1dd852b 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdmi.h
> +++ b/drivers/gpu/drm/i915/display/intel_hdmi.h
> @@ -45,6 +45,7 @@ u32 intel_hdmi_infoframes_enabled(struct intel_encoder *encoder,
>  u32 intel_hdmi_infoframe_enable(unsigned int type);
>  void intel_hdmi_read_gcp_infoframe(struct intel_encoder *encoder,
>  				   struct intel_crtc_state *crtc_state);
> +u32 intel_hdmi_fastset_infoframes_mask(const struct intel_crtc_state *crtc_state);
>  void intel_hdmi_fastset_infoframes(struct intel_atomic_state *state,
>  				   struct intel_crtc *crtc);
>  void intel_read_infoframe(struct intel_encoder *encoder,
> -- 
> 2.56.1

-- 
Ville Syrjälä
Intel
