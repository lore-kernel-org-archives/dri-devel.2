Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DAE606A327
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+PGaCYU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5697210FBC8;
	Tue,  1 Dec 2026 18:14:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9154D10FBBB;
 Tue,  1 Dec 2026 18:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796148888; x=1827684888;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=QLxHkiUqHU3NRrE2WhNzUWjefYWx3OlrpDdhFLpNLBg=;
 b=l+PGaCYU1ByULWF75V5sqX9RBtn27spi9MFVMpPmlK0TvJnieJSi/VPR
 awgBNCoIG97VGRL62GYpFztlzzw2uqgdRggmnjYsYPAS7nWbeKqmCglIv
 PTEz52hYMG3LZD6q1fliostPORqEzNjKIkWXnm0HykPDJ2RsEzcCO7Lwn
 3LirBhwSzIE+KSo4fsSvRZ42jYz2Cv0QVF3v1oOyLWuMSatNEYqcbtbGO
 FFIlUyYPZuYBYY6WkVaYWFM3z80XZTLwAUy9W8HyQoyJjrQOBSlxB1eGn
 AkZixp/M2R60d2N8w2D0Z0Vls5UtLnCw2DmPnA7WGTBs5pbXl0Fj5EHeH A==;
X-CSE-ConnectionGUID: bf8eoGrPSQ2VTpLuZoVHjw==
X-CSE-MsgGUID: V/jYFSEiSD+XLQc/cYkPDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4951174"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4951174"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 10:14:48 -0800
X-CSE-ConnectionGUID: i5ev0iEaRamGR06QVxrspw==
X-CSE-MsgGUID: /dIfZr0kR8mHoFDpmmdpVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13150416"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.244.250])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 10:14:46 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Subject: [PATCH v2 3/5] drm/edid: Have drm_edid_get_product_id() tell us if it
 found something
Date: Tue,  1 Dec 2026 20:14:24 +0200
Message-ID: <20261201181426.15395-4-ville.syrjala@linux.intel.com>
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

If drm_edid_get_product_id() is used on a NULL or bogus
EDID it will just fill the product ID with zeros. Have
it inform the caller what it did by returning an errno,
just like drm_edid_get_displayid_product_id() does.

Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/drm_edid.c | 17 ++++++++++++-----
 include/drm/drm_edid.h     |  4 ++--
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index 8faec57f70d1..51e855d34adc 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -2780,14 +2780,21 @@ EXPORT_SYMBOL(drm_edid_read);
  * drm_edid_get_product_id - Get the vendor and product identification
  * @drm_edid: EDID
  * @id: Where to place the product id
+ *
+ * Return: Zero on success, or a negative errno code otherwise.
  */
-void drm_edid_get_product_id(const struct drm_edid *drm_edid,
-			     struct drm_edid_product_id *id)
+int drm_edid_get_product_id(const struct drm_edid *drm_edid,
+			    struct drm_edid_product_id *id)
 {
-	if (drm_edid && drm_edid->edid && drm_edid->size >= EDID_LENGTH)
+	if (drm_edid && drm_edid->edid && drm_edid->size >= EDID_LENGTH) {
 		memcpy(id, &drm_edid->edid->product_id, sizeof(*id));
-	else
-		memset(id, 0, sizeof(*id));
+
+		return 0;
+	}
+
+	memset(id, 0, sizeof(*id));
+
+	return -EINVAL;
 }
 EXPORT_SYMBOL(drm_edid_get_product_id);
 
diff --git a/include/drm/drm_edid.h b/include/drm/drm_edid.h
index a4e5366b53ad..b075a8eafd17 100644
--- a/include/drm/drm_edid.h
+++ b/include/drm/drm_edid.h
@@ -490,8 +490,8 @@ int drm_edid_connector_update(struct drm_connector *connector,
 			      const struct drm_edid *edid);
 int drm_edid_connector_add_modes(struct drm_connector *connector);
 bool drm_edid_is_digital(const struct drm_edid *drm_edid);
-void drm_edid_get_product_id(const struct drm_edid *drm_edid,
-			     struct drm_edid_product_id *id);
+int drm_edid_get_product_id(const struct drm_edid *drm_edid,
+			    struct drm_edid_product_id *id);
 int drm_edid_get_displayid_product_id(const struct drm_edid *drm_edid,
 				      struct drm_displayid_product_id *id);
 void drm_edid_print_product_id(struct drm_printer *p,
-- 
2.56.1

