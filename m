Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2917C606AC26
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P0AhuZLB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77225112852;
	Thu,  3 Dec 2026 12:12:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15E6A11284D;
 Thu,  3 Dec 2026 12:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796299939; x=1827835939;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=sHxXX3mk9Xocdvbp0VSl6w+tLvlzzLZ1tIS4kcByIPc=;
 b=P0AhuZLBiJyEXKNfPXd18ESnS2GmdLNym0FYlUqwfIYviNPez7YByTZ2
 8EixGiAR2RtFjVPrIrQR9YSi5lmHROMyK8F+G9IeUkzf2iwhA+M9v8XTG
 xAwhmkxKdArvDkFD8oG0K/lgikkFWTCD5OCE10hfScQfUOY2y+DwwblKe
 4qriJhb8qWl1zdUmAh+ZQWy0N4goFme7i9TPlrUH6NTpVwKbeN92hhR2Q
 W629PTj2JmQDdHElxKF7dyw9Sdb2GKujL9R+diLl2H/6ONMhS51w1uSET
 Ia5cZlMslgOibnnaDN4LqDbCi2MhLxZtT+JHWIuMW+uUQ0FNltWeiJ0nu g==;
X-CSE-ConnectionGUID: fWtfKGnRQymGrt0i6LtX/Q==
X-CSE-MsgGUID: LC8Hgz+DSGmZx/THJTP1dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5107297"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5107297"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 04:11:47 -0800
X-CSE-ConnectionGUID: Wkukbf+ZQvWCa0eI8UNZwg==
X-CSE-MsgGUID: lwbXBjGcSEW5EnRV4jN+/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="14189805"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.117])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 04:11:45 -0800
Date: Thu, 3 Dec 2026 14:11:40 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH v2 0/5] drm/i915: Implement DisplayID based VBT panel
 type detection
Message-ID: <axFcfDEG5Lv9Ap3L@intel.com>
References: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 08:14:21PM +0200, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> On some new systems we apparently have to use the
> the DisplayID product ID block rather than the EDID
> base block to find the correct panel entry in the VBT.
> Implement that.
> 
> v2: Call it drm_edid_get_displayid_product_id()
>     Return errno from the get_product_id() functions
>     Also skip bogus EDID product IDs
>     Do one is_panel_type_valid_or_pnp() conversion while at it
> 
> Ville Syrjälä (5):
>   drm/edid: Introduce drm_edid_get_displayid_product_id()
>   drm/i915/bios: Attempt to match the VBT PnP ID against DisplayID first
>   drm/edid: Have drm_edid_get_product_id() tell us if it found something
>   drm/i915/bios: Skip VBT PnP ID match if there is no EDID product ID
>   drm/i915/bios: Use is_panel_type_valid_or_pnp() for the sanity check

Maarten, Maxime, Thomas, can I get an ack for merging the
drm_edid.c stuff via drm-intel?

> 
>  drivers/gpu/drm/drm_displayid_internal.h  | 11 +++
>  drivers/gpu/drm/drm_edid.c                | 73 +++++++++++++++++--
>  drivers/gpu/drm/i915/display/intel_bios.c | 87 +++++++++++++++++------
>  include/drm/drm_edid.h                    | 14 +++-
>  4 files changed, 158 insertions(+), 27 deletions(-)
> 
> -- 
> 2.56.1

-- 
Ville Syrjälä
Intel
