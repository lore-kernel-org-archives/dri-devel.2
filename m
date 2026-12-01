Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF225606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HwgnE5vR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FE0810FBCE;
	Tue,  1 Dec 2026 18:14:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 402BA10FBC0;
 Tue,  1 Dec 2026 18:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796148892; x=1827684892;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=P4C+Ns9jgJeQhHeAXZPcm0miYvn3KzmmMjdluY57MO8=;
 b=HwgnE5vRpdPIC1T3GwzyR6vUg4MmwX6/C8XTxgjdUe/PTi78cvjW60FN
 9UYHt2DgqstIGlgo0jJZNBgsCi468UZpA5ZjrYneoAjjuvl0hdRHiVovg
 WIg8wW2TsWxmbMVajlptYEUUuG0Uta3daumB7oX9uAuMYd7A7VJymfhH0
 ayV0x/9VSPpYB4N1Qmk85PX99IWubZLy/nqaYxJCDGWg6g5idML1YJqpz
 x/dc5eASqrSbs6nILvNWG9CcryylS8w4ZLq2DXtXL0UIQ8QfNqLyDRTlz
 Rl+7DwLZAoWp/2WkG+EzXu9q5hfwk9onKOc3SaUH7QAOOlj6W+bVrx0iA g==;
X-CSE-ConnectionGUID: s69MECoaQAO4Hq+zXqLQOg==
X-CSE-MsgGUID: XnH4/PzVSfK5OqGH9uQmXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5008036"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5008036"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 10:14:52 -0800
X-CSE-ConnectionGUID: sV6DavVvT8SXLkAPkgB+/g==
X-CSE-MsgGUID: f5u5qZOTTeSIrp9QSiXAZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13536177"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.244.250])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 10:14:50 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Subject: [PATCH v2 4/5] drm/i915/bios: Skip VBT PnP ID match if there is no
 EDID product ID
Date: Tue,  1 Dec 2026 20:14:25 +0200
Message-ID: <20261201181426.15395-5-ville.syrjala@linux.intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Don't search through the VBT panel PnP IDs is the EDID
is bogus. Avoids accidentally matching a fully zeroed VBT PnP
ID (not that we've ever seen that).

Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_bios.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
index 70da8613c8bf..9b8cc3821892 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.c
+++ b/drivers/gpu/drm/i915/display/intel_bios.c
@@ -740,11 +740,9 @@ static int pnpid_edid_get_panel_type(struct intel_display *display,
 {
 	struct drm_edid_product_id product_id;
 
-	if (!drm_edid)
+	if (drm_edid_get_product_id(drm_edid, &product_id))
 		return -1;
 
-	drm_edid_get_product_id(drm_edid, &product_id);
-
 	return pnpid_get_panel_type(display, &product_id, "EDID");
 }
 
-- 
2.56.1

