Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB64F606A339
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ijJl3gR8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D49810EAE7;
	Tue,  1 Dec 2026 19:46:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A137610EA95;
 Tue,  1 Dec 2026 19:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796154412; x=1827690412;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=RfMNRfzP5rgPfCAELjaepW+IjmqPTX8FmB8snnV8psQ=;
 b=ijJl3gR8gx8Omp/33yUolx/SfgOXnVjvGCsmLWfgj1Ra9hDXw+RHfQ5/
 WmmwJGrxDkx6wIFwecFnqM5Q+Jkxx7HMbydtCGn/1/kSarWTjHDrZjVTH
 MAmhpZNhAicEtXL4lMeiabwYx9TJwtVDxdnJxD9wWLwkymPpuj/C96AP2
 +1JaqGCcYyLsrKpeKMxHP//dOGyk2EV8oj2wuAvnPlslzJ4tbZphBKSEw
 rr6nRLykga1LSFuvF8BHr8L4oZYjASXEVHTXEcpIkUNeBcrXFYszpG8qT
 8Gz1QAGlT1V1uuBre5dZdXSREY+GYjEBGAdWHi/WLq0+41ZDrVQ8JTc9p g==;
X-CSE-ConnectionGUID: 5vFdTkLeQniXl1BXk030Yw==
X-CSE-MsgGUID: t2siAdVNRF6aoK59WEi2BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4936897"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4936897"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:46:51 -0800
X-CSE-ConnectionGUID: BqDSc30DTP294RfV0rsvxw==
X-CSE-MsgGUID: 84Ks+UAWQ6qNA7E0A8TYEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13302686"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.223])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:46:49 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 5/5] drm/i915/bios: Use is_panel_type_valid_or_pnp()
 for the sanity check
In-Reply-To: <20261201181426.15395-6-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
 <20261201181426.15395-6-ville.syrjala@linux.intel.com>
Date: Tue, 01 Dec 2026 21:46:46 +0200
Message-ID: <963c8b291f1d8e246de88d752b888c18cff17f7a@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> From: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> The sanity check WARN in get_panel_type() still hand rolls the
> panel_type validity checks. Switch to is_panel_type_valid_or_pnp().
>
> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

Reviewed-by: Jani Nikula <jani.nikula@intel.com>

> ---
>  drivers/gpu/drm/i915/display/intel_bios.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/=
i915/display/intel_bios.c
> index 9b8cc3821892..bcb379ec097a 100644
> --- a/drivers/gpu/drm/i915/display/intel_bios.c
> +++ b/drivers/gpu/drm/i915/display/intel_bios.c
> @@ -825,8 +825,8 @@ static int get_panel_type(struct intel_display *displ=
ay,
>  		panel_types[i].panel_type =3D panel_types[i].get_panel_type(display, d=
evdata,
>  									  drm_edid, use_fallback);
>=20=20
> -		drm_WARN_ON(display->drm, panel_types[i].panel_type > 0xf &&
> -			    panel_types[i].panel_type !=3D 0xff);
> +		drm_WARN_ON(display->drm, panel_types[i].panel_type >=3D 0 &&
> +			    !is_panel_type_valid_or_pnp(panel_types[i].panel_type));
>=20=20
>  		if (panel_types[i].panel_type >=3D 0)
>  			drm_dbg_kms(display->drm, "Panel type (%s): %d\n",

--=20
Jani Nikula, Intel
