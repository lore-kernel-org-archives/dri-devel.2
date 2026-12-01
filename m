Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBF760A262C
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FsJKA6Pr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6922E10EA26;
	Tue,  1 Dec 2026 19:44:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DBD110EA1B;
 Tue,  1 Dec 2026 19:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796154283; x=1827690283;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=TbcVrsgcfIClL2W0nXIjvP9cus4rYgvpsryyyaZ8S1w=;
 b=FsJKA6Prh1XxntC/DvShGzWYKRX2tdztXFYWqP2i1MS3047eGimWWWda
 JcPKBoayjTgM/cKSEVJD0x59Th9wShHInAm9nrlcNuWmXnYZk5QwzmxU1
 upuUsslkv/uZbeD+GR83oCVSgK/hbCtO5TiT78ZtuL0pa5F96po9V/Oey
 bC7NpxOEKCbCUHNA5hMmHI0ka0qZpTjDDwQKlDcUJkn8FD9VjoxSpH/Hc
 s282ySc58zEZG9TocaTWkH8DyMhnE6mtbeIX0DcmOxQOucIjhq15DcSZ3
 y7aziVHcNYiRcC+hcqRu3VX5uJsun6pf3mIIhQxejmXuJ/pnrXvRYR8V/ g==;
X-CSE-ConnectionGUID: RJ0JAW+QTvucU3EIhK7eCQ==
X-CSE-MsgGUID: pL+ghG1EQxeLIAhcDzcaUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4895582"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4895582"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:44:43 -0800
X-CSE-ConnectionGUID: vHWGeWxvSgmLTdSxoJ/LyQ==
X-CSE-MsgGUID: +Dp+oQ2DReaT4NzJvGsyoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13103039"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.223])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:44:40 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 4/5] drm/i915/bios: Skip VBT PnP ID match if there is
 no EDID product ID
In-Reply-To: <20261201181426.15395-5-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
 <20261201181426.15395-5-ville.syrjala@linux.intel.com>
Date: Tue, 01 Dec 2026 21:44:38 +0200
Message-ID: <869c125703c16a22621ef4b8c6f4a69bed8535ae@intel.com>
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
> Don't search through the VBT panel PnP IDs is the EDID

*if

Reviewed-by: Jani Nikula <jani.nikula@intel.com>

> is bogus. Avoids accidentally matching a fully zeroed VBT PnP
> ID (not that we've ever seen that).
>
> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_bios.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/=
i915/display/intel_bios.c
> index 70da8613c8bf..9b8cc3821892 100644
> --- a/drivers/gpu/drm/i915/display/intel_bios.c
> +++ b/drivers/gpu/drm/i915/display/intel_bios.c
> @@ -740,11 +740,9 @@ static int pnpid_edid_get_panel_type(struct intel_di=
splay *display,
>  {
>  	struct drm_edid_product_id product_id;
>=20=20
> -	if (!drm_edid)
> +	if (drm_edid_get_product_id(drm_edid, &product_id))
>  		return -1;
>=20=20
> -	drm_edid_get_product_id(drm_edid, &product_id);
> -
>  	return pnpid_get_panel_type(display, &product_id, "EDID");
>  }

--=20
Jani Nikula, Intel
