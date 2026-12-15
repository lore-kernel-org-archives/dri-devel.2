Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867BE606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JbR1H5LK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF99110FFDF;
	Tue, 15 Dec 2026 14:59:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAE7210FFD4;
 Tue, 15 Dec 2026 14:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346743; x=1828882743;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Z1e8vGF8uGpzIKfFq2d+xBh6r6KX+Ro5N+xCt1MQPW4=;
 b=JbR1H5LKumgMzUlObuuYiYeEvKVjpw5lq7s/oUdMvP/fzu2pU2t2bXCp
 rqqMTTEtT442Z+bc+30B3r5yXPlKgHpJ83w8uN5hydrCyE7JgmgKLUinM
 wJuYqq0vnO0RZ5i5TFqg46DaORNwJLQOMhtBfCdglhnGcQW2re+8gLVhY
 xLGGBRKmVqswNM5umcfe0vElny7X8ex9XKtILwv46K36LArrexGGEk2tQ
 H6gQ1qGxMK18JWOUnUPImmp6lkSD+Zzh+pds7tKmFA1Hp9prFya9CEMuI
 z0yr0P/8z9EDYM0a3rTM+OU7B/m3j3d5llDpFaKU87/HCu6zM558LppaU Q==;
X-CSE-ConnectionGUID: uZqeLetrQki1wemzsxlQuQ==
X-CSE-MsgGUID: vT4vATdwQE+w4tqxYMO83w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283179"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283179"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:59:02 -0800
X-CSE-ConnectionGUID: Sl/MZzEPQ/qMPQNAhLBIWg==
X-CSE-MsgGUID: lrsUTU98SoG3JYIPUCGmzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282135"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:59:01 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v1 07/11] drm/colorop: Add a ranged MULTIPLIER init
Date: Tue, 15 Dec 2026 20:05:54 +0530
Message-ID: <20261215143558.3437547-8-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MULTIPLIER property currently accepts the whole u64 range. Hardware
that can only apply a limited multiplier has no way to advertise that.

Add drm_plane_colorop_mult_range_init() which takes the minimum and
maximum value of the property and rewrite drm_plane_colorop_mult_init()
as a wrapper that keeps the existing full range. Also document in the
uapi that drivers may restrict the range of the MULTIPLIER property.

The property default is the minimum of the range. Take the initial
colorop state from the property default, so that a reset, for example
from drm_mode_config_reset(), leaves the multiplier inside the
advertised range.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/drm_colorop.c | 44 ++++++++++++++++++++++++++++++-----
 include/drm/drm_colorop.h     |  4 ++++
 include/uapi/drm/drm_mode.h   |  3 ++-
 3 files changed, 44 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/drm_colorop.c b/drivers/gpu/drm/drm_colorop.c
index c0389465bc84..3b9be2852b06 100644
--- a/drivers/gpu/drm/drm_colorop.c
+++ b/drivers/gpu/drm/drm_colorop.c
@@ -406,37 +406,62 @@ int drm_plane_colorop_ctm_3x3_init(struct drm_device *dev, struct drm_colorop *c
 EXPORT_SYMBOL(drm_plane_colorop_ctm_3x3_init);
 
 /**
- * drm_plane_colorop_mult_init - Initialize a DRM_COLOROP_MULTIPLIER
+ * drm_plane_colorop_mult_range_init - Initialize a DRM_COLOROP_MULTIPLIER
+ * with a restricted range
  *
  * @dev: DRM device
  * @colorop: The drm_colorop object to initialize
  * @plane: The associated drm_plane
  * @funcs: control functions for the new colorop
+ * @min: minimum value of the MULTIPLIER property, in S31.32
+ * @max: maximum value of the MULTIPLIER property, in S31.32
  * @flags: bitmask of misc, see DRM_COLOROP_FLAG_* defines.
  * @return zero on success, -E value on failure
  */
-int drm_plane_colorop_mult_init(struct drm_device *dev, struct drm_colorop *colorop,
-				struct drm_plane *plane, const struct drm_colorop_funcs *funcs,
-				uint32_t flags)
+int drm_plane_colorop_mult_range_init(struct drm_device *dev, struct drm_colorop *colorop,
+				      struct drm_plane *plane,
+				      const struct drm_colorop_funcs *funcs,
+				      u64 min, u64 max, uint32_t flags)
 {
 	struct drm_property *prop;
 	int ret;
 
+	if (min > max)
+		return -EINVAL;
+
 	ret = drm_plane_colorop_init(dev, colorop, plane, funcs, DRM_COLOROP_MULTIPLIER, flags);
 	if (ret)
 		return ret;
 
-	prop = drm_property_create_range(dev, DRM_MODE_PROP_ATOMIC, "MULTIPLIER", 0, U64_MAX);
+	prop = drm_property_create_range(dev, DRM_MODE_PROP_ATOMIC, "MULTIPLIER", min, max);
 	if (!prop)
 		return -ENOMEM;
 
 	colorop->multiplier_property = prop;
-	drm_object_attach_property(&colorop->base, colorop->multiplier_property, 0);
+	drm_object_attach_property(&colorop->base, colorop->multiplier_property, min);
 
 	drm_colorop_reset(colorop);
 
 	return 0;
 }
+EXPORT_SYMBOL(drm_plane_colorop_mult_range_init);
+
+/**
+ * drm_plane_colorop_mult_init - Initialize a DRM_COLOROP_MULTIPLIER
+ *
+ * @dev: DRM device
+ * @colorop: The drm_colorop object to initialize
+ * @plane: The associated drm_plane
+ * @funcs: control functions for the new colorop
+ * @flags: bitmask of misc, see DRM_COLOROP_FLAG_* defines.
+ * @return zero on success, -E value on failure
+ */
+int drm_plane_colorop_mult_init(struct drm_device *dev, struct drm_colorop *colorop,
+				struct drm_plane *plane, const struct drm_colorop_funcs *funcs,
+				uint32_t flags)
+{
+	return drm_plane_colorop_mult_range_init(dev, colorop, plane, funcs, 0, U64_MAX, flags);
+}
 EXPORT_SYMBOL(drm_plane_colorop_mult_init);
 
 int drm_plane_colorop_3dlut_init(struct drm_device *dev, struct drm_colorop *colorop,
@@ -645,6 +670,13 @@ static void __drm_colorop_state_init(struct drm_colorop_state *colorop_state,
 							   &val))
 			colorop_state->fixed_matrix_type = val;
 	}
+
+	if (colorop->multiplier_property) {
+		if (!drm_object_property_get_default_value(&colorop->base,
+							   colorop->multiplier_property,
+							   &val))
+			colorop_state->multiplier = val;
+	}
 }
 
 /**
diff --git a/include/drm/drm_colorop.h b/include/drm/drm_colorop.h
index e0e9bfe29d84..a09096cfb97b 100644
--- a/include/drm/drm_colorop.h
+++ b/include/drm/drm_colorop.h
@@ -539,6 +539,10 @@ int drm_plane_colorop_ctm_3x4_init(struct drm_device *dev, struct drm_colorop *c
 int drm_plane_colorop_ctm_3x3_init(struct drm_device *dev, struct drm_colorop *colorop,
 				   struct drm_plane *plane, const struct drm_colorop_funcs *funcs,
 				   uint32_t flags);
+int drm_plane_colorop_mult_range_init(struct drm_device *dev, struct drm_colorop *colorop,
+				      struct drm_plane *plane,
+				      const struct drm_colorop_funcs *funcs,
+				      u64 min, u64 max, uint32_t flags);
 int drm_plane_colorop_mult_init(struct drm_device *dev, struct drm_colorop *colorop,
 				struct drm_plane *plane, const struct drm_colorop_funcs *funcs,
 				uint32_t flags);
diff --git a/include/uapi/drm/drm_mode.h b/include/uapi/drm/drm_mode.h
index bb99df650783..79a5673ffa2b 100644
--- a/include/uapi/drm/drm_mode.h
+++ b/include/uapi/drm/drm_mode.h
@@ -930,7 +930,8 @@ enum drm_colorop_type {
 	 *
 	 * A simple multiplier, applied to all color values. The
 	 * multiplier is specified as a S31.32 via the MULTIPLIER
-	 * property.
+	 * property. Drivers may restrict the range of accepted values,
+	 * the valid range is advertised by the MULTIPLIER property.
 	 */
 	DRM_COLOROP_MULTIPLIER,
 
-- 
2.50.1

