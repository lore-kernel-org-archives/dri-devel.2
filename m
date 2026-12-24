Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9399B606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kggt75oe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB2DF10E811;
	Thu, 24 Dec 2026 03:26:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4790C10E4BA;
 Thu, 24 Dec 2026 03:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798082773; x=1829618773;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=OwT1UAK6ocC2C9HOg0LZpqje5l6+7QFq0Azr0vjJJAU=;
 b=kggt75oewcNGONeXfdvHKH2or6dwVrLFzkEFn4HUxjZuN+cUm7GZgeRm
 ijRqOQm4wHEufqRVaAzxD9L2o2UvwZkB2vY2YNLoxFLfQv06zm0nq5t7j
 CkVP8MOmYsZROe8BPn6onvsInim/tzE/TMzk2aG42L3qwCixlhRRdsVSq
 3LFmYCodXcXr08RjJaNCTVFWB/uBdgmICHlxfAGv6S92QI5MAqHnKoIv7
 QlT9eR+p4FvZ9L5X1kF+YwH7J0gDnJda5Ed2p891ftIxRvwdwEphGLLbJ
 zWjKKPkFzW/4Gw2psGU6wFxrQtXgMLUxt2zqMRqfloDHLNSt3btblbvAo w==;
X-CSE-ConnectionGUID: IikdWnOCSVqhGTBKnV/Nrw==
X-CSE-MsgGUID: TbxhZx6CSnqea/2N8I8eNA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7238589"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7238589"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:26:13 -0800
X-CSE-ConnectionGUID: gdpXbculQWCxL5Yu1QYKBw==
X-CSE-MsgGUID: h46gDmlsRN+6yJyuVGbggA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19719072"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa001.jf.intel.com with ESMTP; 23 Dec 2026 19:26:08 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 08:50:57 +0530
Subject: [PATCH v3 1/5] drm/i915/dp: Apply the VBT data rate override to
 all DP ports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-uhbr13-v3-1-8b24f26b0992@intel.com>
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

VBT 263+ has a per port data rate override mask in the child device
config. A set bit masks the corresponding link rate, so that it isn't
used on the port. So far only eDP honoured it, by filtering them.
The mask describes what the source may use on the port, so apply it to
the common rates instead of filtering the sink rates.
Renamed the helpers accordingly.

v3: Mask the source rates with the override instead of filtering the sink
    rates, which the eDP rate select method indexes into (Sashiko)
    Also honour it for the inherited link rate and the force link rate
    debugfs, and ignore it if it would mask all the common rates
    (Sashiko)

Bspec: 20124
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_bios.c         |  4 +-
 drivers/gpu/drm/i915/display/intel_bios.h         |  4 +-
 drivers/gpu/drm/i915/display/intel_dp.c           | 64 +++++++++++++----------
 drivers/gpu/drm/i915/display/intel_dp.h           |  1 +
 drivers/gpu/drm/i915/display/intel_dp_link_caps.c |  9 +++-
 5 files changed, 48 insertions(+), 34 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
index bcb379ec097af9a590a69c4cde457964caca3607..2fd24d4067f86590343713e192fe38ce2880497d 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.c
+++ b/drivers/gpu/drm/i915/display/intel_bios.c
@@ -2622,8 +2622,8 @@ int intel_bios_dp_max_lane_count(const struct intel_bios_encoder_data *devdata)
 }
 
 bool
-intel_bios_encoder_reject_edp_rate(const struct intel_bios_encoder_data *devdata,
-				   int rate)
+intel_bios_encoder_reject_dp_rate(const struct intel_bios_encoder_data *devdata,
+				  int rate)
 {
 	if (!devdata || devdata->display->vbt.version < 263)
 		return false;
diff --git a/drivers/gpu/drm/i915/display/intel_bios.h b/drivers/gpu/drm/i915/display/intel_bios.h
index 196b8b3f434f54c7db4bcc3bfc721d2d9c1de530..0942c2d07e311239d5da79d800a15cdeda48f1b8 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.h
+++ b/drivers/gpu/drm/i915/display/intel_bios.h
@@ -101,8 +101,8 @@ bool intel_bios_encoder_is_lspcon(const struct intel_bios_encoder_data *devdata)
 bool intel_bios_encoder_lane_reversal(const struct intel_bios_encoder_data *devdata);
 bool intel_bios_encoder_hpd_invert(const struct intel_bios_encoder_data *devdata);
 enum port intel_bios_encoder_port(const struct intel_bios_encoder_data *devdata);
-bool intel_bios_encoder_reject_edp_rate(const struct intel_bios_encoder_data *devdata,
-					int rate);
+bool intel_bios_encoder_reject_dp_rate(const struct intel_bios_encoder_data *devdata,
+				       int rate);
 enum aux_ch intel_bios_dp_aux_ch(const struct intel_bios_encoder_data *devdata);
 int intel_bios_dp_boost_level(const struct intel_bios_encoder_data *devdata);
 int intel_bios_dp_max_lane_count(const struct intel_bios_encoder_data *devdata);
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index a4c70a8133df931e427a44c484b445b223adb970..390eb2c8237d51131eef07c4a0457c8d4f13fb46 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -630,18 +630,35 @@ void intel_dp_set_source_rates(struct intel_dp *intel_dp)
 	intel_dp->num_source_rates = size;
 }
 
-static int intersect_rates(const int *source_rates, int source_len,
+/*
+ * The VBT data rate override masks the link rates the source may use on
+ * this port, e.g. because of a retimer that can't do the rate. Don't
+ * filter the sink rates instead, as the eDP rate select method indexes
+ * into the sink rate table.
+ */
+bool intel_dp_vbt_rate_allowed(struct intel_dp *intel_dp, int rate)
+{
+	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
+
+	return !intel_bios_encoder_reject_dp_rate(encoder->devdata, rate);
+}
+
+static int intersect_rates(struct intel_dp *intel_dp,
+			   const int *source_rates, int source_len,
 			   const int *sink_rates, int sink_len,
-			   int *common_rates)
+			   int *common_rates, bool apply_vbt_override)
 {
 	int i = 0, j = 0, k = 0;
 
 	while (i < source_len && j < sink_len) {
 		if (source_rates[i] == sink_rates[j]) {
-			if (WARN_ON(k >= DP_MAX_SUPPORTED_RATES))
-				return k;
-			common_rates[k] = source_rates[i];
-			++k;
+			if (!apply_vbt_override ||
+			    intel_dp_vbt_rate_allowed(intel_dp, source_rates[i])) {
+				if (WARN_ON(k >= DP_MAX_SUPPORTED_RATES))
+					return k;
+				common_rates[k] = source_rates[i];
+				++k;
+			}
 			++i;
 			++j;
 		} else if (source_rates[i] < sink_rates[j]) {
@@ -674,11 +691,20 @@ static void intel_dp_get_common_rates(struct intel_dp *intel_dp,
 	drm_WARN_ON(display->drm,
 		    !intel_dp->num_source_rates || !intel_dp->num_sink_rates);
 
-	*num_common_rates = intersect_rates(intel_dp->source_rates,
+	*num_common_rates = intersect_rates(intel_dp, intel_dp->source_rates,
 					    intel_dp->num_source_rates,
 					    intel_dp->sink_rates,
 					    intel_dp->num_sink_rates,
-					    common_rates);
+					    common_rates, true);
+	if (!*num_common_rates) {
+		drm_dbg_kms(display->drm,
+			    "VBT data rate override masks all common rates, ignoring it\n");
+		*num_common_rates = intersect_rates(intel_dp, intel_dp->source_rates,
+						    intel_dp->num_source_rates,
+						    intel_dp->sink_rates,
+						    intel_dp->num_sink_rates,
+						    common_rates, false);
+	}
 
 	/* Paranoia, there should always be something in common. */
 	if (drm_WARN_ON(display->drm, *num_common_rates == 0)) {
@@ -4287,7 +4313,8 @@ bool intel_dp_initial_fastset_check(struct intel_encoder *encoder,
 	 * reason force an encoder recompute and full modeset.
 	 */
 	if (intel_dp_rate_index(intel_dp->source_rates, intel_dp->num_source_rates,
-				crtc_state->port_clock) < 0) {
+				crtc_state->port_clock) < 0 ||
+	    !intel_dp_vbt_rate_allowed(intel_dp, crtc_state->port_clock)) {
 		drm_dbg_kms(display->drm,
 			    "[ENCODER:%d:%s] Forcing full modeset due to unsupported link rate\n",
 			    encoder->base.base.id, encoder->base.name);
@@ -4954,23 +4981,6 @@ static void intel_edp_mso_init(struct intel_dp *intel_dp)
 	intel_dp->mso_pixel_overlap = mso ? info->mso_pixel_overlap : 0;
 }
 
-static void
-intel_edp_set_data_override_rates(struct intel_dp *intel_dp)
-{
-	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
-	int *sink_rates = intel_dp->sink_rates;
-	int i, count = 0;
-
-	for (i = 0; i < intel_dp->num_sink_rates; i++) {
-		if (intel_bios_encoder_reject_edp_rate(encoder->devdata,
-						       intel_dp->sink_rates[i]))
-			continue;
-
-		sink_rates[count++] = intel_dp->sink_rates[i];
-	}
-	intel_dp->num_sink_rates = count;
-}
-
 static void
 intel_edp_set_sink_rates(struct intel_dp *intel_dp)
 {
@@ -5028,8 +5038,6 @@ intel_edp_set_sink_rates(struct intel_dp *intel_dp)
 		intel_dp->use_rate_select = true;
 	else
 		intel_dp_set_sink_rates(intel_dp);
-
-	intel_edp_set_data_override_rates(intel_dp);
 }
 
 static void intel_edp_wake_sink(struct intel_dp *intel_dp)
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index 98185459dc3324980e5fb6d5d399d1333291de8e..a248b0f69789e8a63c6eff1a3fd30e05a181d779 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -111,6 +111,7 @@ int intel_dp_max_source_lane_count(struct intel_digital_port *dig_port);
 int intel_dp_config_required_rate(const struct intel_crtc_state *crtc_state);
 int intel_dp_rate_select(struct intel_dp *intel_dp, int rate);
 int intel_dp_rate_index(const int *rates, int len, int rate);
+bool intel_dp_vbt_rate_allowed(struct intel_dp *intel_dp, int rate);
 void intel_dp_update_sink_caps(struct intel_dp *intel_dp);
 void intel_dp_reset_link_params(struct intel_dp *intel_dp);
 
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_caps.c b/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
index abec3e2519ca67d8973d44811b8a66fae55643a3..b170e7e5cc27bdf83e6c691c0b48c572c579255c 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
@@ -972,12 +972,16 @@ static int i915_dp_force_link_rate_show(struct seq_file *m, void *data)
 		   force_rate == 0 ? "[" : "",
 		   force_rate == 0 ? "]" : "");
 
-	for (i = 0; i < intel_dp->num_source_rates; i++)
+	for (i = 0; i < intel_dp->num_source_rates; i++) {
+		if (!intel_dp_vbt_rate_allowed(intel_dp, intel_dp->source_rates[i]))
+			continue;
+
 		seq_printf(m, " %s%d%s%s",
 			   intel_dp->source_rates[i] == force_rate ? "[" : "",
 			   intel_dp->source_rates[i],
 			   intel_dp->source_rates[i] == current_rate ? "*" : "",
 			   intel_dp->source_rates[i] == force_rate ? "]" : "");
+	}
 
 	seq_putc(m, '\n');
 
@@ -1007,7 +1011,8 @@ static int parse_link_rate(struct intel_dp_link_caps *link_caps, const char __us
 
 		if (intel_dp_rate_index(intel_dp->source_rates,
 					intel_dp->num_source_rates,
-					rate) < 0)
+					rate) < 0 ||
+		    !intel_dp_vbt_rate_allowed(intel_dp, rate))
 			ret = -EINVAL;
 	}
 

-- 
2.25.1

