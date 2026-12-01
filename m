Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B141F606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V4aPY29d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAC8610FBC7;
	Tue,  1 Dec 2026 18:14:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B5F810FB94;
 Tue,  1 Dec 2026 18:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796148883; x=1827684883;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=5TmlCoWoH2A+9jMD1qP3+nNKlVs8ypW+d1B1RT25N4w=;
 b=V4aPY29dEPLz3WXgfvKwyV60w3Z0e9mYVio9FkVjiaPR5qLDrCLJf2C0
 yLzrSEOHisXyfZiPSVjmAugdeq0eoD9D/kyCKAH8kwyXaHlX0v1YOkZE5
 zX65xN2u7RGg+fqwE67C9aV2NGJff/Ju/Ij8DrN4EesNkYOz8fqBRb/Kg
 z9xKSc3QpQcFC/gal7hfn/FpPbdanhbCCSmL74mlwaczONxdWkLqx+Ugs
 /HLuVtjkMSCR21zrP9gZCbKdbZr2diyXmk2MbAiiJAMnJpdfMe9005Wky
 WItb/SxYJN2e9KFiRpD/GUj8AyV1QJF2uUPCUvgZKFuFypteXxysTyRNh A==;
X-CSE-ConnectionGUID: oOgdNM80TM2BENuOd2gTNg==
X-CSE-MsgGUID: yeuWLa4gS1OaLCjzOXKHZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4945867"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4945867"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 10:14:32 -0800
X-CSE-ConnectionGUID: aDj7ozLYQrmJW/q7c3rXPg==
X-CSE-MsgGUID: dGXjz7+KQoKQbEDJJvwfEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13607888"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.244.250])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 10:14:31 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Subject: [PATCH v2 0/5] drm/i915: Implement DisplayID based VBT panel type
 detection
Date: Tue,  1 Dec 2026 20:14:21 +0200
Message-ID: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

On some new systems we apparently have to use the
the DisplayID product ID block rather than the EDID
base block to find the correct panel entry in the VBT.
Implement that.

v2: Call it drm_edid_get_displayid_product_id()
    Return errno from the get_product_id() functions
    Also skip bogus EDID product IDs
    Do one is_panel_type_valid_or_pnp() conversion while at it

Ville Syrjälä (5):
  drm/edid: Introduce drm_edid_get_displayid_product_id()
  drm/i915/bios: Attempt to match the VBT PnP ID against DisplayID first
  drm/edid: Have drm_edid_get_product_id() tell us if it found something
  drm/i915/bios: Skip VBT PnP ID match if there is no EDID product ID
  drm/i915/bios: Use is_panel_type_valid_or_pnp() for the sanity check

 drivers/gpu/drm/drm_displayid_internal.h  | 11 +++
 drivers/gpu/drm/drm_edid.c                | 73 +++++++++++++++++--
 drivers/gpu/drm/i915/display/intel_bios.c | 87 +++++++++++++++++------
 include/drm/drm_edid.h                    | 14 +++-
 4 files changed, 158 insertions(+), 27 deletions(-)

-- 
2.56.1

