Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38362606A327
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lhpWrTiR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C1DD10E2D8;
	Tue,  1 Dec 2026 19:43:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBE3B10E2D8;
 Tue,  1 Dec 2026 19:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796154201; x=1827690201;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=y7hSahWQnbOXrYJwWZ4Grhhc9BPWWAE8pg0UbPN74Yk=;
 b=lhpWrTiR11/v+QQDrsw9k8v4/8XKV54B1na6aFnaaKOeFmk7xO/DwZq1
 DQrbQq62InAhHcmW3m4ea5k4EkCjeJSaftsei8+VQXolGC//sOWjuJDCj
 53yua4uV/ePSqcsyGYrdPF/laWLDvsvGrxgw2Uw8wNO5dMtKnGctcpcNr
 BBlB8qqtRmXbgAl18R4xpwcsLpv6lA1sFINtwgPoF6oxfWr4P4oTWXyYc
 eBnZYmq3d+4lWBmJ/Ns/ULdqGWsc1kkpjNxT+ZwEdRnTnh7Quq5uqdzPy
 MYH7C6u6HOTJy6QY/t8tW4oXZtfvWUL03gk65lprldViQAj7HVGnFU8Em w==;
X-CSE-ConnectionGUID: sN6pdZ2PSP6VFWvhnc7NSw==
X-CSE-MsgGUID: +Mg3XzXkTQGY6GEfTpmiLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4961095"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4961095"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:43:20 -0800
X-CSE-ConnectionGUID: NLHTMvSzRX65CS9virimog==
X-CSE-MsgGUID: JfFMgLr2R5+2gDmX3ZFNWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4767424"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.223])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:43:18 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 3/5] drm/edid: Have drm_edid_get_product_id() tell us
 if it found something
In-Reply-To: <20261201181426.15395-4-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
 <20261201181426.15395-4-ville.syrjala@linux.intel.com>
Date: Tue, 01 Dec 2026 21:43:16 +0200
Message-ID: <7062a9a4552d2285a152a974fb69ca85426e6ba8@intel.com>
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> From: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> If drm_edid_get_product_id() is used on a NULL or bogus
> EDID it will just fill the product ID with zeros. Have
> it inform the caller what it did by returning an errno,
> just like drm_edid_get_displayid_product_id() does.
>
> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

Reviewed-by: Jani Nikula <jani.nikula@intel.com>

> ---
>  drivers/gpu/drm/drm_edid.c | 17 ++++++++++++-----
>  include/drm/drm_edid.h     |  4 ++--
>  2 files changed, 14 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index 8faec57f70d1..51e855d34adc 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -2780,14 +2780,21 @@ EXPORT_SYMBOL(drm_edid_read);
>   * drm_edid_get_product_id - Get the vendor and product identification
>   * @drm_edid: EDID
>   * @id: Where to place the product id
> + *
> + * Return: Zero on success, or a negative errno code otherwise.
>   */
> -void drm_edid_get_product_id(const struct drm_edid *drm_edid,
> -			     struct drm_edid_product_id *id)
> +int drm_edid_get_product_id(const struct drm_edid *drm_edid,
> +			    struct drm_edid_product_id *id)
>  {
> -	if (drm_edid && drm_edid->edid && drm_edid->size >=3D EDID_LENGTH)
> +	if (drm_edid && drm_edid->edid && drm_edid->size >=3D EDID_LENGTH) {
>  		memcpy(id, &drm_edid->edid->product_id, sizeof(*id));
> -	else
> -		memset(id, 0, sizeof(*id));
> +
> +		return 0;
> +	}
> +
> +	memset(id, 0, sizeof(*id));
> +
> +	return -EINVAL;
>  }
>  EXPORT_SYMBOL(drm_edid_get_product_id);
>=20=20
> diff --git a/include/drm/drm_edid.h b/include/drm/drm_edid.h
> index a4e5366b53ad..b075a8eafd17 100644
> --- a/include/drm/drm_edid.h
> +++ b/include/drm/drm_edid.h
> @@ -490,8 +490,8 @@ int drm_edid_connector_update(struct drm_connector *c=
onnector,
>  			      const struct drm_edid *edid);
>  int drm_edid_connector_add_modes(struct drm_connector *connector);
>  bool drm_edid_is_digital(const struct drm_edid *drm_edid);
> -void drm_edid_get_product_id(const struct drm_edid *drm_edid,
> -			     struct drm_edid_product_id *id);
> +int drm_edid_get_product_id(const struct drm_edid *drm_edid,
> +			    struct drm_edid_product_id *id);
>  int drm_edid_get_displayid_product_id(const struct drm_edid *drm_edid,
>  				      struct drm_displayid_product_id *id);
>  void drm_edid_print_product_id(struct drm_printer *p,

--=20
Jani Nikula, Intel
