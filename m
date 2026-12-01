Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F10606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YCNt86qu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C1C110EA10;
	Tue,  1 Dec 2026 18:15:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CA7210FBC0;
 Tue,  1 Dec 2026 18:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796148899; x=1827684899;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=SLyaoNIM/ItAsLd7xOnS3yMKKmX7/AtQd0uzEh+fawI=;
 b=YCNt86quFQ24OoKLrRNABC/xY6OZUPKiA0YXBjP3pNeD9E3RUBr3AnX9
 Z0oV1SVlT0lYtLhb/79WBRyc0WaUQKz/l2pz+ixYT+AW8vcAoWl3XPD/C
 uWqWJrKttLjHNoZZdSfXqS2UvSvmADKSnXitVAtT3w/IAolGesV1JPl0C
 1Hx5NQfxPGH/ZwASWvS7EeIBlSsCErzBR1ntcbPO1jYmsBQ1AiM3S6gWS
 NIdXz1gwoNcRAMraG7GiEqLDedITG1HPy12g93giFCY+CF3DN1IWtGx4B
 3B8X8JCMcxjD5Us9r9Ni1vWqfGBCf/knnUMsR15ro1dnmoSs8ZI3dvySy g==;
X-CSE-ConnectionGUID: bsEc92hSSju8aj4OrJHAPw==
X-CSE-MsgGUID: Pzk4dbauR7Gjb9fFihsJBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4951193"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4951193"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 10:14:58 -0800
X-CSE-ConnectionGUID: 3JEsPo78SA+UOvltgiscZg==
X-CSE-MsgGUID: tsbVXkSGTl++8nf6ZMOemw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13150469"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.244.250])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 10:14:56 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Subject: [PATCH v2 5/5] drm/i915/bios: Use is_panel_type_valid_or_pnp() for
 the sanity check
Date: Tue,  1 Dec 2026 20:14:26 +0200
Message-ID: <20261201181426.15395-6-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
References: <20261201181426.15395-1-ville.syrjala@linux.intel.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

The sanity check WARN in get_panel_type() still hand rolls the
panel_type validity checks. Switch to is_panel_type_valid_or_pnp().

Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_bios.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
index 9b8cc3821892..bcb379ec097a 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.c
+++ b/drivers/gpu/drm/i915/display/intel_bios.c
@@ -825,8 +825,8 @@ static int get_panel_type(struct intel_display *display,
 		panel_types[i].panel_type = panel_types[i].get_panel_type(display, devdata,
 									  drm_edid, use_fallback);
 
-		drm_WARN_ON(display->drm, panel_types[i].panel_type > 0xf &&
-			    panel_types[i].panel_type != 0xff);
+		drm_WARN_ON(display->drm, panel_types[i].panel_type >= 0 &&
+			    !is_panel_type_valid_or_pnp(panel_types[i].panel_type));
 
 		if (panel_types[i].panel_type >= 0)
 			drm_dbg_kms(display->drm, "Panel type (%s): %d\n",
-- 
2.56.1

