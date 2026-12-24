Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173F8606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EqzYm3/m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9A9D10E929;
	Thu, 24 Dec 2026 03:26:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B039210E53B;
 Thu, 24 Dec 2026 03:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798082774; x=1829618774;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=O42uctvVhOgmOzqbrPz6iN3vE+73tOdvHb9De5lSDmM=;
 b=EqzYm3/mG9XnCUaX+6+a1R7/O9oclJGJ5mffzzVtuk8FXOgf/H0QOKlW
 I8D4QQ6q+xM7kztvQSx4TCjGjl8PNn6v2RWm9Xsy/MU95HVFo0aZUzooQ
 sNs3kvJXHSg1QI4Eg5lsG6A8VFTfgieG5f5cA40CppnHiupdKau7MLrF8
 5XZZ2Q87iPU3DO/n6GFvZbLqnapwmptZ4qMWrWcSwyHdETYlG3Hz4NAuq
 Ov/O8bmwxqfpTEl8ZYKCVRehHn+J5ZN0EWkF21oTI9vdDJXTUR6wqKOH7
 o3SKBCWcxUpyLUF61QYhKQHwaeS4YWX1t/eLmddwsIUXDosvu8wSj6tKm A==;
X-CSE-ConnectionGUID: UHRhik0JRRGhN2xCa+6j3Q==
X-CSE-MsgGUID: 9w2zBJrpTVGb3RLFo8m3IA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7238590"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7238590"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:26:13 -0800
X-CSE-ConnectionGUID: QwZDS5ZoR+qnEO3HqCKwCQ==
X-CSE-MsgGUID: ti0mDlspTbKRWcTTUYagvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19719075"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa001.jf.intel.com with ESMTP; 23 Dec 2026 19:26:10 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 08:50:58 +0530
Subject: [PATCH v3 2/5] drm/i915/dp: Filter UHBR13.5 on Type-C ports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-uhbr13-v3-2-8b24f26b0992@intel.com>
References: <20261224-uhbr13-v3-0-8b24f26b0992@intel.com>
In-Reply-To: <20261224-uhbr13-v3-0-8b24f26b0992@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Cc: Uma Shankar <uma.shankar@intel.com>, suraj.kandpal@intel.com, 
 Arun R Murthy <arun.r.murthy@intel.com>
X-Mailer: b4 0.15-dev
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UHBR13.5 needs extra care on Type-C ports:

- There is no TBT clock for UHBR13.5 in the DDI clock select field, only
  UHBR10 (312.5 MHz) and UHBR20 (625 MHz), so UHBR13.5 can't be used while
  the port is in TBT-alt mode.
- In DP-alt mode the cable has to report UHBR13.5 support in
  TCSS_DDI_STATUS "Cable UHBR135" (bit 29). Read it when the port is
  connected and don't use UHBR13.5 if the cable doesn't support it.

v2: Check bit29 for cable UHBR13.5 support (Suraj)
v3: Check the mode and the cable together under tc->lock and fail closed
    when the port isn't connected, read the cable capability on demand
    instead of caching it, as it isn't refreshed on a cable swap (Sashiko)

Bspec: 69594
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display_regs.h |  1 +
 drivers/gpu/drm/i915/display/intel_dp.c           | 14 ++++++--
 drivers/gpu/drm/i915/display/intel_tc.c           | 40 +++++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_tc.h           |  1 +
 4 files changed, 54 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_regs.h b/drivers/gpu/drm/i915/display/intel_display_regs.h
index 679ec7bb595a465a89ca3fd1354a4cd8e36deaea..c13c9a259ef47c5468d5b8a9b7b3b2360e1427ea 100644
--- a/drivers/gpu/drm/i915/display/intel_display_regs.h
+++ b/drivers/gpu/drm/i915/display/intel_display_regs.h
@@ -3248,6 +3248,7 @@ enum skl_power_gate {
 #define TCSS_DDI_STATUS(tc)			_MMIO(_PICK_EVEN(tc, \
 								 _TCSS_DDI_STATUS_1, \
 								 _TCSS_DDI_STATUS_2))
+#define  TCSS_DDI_STATUS_CABLE_UHBR13_5		REG_BIT(29)
 #define  TCSS_DDI_STATUS_PIN_ASSIGNMENT_MASK	REG_GENMASK(28, 25)
 /* See enum intel_tc_pin_assignment for the pin assignment field values. */
 #define  TCSS_DDI_STATUS_READY			REG_BIT(2)
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 390eb2c8237d51131eef07c4a0457c8d4f13fb46..58ff43435cf29aade12a41c7dd567cdbf19d8367 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -643,6 +643,15 @@ bool intel_dp_vbt_rate_allowed(struct intel_dp *intel_dp, int rate)
 	return !intel_bios_encoder_reject_dp_rate(encoder->devdata, rate);
 }
 
+static bool intel_dp_source_rate_allowed(struct intel_dp *intel_dp, int rate)
+{
+	if (rate != 1350000)
+		return true;
+
+	/* UHBR13.5 depends on the TypeC mode and on the cable */
+	return intel_tc_port_uhbr13_5_allowed(dp_to_dig_port(intel_dp));
+}
+
 static int intersect_rates(struct intel_dp *intel_dp,
 			   const int *source_rates, int source_len,
 			   const int *sink_rates, int sink_len,
@@ -652,8 +661,9 @@ static int intersect_rates(struct intel_dp *intel_dp,
 
 	while (i < source_len && j < sink_len) {
 		if (source_rates[i] == sink_rates[j]) {
-			if (!apply_vbt_override ||
-			    intel_dp_vbt_rate_allowed(intel_dp, source_rates[i])) {
+			if (intel_dp_source_rate_allowed(intel_dp, source_rates[i]) &&
+			    (!apply_vbt_override ||
+			     intel_dp_vbt_rate_allowed(intel_dp, source_rates[i]))) {
 				if (WARN_ON(k >= DP_MAX_SUPPORTED_RATES))
 					return k;
 				common_rates[k] = source_rates[i];
diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index 63191cae6fff4b35ba5afe50d89a32ad04ddd75c..9164e01f56f1022f8f59af905c5009736208825a 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -392,6 +392,24 @@ static int get_max_lane_count(struct intel_tc_port *tc)
 	return icl_get_max_lane_count(tc);
 }
 
+static bool get_cable_uhbr13_5(struct intel_tc_port *tc)
+{
+	struct intel_display *display = to_intel_display(tc->dig_port);
+	enum tc_port tc_port = intel_encoder_to_tc(&tc->dig_port->base);
+	u32 val;
+
+	if (DISPLAY_VER(display) < 35 || tc->mode != TC_PORT_DP_ALT)
+		return false;
+
+	with_intel_display_power(display, POWER_DOMAIN_DISPLAY_CORE)
+		val = intel_de_read(display, TCSS_DDI_STATUS(tc_port));
+
+	drm_WARN_ON(display->drm, val == 0xffffffff);
+	assert_tc_cold_blocked(tc);
+
+	return val != 0xffffffff && (val & TCSS_DDI_STATUS_CABLE_UHBR13_5);
+}
+
 static void read_pin_configuration(struct intel_tc_port *tc)
 {
 	tc->pin_assignment = get_pin_assignment(tc);
@@ -408,6 +426,28 @@ int intel_tc_port_max_lane_count(struct intel_digital_port *dig_port)
 	return tc->max_lane_count;
 }
 
+/*
+ * UHBR13.5 can be used in DP-alt mode only if the cable supports it, and there
+ * is no TBT clock for it. Check the mode and the cable together, reading the
+ * cable capability on demand as it can change without a mode change, failing
+ * closed unless the port is connected in a mode supporting it.
+ */
+bool intel_tc_port_uhbr13_5_allowed(struct intel_digital_port *dig_port)
+{
+	struct intel_tc_port *tc = to_tc_port(dig_port);
+	bool allowed;
+
+	if (!intel_encoder_is_tc(&dig_port->base))
+		return true;
+
+	mutex_lock(&tc->lock);
+	allowed = tc->mode == TC_PORT_LEGACY ||
+		  (tc->mode == TC_PORT_DP_ALT && get_cable_uhbr13_5(tc));
+	mutex_unlock(&tc->lock);
+
+	return allowed;
+}
+
 enum intel_tc_pin_assignment
 intel_tc_port_get_pin_assignment(struct intel_digital_port *dig_port)
 {
diff --git a/drivers/gpu/drm/i915/display/intel_tc.h b/drivers/gpu/drm/i915/display/intel_tc.h
index dcf2e2013eb259b6ade4b689ff7f665c723a1025..a5dc6d9b530c21a204cd16f38678b12f4c081204 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.h
+++ b/drivers/gpu/drm/i915/display/intel_tc.h
@@ -87,6 +87,7 @@ bool intel_tc_port_link_in_tbt_alt_mode(struct intel_digital_port *dig_port);
 bool intel_tc_port_in_dp_alt_mode(struct intel_digital_port *dig_port);
 bool intel_tc_port_in_legacy_mode(struct intel_digital_port *dig_port);
 bool intel_tc_port_handles_hpd_glitches(struct intel_digital_port *dig_port);
+bool intel_tc_port_uhbr13_5_allowed(struct intel_digital_port *dig_port);
 
 bool intel_tc_port_connected(struct intel_encoder *encoder);
 

-- 
2.25.1

