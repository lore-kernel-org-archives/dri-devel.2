Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679C7606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HAbJvrHr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA26510E494;
	Wed,  2 Dec 2026 09:48:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B27C810E4CA;
 Wed,  2 Dec 2026 09:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796204906; x=1827740906;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=yeGLqyFxhbokAEN6LCzjZxQKb1aeAiFp3tr3aSDaHrs=;
 b=HAbJvrHrds3qiodSEwo84AwJiqrKJ0e0la49gKEkaQ9soO+JlWAi6AfS
 0xQ8FljfrXDVtCU+ri6xEmuutCEwckBcgQLsxxC/sYX03M3w02OMu58s0
 QEQ2ep9GAhqlHuXogyi0tOqY7jP/nNjMFJvc2/j7cq72N1JMOKfzADEVj
 kTg+MZJSfJP1YfacBv6gtRosJ9MN3T4wTnOPMKiHX+yrzW8WJZtC4ZuWA
 oZeOXfhxbqPrd9DnBoNTTBcOdoWY6NU9HzY6ABjEFHWrZxkQjxwTvheH8
 5X6BDTsbiAh8kEZzb32k96k/WyPASMEZ1Pn0wPkuWK33xT4srWqZvSPMn Q==;
X-CSE-ConnectionGUID: l8XO4MA6Tw6VKant77kLxA==
X-CSE-MsgGUID: VOREAbA1QwOJPvn4zcX2/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4977209"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4977209"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:48:26 -0800
X-CSE-ConnectionGUID: L59TLNjET/q8F92cUe/FqA==
X-CSE-MsgGUID: Ki1SCxQtSVOPo+8EMtRB5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15456724"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:48:23 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 1/5] drm/edid: Introduce
 drm_edid_get_displayid_product_id()
In-Reply-To: <20261201181426.15395-2-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
 <20261201181426.15395-2-ville.syrjala@linux.intel.com>
Date: Wed, 02 Dec 2026 11:48:21 +0200
Message-ID: <bf6d910c32898f8c721e41a780328274bbf06e16@intel.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> From: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> Add drm_edid_get_displayid_product_id() as the DisplayID based
> counterpart to the already existing EDID base block based
> drm_edid_get_product_id().
>
> In DisplayID the information is stored in the "Product ID"
> block (0x00 or 0x20). The layout is slightly different to the
> EDID one as the vendor ID is a three byte OUI isntead of
> the compressed ASCII EISA/PNPID of EDID. The "year of
> manufacture" is now relative to the year 2000, as opposed
> to 1990 for EDID.
>
> There is also a product ID string, but I decided to leave that
> out from the user visible struct because the variable length
> would just complicate things.
>
> v2: Call it drm_edid_get_displayid_product_id() (Jani)
>     Return an error to indicate what happened (Jani)
>
> Reviewed-by: Jani Nikula <jani.nikula@intel.com>
> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
> ---
>  drivers/gpu/drm/drm_displayid_internal.h | 11 +++++
>  drivers/gpu/drm/drm_edid.c               | 56 ++++++++++++++++++++++++
>  include/drm/drm_edid.h                   | 10 +++++
>  3 files changed, 77 insertions(+)
>
> diff --git a/drivers/gpu/drm/drm_displayid_internal.h b/drivers/gpu/drm/d=
rm_displayid_internal.h
> index ef7e6c9bd4db..2177c19cae4c 100644
> --- a/drivers/gpu/drm/drm_displayid_internal.h
> +++ b/drivers/gpu/drm/drm_displayid_internal.h
> @@ -103,6 +103,17 @@ struct displayid_block {
>  	u8 num_bytes;
>  } __packed;
>=20=20
> +struct displayid_product_id_block {
> +	struct displayid_block base;
> +	u8 vendor_id[3];
> +	__le16 product_code;
> +	__le32 serial_number;
> +	u8 week_of_manufacture;
> +	u8 year_of_manufacture;
> +	u8 size_of_product_id_string;
> +	u8 product_id_string[];
> +} __packed;
> +
>  struct displayid_tiled_block {
>  	struct displayid_block base;
>  	u8 tile_cap;
> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b8f882a17c8f..8faec57f70d1 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -2791,6 +2791,62 @@ void drm_edid_get_product_id(const struct drm_edid=
 *drm_edid,
>  }
>  EXPORT_SYMBOL(drm_edid_get_product_id);
>=20=20
> +static bool displayid_is_product_id_block(const struct displayid_iter *i=
ter,
> +					  const struct displayid_block *block)
> +{
> +	return (displayid_version(iter) < DISPLAY_ID_STRUCTURE_VER_20 &&
> +		block->tag =3D=3D DATA_BLOCK_PRODUCT_ID) ||
> +		(displayid_version(iter) =3D=3D DISPLAY_ID_STRUCTURE_VER_20 &&
> +		 block->tag =3D=3D DATA_BLOCK_2_PRODUCT_ID);
> +}

The r-b still stands, and let's not block this series as they're
fixes. But I think this will be cleaner with [1]. I can rebase later.

[1] https://lore.kernel.org/r/2a6f7a494a37cbdc3f438c71435224ff5e978df8.1796=
136101.git.jani.nikula@intel.com

> +
> +/**
> + * drm_edid_get_displayid_product_id - Get the vendor and product identi=
fication from DisplayID
> + * @drm_edid: EDID
> + * @id: Where to place the product id
> + *
> + * Return: Zero on success, or a negative errno code otherwise.
> + */
> +int drm_edid_get_displayid_product_id(const struct drm_edid *drm_edid,
> +				      struct drm_displayid_product_id *id)
> +{
> +	const struct displayid_block *block;
> +	struct displayid_iter iter;
> +	int ret =3D -ENOENT;
> +
> +	memset(id, 0, sizeof(*id));
> +
> +	if (!drm_edid)
> +		return -EINVAL;
> +
> +	displayid_iter_edid_begin(drm_edid, &iter);
> +	displayid_iter_for_each(block, &iter) {
> +		const struct displayid_product_id_block *prod_id =3D
> +			(struct displayid_product_id_block *)block;

Ditto [2].

[2] https://lore.kernel.org/r/83a63743366ac41a2ed947b9d72f884b439a40be.1796=
136101.git.jani.nikula@intel.com


> +
> +		if (!displayid_is_product_id_block(&iter, block))
> +			continue;
> +
> +		if (block->num_bytes < sizeof(*prod_id) - sizeof(prod_id->base))
> +			continue;
> +
> +		id->vendor_id[0] =3D prod_id->vendor_id[0];
> +		id->vendor_id[1] =3D prod_id->vendor_id[1];
> +		id->vendor_id[2] =3D prod_id->vendor_id[2];
> +		id->product_code =3D prod_id->product_code;
> +		id->serial_number =3D prod_id->serial_number;
> +		id->week_of_manufacture =3D prod_id->week_of_manufacture;
> +		id->year_of_manufacture =3D prod_id->year_of_manufacture;
> +
> +		ret =3D 0;
> +		break;
> +	}
> +	displayid_iter_end(&iter);
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL(drm_edid_get_displayid_product_id);
> +
>  static void decode_date(struct seq_buf *s, const struct drm_edid_product=
_id *id)
>  {
>  	int week =3D id->week_of_manufacture;
> diff --git a/include/drm/drm_edid.h b/include/drm/drm_edid.h
> index a2617aa34edf..a4e5366b53ad 100644
> --- a/include/drm/drm_edid.h
> +++ b/include/drm/drm_edid.h
> @@ -288,6 +288,14 @@ struct drm_edid_product_id {
>  	u8 year_of_manufacture;
>  } __packed;
>=20=20
> +struct drm_displayid_product_id {
> +	u8 vendor_id[3];
> +	__le16 product_code;
> +	__le32 serial_number;
> +	u8 week_of_manufacture;
> +	u8 year_of_manufacture;
> +} __packed;
> +
>  struct edid {
>  	u8 header[8];
>  	/* Vendor & product info */
> @@ -484,6 +492,8 @@ int drm_edid_connector_add_modes(struct drm_connector=
 *connector);
>  bool drm_edid_is_digital(const struct drm_edid *drm_edid);
>  void drm_edid_get_product_id(const struct drm_edid *drm_edid,
>  			     struct drm_edid_product_id *id);
> +int drm_edid_get_displayid_product_id(const struct drm_edid *drm_edid,
> +				      struct drm_displayid_product_id *id);
>  void drm_edid_print_product_id(struct drm_printer *p,
>  			       const struct drm_edid_product_id *id, bool raw);
>  u32 drm_edid_get_panel_id(const struct drm_edid *drm_edid);

--=20
Jani Nikula, Intel
