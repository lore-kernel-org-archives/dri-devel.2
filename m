Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D717D606A681
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z53Z+Dzj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3130C10E511;
	Thu,  3 Dec 2026 12:01:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CD1510E511;
 Thu,  3 Dec 2026 12:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796299309; x=1827835309;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=TTgbKE4BP/U90VhoxqISaaCCLrxzkDMAWxKe0sEy8eA=;
 b=Z53Z+Dzjne2AYprp2NP+1nf9C2pVW9W0zbUmRBWlhOZaX2T+Tl8Dea8e
 RZjECpheZR0Fx3cxTLVBeoeq/GRSOAZ8bXQRHsyTJStguhFWZj2WvnUBl
 fVkOkt/MjIqnbiYbVhS4J4hCBEwFBv2pkhfifmasOeIJ2kFz4cPszkBTM
 t4rGeHwk2FmZBMw5MeyiDn2p4phwMF7jxonJ14PYwAPCWLYZt3omcqB5S
 M46p0cgdbfhN0Im+GpXaZ011QIXBM1ZDnV6/LM+hyUotf+tS36d3lv3qR
 Ur1mXIIqYMl/cIMAir/FXbzYf/ilMNge97q4Vq5/mKHfK8zJrltZEW1BN A==;
X-CSE-ConnectionGUID: exRZtMVYT5uIc7YZ2FcJPA==
X-CSE-MsgGUID: gRzDIxrpTiyOxUZ3yJbm1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5360611"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5360611"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 04:01:49 -0800
X-CSE-ConnectionGUID: oUOXmYRWQGmRdjXXSlQvQg==
X-CSE-MsgGUID: lU92GbK5SY+ZB95RNZKtEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13780155"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.132])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 04:01:46 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>,
 dri-devel@lists.freedesktop.org
Cc: dri-misc@lists.freedesktop.org, Jianeng Ceng
 <cengjianeng@huaqin.corp-partner.google.com>
Subject: Re: [PATCH v2] drm/edid: prefer highest refresh mode within native
 resolution on eDP
In-Reply-To: <20261203034601.675116-1-cengjianeng@huaqin.corp-partner.google.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261203034601.675116-1-cengjianeng@huaqin.corp-partner.google.com>
Date: Thu, 03 Dec 2026 14:01:43 +0200
Message-ID: <90e1693d5eefc418439d044f6849b6091b5b4e2a@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026, cengjianeng <cengjianeng@huaqin.corp-partner.google.com> wrote:
> From: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
>
> Some eDP panels advertise the same native resolution at multiple refresh
> rates, but mark the lowest refresh rate (typically 60Hz) as the preferred
> mode in their EDID. The panel is capable of multi-refresh-rate operation
> and is meant to be driven at its highest refresh rate by default, so the
> kernel hands userspace a preferred mode below the panel capability. The
> compositor then picks a non-preferred mode, or keeps the panel at its
> lowest refresh rate until userspace makes an explicit choice.

I think we could use the EDID before even evaluating the patch further.

Did you see or try [1], for example?

BR,
Jani.


[1] https://lore.kernel.org/r/20261202-displayid-t7-y420-v2-1-de5f730655d2@gmail.com


>
> Re-point DRM_MODE_TYPE_PREFERRED to the mode with the highest vertical
> refresh rate among the detailed timings that share the resolution of the
> original preferred mode, for eDP connectors. This keeps the native
> resolution selected by the EDID untouched, and only resolves which refresh
> rate within that resolution is reported as preferred. The mode ordering
> and the panel fixed-mode anchor userspace sees then match the panel's
> capability.
>
> Only detailed modes are considered. Inferred, CVT, standard timing and
> DisplayID modes are not derived from the panel's own timing descriptors,
> so they can never replace the panel timing as preferred. If the EDID does
> not mark any mode preferred there is nothing to re-point and the mode list
> is left untouched.
>
> This mirrors what vendors ship as an EDID override for such panels, but
> handles it generically in the kernel so panels cannot regress on a
> factory EDID update.
>
> Tested on eDP panels that report a 60Hz preferred timing while also
> supporting 120Hz at the same native resolution, and on panels that already
> report 120Hz as preferred: userspace reports the 120Hz mode as preferred
> in both cases.
>
> Signed-off-by: Jianeng Ceng <cengjianeng@huaqin.corp-partner.google.com>
> ---
> Changes in v2:
>  - Only modes that carry DRM_MODE_TYPE_DRIVER are considered, both when
>    selecting the candidate and when clearing the flag, so inferred, CVT,
>    standard timing and DisplayID modes can never replace the panel timing.
>  - Return early when the EDID marks no mode preferred instead of falling
>    back to the first mode in the list and forcing PREFERRED onto it.
>  - Scan the whole mode list for the preferred mode instead of breaking out
>    on the first hit, so mode lists with several PREFERRED bits converge.
>  - Clear the old PREFERRED bit only after a different candidate has been
>    confirmed, leaving the mode list untouched when the highest refresh mode
>    is already the preferred one.
>  drivers/gpu/drm/drm_edid.c | 76 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 76 insertions(+)
>
> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b8f882a17c8f..13c5a4d099b0 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -3076,6 +3076,79 @@ static void edid_fixup_preferred(struct drm_connector *connector)
>  	preferred_mode->type |= DRM_MODE_TYPE_PREFERRED;
>  }
>  
> +/* Only modes parsed from detailed timings describe the panel itself. */
> +static bool is_detailed_mode(const struct drm_display_mode *mode)
> +{
> +	return mode->type & DRM_MODE_TYPE_DRIVER;
> +}
> +
> +/*
> + * Walk the mode list for connector and re-point the preferred status to the
> + * mode with the highest vertical refresh rate among the detailed modes that
> + * share the resolution of the current preferred mode.
> + *
> + * Only detailed timings are considered: inferred, CVT and standard timing
> + * modes are not derived from the panel's own timing descriptors and must not
> + * replace it as preferred.
> + */
> +static void edid_fixup_preferred_max_vrefresh(struct drm_connector *connector)
> +{
> +	struct drm_display_mode *cur_mode, *preferred_mode = NULL;
> +	struct drm_display_mode *candidate_mode = NULL;
> +	int hdisplay, vdisplay;
> +
> +	/* Nothing to do if the EDID does not mark any mode preferred. */
> +	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
> +		if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
> +			preferred_mode = cur_mode;
> +			break;
> +		}
> +	}
> +
> +	if (!preferred_mode)
> +		return;
> +
> +	if (!is_detailed_mode(preferred_mode))
> +		return;
> +
> +	/* The preferred mode defines the native resolution. */
> +	hdisplay = preferred_mode->hdisplay;
> +	vdisplay = preferred_mode->vdisplay;
> +
> +	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
> +		if (!is_detailed_mode(cur_mode))
> +			continue;
> +
> +		if (cur_mode->hdisplay != hdisplay ||
> +		    cur_mode->vdisplay != vdisplay)
> +			continue;
> +
> +		if (!candidate_mode ||
> +		    drm_mode_vrefresh(cur_mode) > drm_mode_vrefresh(candidate_mode))
> +			candidate_mode = cur_mode;
> +	}
> +
> +	if (!candidate_mode || candidate_mode == preferred_mode)
> +		return;
> +
> +	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
> +		if (!is_detailed_mode(cur_mode))
> +			continue;
> +
> +		if (cur_mode->hdisplay != hdisplay ||
> +		    cur_mode->vdisplay != vdisplay)
> +			continue;
> +
> +		cur_mode->type &= ~DRM_MODE_TYPE_PREFERRED;
> +	}
> +
> +	candidate_mode->type |= DRM_MODE_TYPE_PREFERRED;
> +
> +	drm_dbg_kms(connector->dev, "[CONNECTOR:%d:%s] preferred mode: "
> +		    DRM_MODE_FMT "\n", connector->base.id, connector->name,
> +		    DRM_MODE_ARG(candidate_mode));
> +}
> +
>  static bool
>  mode_is_rb(const struct drm_display_mode *mode)
>  {
> @@ -7242,6 +7315,9 @@ static int _drm_edid_connector_add_modes(struct drm_connector *connector,
>  	    drm_edid_has_internal_quirk(connector, EDID_QUIRK_PREFER_LARGE_75))
>  		edid_fixup_preferred(connector);
>  
> +	if (connector->connector_type == DRM_MODE_CONNECTOR_eDP)
> +		edid_fixup_preferred_max_vrefresh(connector);
> +
>  	return num_modes;
>  }
>  

-- 
Jani Nikula, Intel
