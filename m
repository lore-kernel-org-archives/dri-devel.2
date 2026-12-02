Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E837606A329
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hj9SH1cB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBCAA11226C;
	Wed,  2 Dec 2026 14:54:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CB96112255;
 Wed,  2 Dec 2026 14:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223240; x=1827759240;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=Cy9iOIfEThfH1M4af6Oprl3y5n9N/UIMa6lxr/+qSe4=;
 b=hj9SH1cB5rv6dS4iIi2nRCF/9jAUcZ91SAkCM+Dt2ejBD08I9JDdHvSf
 AY7KTXyOdcAf+2Ves64MhO7PVxFc9sNrU1ylsWbhZ2cjdKm8+oIVvtMKe
 4cJuhQMCVSKGqnOn71uS5wqRAUcUHindXMKCWbZYlMJcz/r1oTY2ztnNY
 gPuxT10nyY0V6ghjzGPx12JRDl5YYAc8eatCbgY2IW3HJlO4YUHwd36q7
 MeKx9bZQuatJXkMPdEkmDK3tx/Murd4MaHjqA5UIcdLdkl14bE8ZYIXsV
 M8bfvZBukBpNa1p+ZDuzw32sV2zu6p68SiFPZXTbRj5oqZA9NnOXDc/H5 w==;
X-CSE-ConnectionGUID: xAu5ALV8TYOiJ6nssKVTUA==
X-CSE-MsgGUID: p708Q7oTQxSgMX40KN5avw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5053372"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5053372"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:53:59 -0800
X-CSE-ConnectionGUID: reXeN3IhSn+w0kyo6eHoqQ==
X-CSE-MsgGUID: n5MFZ9xESb2xt2W7E2YAJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13846043"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.240])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:53:58 -0800
Date: Wed, 2 Dec 2026 16:53:54 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 1/5] drm/edid: Introduce
 drm_edid_get_displayid_product_id()
Message-ID: <axAxAm-jdh1TwVQx@intel.com>
References: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
 <20261201181426.15395-2-ville.syrjala@linux.intel.com>
 <bf6d910c32898f8c721e41a780328274bbf06e16@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bf6d910c32898f8c721e41a780328274bbf06e16@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:48:21AM +0200, Jani Nikula wrote:
> On Tue, 01 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> > From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> >
> > Add drm_edid_get_displayid_product_id() as the DisplayID based
> > counterpart to the already existing EDID base block based
> > drm_edid_get_product_id().
> >
> > In DisplayID the information is stored in the "Product ID"
> > block (0x00 or 0x20). The layout is slightly different to the
> > EDID one as the vendor ID is a three byte OUI isntead of
> > the compressed ASCII EISA/PNPID of EDID. The "year of
> > manufacture" is now relative to the year 2000, as opposed
> > to 1990 for EDID.
> >
> > There is also a product ID string, but I decided to leave that
> > out from the user visible struct because the variable length
> > would just complicate things.
> >
> > v2: Call it drm_edid_get_displayid_product_id() (Jani)
> >     Return an error to indicate what happened (Jani)
> >
> > Reviewed-by: Jani Nikula <jani.nikula@intel.com>
> > Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
> > ---
> >  drivers/gpu/drm/drm_displayid_internal.h | 11 +++++
> >  drivers/gpu/drm/drm_edid.c               | 56 ++++++++++++++++++++++++
> >  include/drm/drm_edid.h                   | 10 +++++
> >  3 files changed, 77 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/drm_displayid_internal.h b/drivers/gpu/drm/drm_displayid_internal.h
> > index ef7e6c9bd4db..2177c19cae4c 100644
> > --- a/drivers/gpu/drm/drm_displayid_internal.h
> > +++ b/drivers/gpu/drm/drm_displayid_internal.h
> > @@ -103,6 +103,17 @@ struct displayid_block {
> >  	u8 num_bytes;
> >  } __packed;
> >  
> > +struct displayid_product_id_block {
> > +	struct displayid_block base;
> > +	u8 vendor_id[3];
> > +	__le16 product_code;
> > +	__le32 serial_number;
> > +	u8 week_of_manufacture;
> > +	u8 year_of_manufacture;
> > +	u8 size_of_product_id_string;
> > +	u8 product_id_string[];
> > +} __packed;
> > +
> >  struct displayid_tiled_block {
> >  	struct displayid_block base;
> >  	u8 tile_cap;
> > diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> > index b8f882a17c8f..8faec57f70d1 100644
> > --- a/drivers/gpu/drm/drm_edid.c
> > +++ b/drivers/gpu/drm/drm_edid.c
> > @@ -2791,6 +2791,62 @@ void drm_edid_get_product_id(const struct drm_edid *drm_edid,
> >  }
> >  EXPORT_SYMBOL(drm_edid_get_product_id);
> >  
> > +static bool displayid_is_product_id_block(const struct displayid_iter *iter,
> > +					  const struct displayid_block *block)
> > +{
> > +	return (displayid_version(iter) < DISPLAY_ID_STRUCTURE_VER_20 &&
> > +		block->tag == DATA_BLOCK_PRODUCT_ID) ||
> > +		(displayid_version(iter) == DISPLAY_ID_STRUCTURE_VER_20 &&
> > +		 block->tag == DATA_BLOCK_2_PRODUCT_ID);
> > +}
> 
> The r-b still stands, and let's not block this series as they're
> fixes. But I think this will be cleaner with [1]. I can rebase later.
> 
> [1] https://lore.kernel.org/r/2a6f7a494a37cbdc3f438c71435224ff5e978df8.1796136101.git.jani.nikula@intel.com

Yeah, I'll probably have to slap a cc:stable on the first two patches
since machines needing this are already in the wild. So better get
those in before the refactoring.

-- 
Ville Syrjälä
Intel
