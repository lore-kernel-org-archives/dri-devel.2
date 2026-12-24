Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1718D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ejsU2Uyz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51F4510EA70;
	Thu, 24 Dec 2026 03:26:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E756B10E706;
 Thu, 24 Dec 2026 03:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798082780; x=1829618780;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=v/U1NuRa8ASe6i+AUJYK1F0bFUJXnYOeMaFhcGCyOEU=;
 b=ejsU2UyzqJNOls29n+W0yK49TL32IMGEwkmYcLGq5RiawPuszQNSL5GE
 BteM/yl87w8Cc/g8TxKPXM5BXdHFhYc+I4KMEIgfMzxn6z9Eri5ngFh3g
 Ejw7pIBKcJLcFIbc5T00XtHA9U7qfPdteAfcCSL+Ui3bX/i8kVedVZoHa
 EXisXi+ZISFpmsDm3N3EqTenoNSxHlWPGwT5Up96Zz1trnGdqyQ13htMY
 v5En2l9O1ZSZA5fBK2Xmmcc0HkUt+egGuVVFFiOpPkiCYxbIwG1y/68sN
 dWDBCB+7DLpN6TA8u8WiXF9xIjYOw4C0fZz7rPCbpt9lZdcQ0V7ozPtaG g==;
X-CSE-ConnectionGUID: GrbNwbRJR/euTnrXwDVZ7Q==
X-CSE-MsgGUID: dJg4wKA6QwixG/THzTtGtw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7238598"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7238598"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:26:19 -0800
X-CSE-ConnectionGUID: jeWpvsDRSEmpXiHB3M9tyQ==
X-CSE-MsgGUID: kcteakFCSX6tjwoDV9cZ2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19719091"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa001.jf.intel.com with ESMTP; 23 Dec 2026 19:26:16 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 08:51:01 +0530
Subject: [PATCH v3 5/5] drm/i915/dp: Don't use UHBR13.5 across a Type-C
 link reset to TBT-alt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-uhbr13-v3-5-8b24f26b0992@intel.com>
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

When the DP-alt sink of a Type-C port is disconnected while the link is
in use, the link is reset by a modeset which reconnects the port in
TBT-alt mode. The port is still in DP-alt mode during the atomic check of
that modeset, and the common link rates, cached on the last sink connect,
can contain UHBR13.5. As there is no TBT clock for UHBR13.5, picking it
ends up in intel_mtl_tbt_clock_select() with an unsupported rate.

Treat a pending link reset like the TBT-alt mode when filtering UHBR13.5,
failing closed, and recompute the common link params before committing
the reset, so that the atomic check can't pick a rate the new mode
doesn't support.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 10 ++++++++++
 drivers/gpu/drm/i915/display/intel_dp.h |  1 +
 drivers/gpu/drm/i915/display/intel_tc.c | 17 ++++++++++++++++-
 3 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index ffcb265403178ce717bef065ef09dede2a9b69fc..62d8f976e8ddab109a450ba4a87ab6f44ccdac9d 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -5182,6 +5182,16 @@ intel_dp_has_sink_count(struct intel_dp *intel_dp)
 					  &intel_dp->desc);
 }
 
+/*
+ * Recompute the common link params, to be called with the connection mutex
+ * held after a change which affects the allowed rates, without a sink
+ * (re)connect, e.g. a TypeC port link reset.
+ */
+void intel_dp_update_common_link_params(struct intel_dp *intel_dp)
+{
+	intel_dp_set_common_link_params(intel_dp);
+}
+
 void intel_dp_update_sink_caps(struct intel_dp *intel_dp)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index a248b0f69789e8a63c6eff1a3fd30e05a181d779..5e458c427e6f3151c5e2d3c7516ada0cba1bdf4f 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -114,6 +114,7 @@ int intel_dp_rate_index(const int *rates, int len, int rate);
 bool intel_dp_vbt_rate_allowed(struct intel_dp *intel_dp, int rate);
 void intel_dp_update_sink_caps(struct intel_dp *intel_dp);
 void intel_dp_reset_link_params(struct intel_dp *intel_dp);
+void intel_dp_update_common_link_params(struct intel_dp *intel_dp);
 
 void intel_dp_compute_rate(struct intel_dp *intel_dp, int port_clock,
 			   u8 *link_bw, u8 *rate_select);
diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index 9164e01f56f1022f8f59af905c5009736208825a..5c34dcda11d12defada02aa042841eda68c0919e 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -58,6 +58,7 @@ struct intel_tc_port {
 	struct delayed_work disconnect_phy_work;
 	struct delayed_work link_reset_work;
 	int link_refcount;
+	bool link_reset_pending;
 	bool legacy_port:1;
 	const char *port_name;
 	enum tc_port_mode mode;
@@ -430,7 +431,8 @@ int intel_tc_port_max_lane_count(struct intel_digital_port *dig_port)
  * UHBR13.5 can be used in DP-alt mode only if the cable supports it, and there
  * is no TBT clock for it. Check the mode and the cable together, reading the
  * cable capability on demand as it can change without a mode change, failing
- * closed unless the port is connected in a mode supporting it.
+ * closed unless the port is connected in a mode supporting it. A pending link
+ * reset reconnects the port in TBT-alt mode, while it's still in DP-alt mode.
  */
 bool intel_tc_port_uhbr13_5_allowed(struct intel_digital_port *dig_port)
 {
@@ -440,6 +442,9 @@ bool intel_tc_port_uhbr13_5_allowed(struct intel_digital_port *dig_port)
 	if (!intel_encoder_is_tc(&dig_port->base))
 		return true;
 
+	if (READ_ONCE(tc->link_reset_pending))
+		return false;
+
 	mutex_lock(&tc->lock);
 	allowed = tc->mode == TC_PORT_LEGACY ||
 		  (tc->mode == TC_PORT_DP_ALT && get_cable_uhbr13_5(tc));
@@ -1879,6 +1884,12 @@ static int reset_link_commit(struct intel_tc_port *tc,
 	if (!__intel_tc_port_link_needs_reset(tc))
 		return 0;
 
+	/*
+	 * Update the link params for the mode the port is going to be in, so
+	 * that the atomic check can't pick a rate the new mode doesn't support.
+	 */
+	intel_dp_update_common_link_params(intel_dp);
+
 	return drm_atomic_commit(&state->base);
 }
 
@@ -1897,9 +1908,13 @@ static int reset_link(struct intel_tc_port *tc)
 	state = to_intel_atomic_state(_state);
 	state->internal = true;
 
+	WRITE_ONCE(tc->link_reset_pending, true);
+
 	intel_modeset_lock_ctx_retry(&ctx, state, 0, ret)
 		ret = reset_link_commit(tc, state, &ctx);
 
+	WRITE_ONCE(tc->link_reset_pending, false);
+
 	drm_atomic_commit_put(&state->base);
 
 	return ret;

-- 
2.25.1

