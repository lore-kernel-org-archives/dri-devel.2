Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F4F606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NOn7ecH+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D171610E6D7;
	Wed, 23 Dec 2026 04:17:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D0F610E50B;
 Wed, 23 Dec 2026 04:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797999442; x=1829535442;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=HTnLoTctJlv3wMKsjSTJnA2oPWbjzJ1WJbMHE9SC/9k=;
 b=NOn7ecH+FrZ4X995CRSIq+QbQOvSyP0bn/7dXF3EKiWhAP6T935+TeEN
 pc+lx7zX9MkhSqpnUGlTAAqPlaqIWxLClG71zRR/G9ORVuWH9WSUSEtkm
 KglQQXpB8j4aXMhCPGegH8kL5ehRTlngicH+MRL5vRIqjExNSrNJlGVID
 1i4BvEqS7Q3+kORyYYt6XmXQPFdn4YeNiBzFIin1TL66JZ7h9fSi4q+kU
 H6SkHauQfLyvQOyfc5yXoBbIH1XJhlQtNZI0CzHsXjFOevkR4RgH+jNAX
 LrdowPLUO7MAvHiZBc3QfPnlo4PBOUEsGH0sfz+cVPDAd8Sw5EWUfNEDw Q==;
X-CSE-ConnectionGUID: YHsIo3ybSoK8plBjy7O6Gw==
X-CSE-MsgGUID: OO1wtKdzRqeXCpPBapMNFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7039259"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7039259"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 20:17:20 -0800
X-CSE-ConnectionGUID: 50MH33DITMmzs0rDwqfZaw==
X-CSE-MsgGUID: BDEYUAkTQ/C8RfpyxFLjtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19448782"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 20:17:18 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Wed, 23 Dec 2026 09:41:51 +0530
Subject: [PATCH v2 2/3] drm/i915/dp: Filter UHBR13.5 on Type-C ports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-uhbr13-v2-2-b75b5c02e0bf@intel.com>
References: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
In-Reply-To: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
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

Filter UHBR13.5 out when intersecting the source and sink rates. No
source rate list includes UHBR13.5 for these ports yet, so this has no
effect until UHBR13.5 gets added to the source rates.

Bspec: 69594
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display_regs.h |  1 +
 drivers/gpu/drm/i915/display/intel_dp.c           | 34 +++++++++++++++++++----
 drivers/gpu/drm/i915/display/intel_tc.c           | 27 ++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_tc.h           |  1 +
 4 files changed, 57 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_regs.h b/drivers/gpu/drm/i915/display/intel_display_regs.h
index f213bdffcc8d71ec94efef215068bc4cebc49cca..5006288fbc8855c0d76754ff1315f3cf5e37e8ed 100644
--- a/drivers/gpu/drm/i915/display/intel_display_regs.h
+++ b/drivers/gpu/drm/i915/display/intel_display_regs.h
@@ -3242,6 +3242,7 @@ enum skl_power_gate {
 #define TCSS_DDI_STATUS(tc)			_MMIO(_PICK_EVEN(tc, \
 								 _TCSS_DDI_STATUS_1, \
 								 _TCSS_DDI_STATUS_2))
+#define  TCSS_DDI_STATUS_CABLE_UHBR13_5		REG_BIT(29)
 #define  TCSS_DDI_STATUS_PIN_ASSIGNMENT_MASK	REG_GENMASK(28, 25)
 /* See enum intel_tc_pin_assignment for the pin assignment field values. */
 #define  TCSS_DDI_STATUS_READY			REG_BIT(2)
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index d7a7435866a82bfb6c655907c523acaff3bf8bc3..e144b567e6af0648f3c7ae2528fa7a44d34655ed 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -651,7 +651,27 @@ intel_dp_set_source_rates(struct intel_dp *intel_dp)
 	intel_dp->num_source_rates = size;
 }
 
-static int intersect_rates(const int *source_rates, int source_len,
+static bool intel_dp_source_rate_allowed(struct intel_dp *intel_dp, int rate)
+{
+	struct intel_digital_port *dig_port = dp_to_dig_port(intel_dp);
+
+	if (rate != 1350000)
+		return true;
+
+	/* There is no TBT PLL clock for UHBR13.5, only for UHBR10 and UHBR20 */
+	if (intel_tc_port_in_tbt_alt_mode(dig_port))
+		return false;
+
+	/* The cable has to report UHBR13.5 support for DP-alt mode */
+	if (intel_tc_port_in_dp_alt_mode(dig_port) &&
+	    !intel_tc_port_cable_supports_uhbr13_5(dig_port))
+		return false;
+
+	return true;
+}
+
+static int intersect_rates(struct intel_dp *intel_dp,
+			   const int *source_rates, int source_len,
 			   const int *sink_rates, int sink_len,
 			   int *common_rates)
 {
@@ -659,10 +679,12 @@ static int intersect_rates(const int *source_rates, int source_len,
 
 	while (i < source_len && j < sink_len) {
 		if (source_rates[i] == sink_rates[j]) {
-			if (WARN_ON(k >= DP_MAX_SUPPORTED_RATES))
-				return k;
-			common_rates[k] = source_rates[i];
-			++k;
+			if (intel_dp_source_rate_allowed(intel_dp, source_rates[i])) {
+				if (WARN_ON(k >= DP_MAX_SUPPORTED_RATES))
+					return k;
+				common_rates[k] = source_rates[i];
+				++k;
+			}
 			++i;
 			++j;
 		} else if (source_rates[i] < sink_rates[j]) {
@@ -695,7 +717,7 @@ static void intel_dp_get_common_rates(struct intel_dp *intel_dp,
 	drm_WARN_ON(display->drm,
 		    !intel_dp->num_source_rates || !intel_dp->num_sink_rates);
 
-	*num_common_rates = intersect_rates(intel_dp->source_rates,
+	*num_common_rates = intersect_rates(intel_dp, intel_dp->source_rates,
 					    intel_dp->num_source_rates,
 					    intel_dp->sink_rates,
 					    intel_dp->num_sink_rates,
diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index f878494bcb388004b4458d9aca4ffadb379d18ce..921806ebde20781c2ab03facce8d05f4da87e5dd 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -65,6 +65,7 @@ struct intel_tc_port {
 	enum intel_tc_pin_assignment pin_assignment;
 	u8 phy_fia_idx;
 	u8 max_lane_count;
+	bool cable_uhbr13_5:1;
 };
 
 static enum intel_display_power_domain
@@ -391,10 +392,29 @@ static int get_max_lane_count(struct intel_tc_port *tc)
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
 	tc->max_lane_count = get_max_lane_count(tc);
+	tc->cable_uhbr13_5 = get_cable_uhbr13_5(tc);
 }
 
 int intel_tc_port_max_lane_count(struct intel_digital_port *dig_port)
@@ -407,6 +427,13 @@ int intel_tc_port_max_lane_count(struct intel_digital_port *dig_port)
 	return tc->max_lane_count;
 }
 
+bool intel_tc_port_cable_supports_uhbr13_5(struct intel_digital_port *dig_port)
+{
+	struct intel_tc_port *tc = to_tc_port(dig_port);
+
+	return intel_encoder_is_tc(&dig_port->base) && tc->cable_uhbr13_5;
+}
+
 enum intel_tc_pin_assignment
 intel_tc_port_get_pin_assignment(struct intel_digital_port *dig_port)
 {
diff --git a/drivers/gpu/drm/i915/display/intel_tc.h b/drivers/gpu/drm/i915/display/intel_tc.h
index 6719aea5bd5824b40b7114d301224ecec485bc0e..5d3f35f977d6848121110df3bab5edd3e9977ed5 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.h
+++ b/drivers/gpu/drm/i915/display/intel_tc.h
@@ -86,6 +86,7 @@ bool intel_tc_port_in_tbt_alt_mode(struct intel_digital_port *dig_port);
 bool intel_tc_port_in_dp_alt_mode(struct intel_digital_port *dig_port);
 bool intel_tc_port_in_legacy_mode(struct intel_digital_port *dig_port);
 bool intel_tc_port_handles_hpd_glitches(struct intel_digital_port *dig_port);
+bool intel_tc_port_cable_supports_uhbr13_5(struct intel_digital_port *dig_port);
 
 bool intel_tc_port_connected(struct intel_encoder *encoder);
 

-- 
2.25.1

