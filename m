Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDF6606A332
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yy/yyAyz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00CCE112E12;
	Fri,  4 Dec 2026 09:21:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E478D112E0C;
 Fri,  4 Dec 2026 09:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796376050; x=1827912050;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=KAViGtannC5waUpgu7f8a5g5o6f6/m8cjWEapsaFxHM=;
 b=Yy/yyAyz7Daa8mimIOjCGFt9PU0Q5KfFENas3z4ICURnqhsOUxTrFL1I
 K3ZGGD/P8TUXV+MxzpKsFTwOxJKoPKN8lch0QuJE3LTiEGNURBADB/JjD
 w+DZZFdT4jWICRbCTE7Xphp/ocpVQdrZmZHqJD1qk6wtcLqCD9zNPzOY+
 qdo39on4lke6VYhOHSAprHPaf9Xah0N2b3vzcKu8vOfCbcaiJup4bTYJE
 gMEcW55Ob0GOpOqJVRHr6EKZ9TjBDuZeqV9oxiU2GGjYuwqlGnSUFmJXI
 J+StLJAH9MbotY2ChyyTN1goFwTeJekCFx+ubxDcSuPLsNmG9P5OoyIoe A==;
X-CSE-ConnectionGUID: oeEr1zQ0SX2Sgch4xAlwdg==
X-CSE-MsgGUID: D/RzzK2aTn+qix0PodjmWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="109064"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="109064"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:40 -0800
X-CSE-ConnectionGUID: b8VueunrS7KMySqD9CylaQ==
X-CSE-MsgGUID: BUvncOGeRxGGfJ3vFLrM0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13864210"
Received: from srr4-3-linux-103-aknautiy.iind.intel.com ([10.223.34.160])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:38 -0800
From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, alexander.kaplan@sms-medipool.de,
 suraj.kandpal@intel.com, Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Subject: [PATCH v5 13/15] drm/i915/dp: Use the FRL rate of the stream on the
 HDMI link
Date: Fri,  4 Dec 2026 14:27:44 +0530
Message-ID: <20261204085746.391918-14-ankit.k.nautiyal@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204085746.391918-1-ankit.k.nautiyal@intel.com>
References: <20261204085746.391918-1-ankit.k.nautiyal@intel.com>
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently the FRL rate stored in the crtc state is the lower of the PCON
and sink max rates, as the previous change only made the rate a part of
the state. The HDMI sink has two max FRL rates: one for uncompressed
video and a separate, possibly lower one for compressed video
transport. The max rate helper returns the lower of the two whenever the
PCON has a DSC encoder, even if the HDMI link carries an uncompressed
stream.

Pass to the helpers whether the stream on the HDMI link is compressed,
and use the regular max rate for an uncompressed stream and the sink DSC
max rate for a compressed one.

The capability checks and the bandwidth check for an uncompressed stream
use the regular rate, the check for a compressed stream the DSC rate.
Store the rate matching the PCON DSC operation in the crtc state, which
the FRL training uses.

As a result, modes that fit the HDMI link uncompressed at the regular
max rate of a sink with a lower DSC max rate are not dropped any more
for a PCON with a DSC encoder.

This makes way for allowing the DSC modes through the FRL bandwidth check
using the rate of the compressed stream.

Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 44 ++++++++++++++-----------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index da3aeba84c60..f2505b707cad 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -128,7 +128,7 @@ bool intel_dp_is_edp(struct intel_dp *intel_dp)
 }
 
 static void intel_dp_unset_edid(struct intel_dp *intel_dp);
-static int intel_dp_hdmi_sink_max_frl(struct intel_dp *intel_dp);
+static int intel_dp_hdmi_sink_max_frl(struct intel_dp *intel_dp, bool dsc);
 static bool intel_dp_is_hdmi_2_1_sink(struct intel_dp *intel_dp);
 
 /* Is link rate UHBR and thus 128b/132b? */
@@ -1191,15 +1191,22 @@ static int frl_required_bw(int clock, int bpc,
 }
 
 /*
- * Both the PCON and the HDMI 2.1 sink limit the FRL rate. FRL uses 16b/18b
- * line coding, so only 16/18 of the raw rate carries payload. Returns kbps.
+ * Both the PCON and the HDMI 2.1 sink limit the FRL rate. The sink has a
+ * separate limit for @dsc, a compressed stream on the HDMI link.
  */
-static int intel_dp_hdmi_frl_payload_bw(struct intel_dp *intel_dp)
+static int intel_dp_pcon_max_frl_rate(struct intel_dp *intel_dp, bool dsc)
 {
-	int max_frl_rate = min(intel_dp->dfp.pcon_max_frl_bw,
-			       intel_dp_hdmi_sink_max_frl(intel_dp));
+	return min(intel_dp->dfp.pcon_max_frl_bw,
+		   intel_dp_hdmi_sink_max_frl(intel_dp, dsc));
+}
 
-	return max_frl_rate * 1000000 * 16 / 18;
+/*
+ * FRL uses 16b/18b line coding, so only 16/18 of the raw rate carries
+ * payload. Returns kbps.
+ */
+static int intel_dp_hdmi_frl_payload_bw(struct intel_dp *intel_dp, bool dsc)
+{
+	return intel_dp_pcon_max_frl_rate(intel_dp, dsc) * 1000000 * 16 / 18;
 }
 
 static enum drm_mode_status
@@ -1216,7 +1223,7 @@ intel_dp_frl_bw_valid(struct intel_dp *intel_dp, int target_clock,
 	target_bw = frl_required_bw(target_clock, bpc, sink_format);
 
 	/* check for MAX FRL BW for both PCON and HDMI2.1 sink */
-	max_frl_bw = intel_dp_hdmi_frl_payload_bw(intel_dp);
+	max_frl_bw = intel_dp_hdmi_frl_payload_bw(intel_dp, false);
 
 	/* #FIXME check bandwidth with DSC if both PCON and HDMI sink support DSC */
 	if (target_bw > max_frl_bw)
@@ -1229,7 +1236,7 @@ static bool
 intel_dp_pcon_sink_support_frl(struct intel_dp *intel_dp)
 {
 	return intel_dp->dfp.pcon_max_frl_bw &&
-		intel_dp_hdmi_sink_max_frl(intel_dp);
+		intel_dp_hdmi_sink_max_frl(intel_dp, false);
 }
 
 static bool intel_dp_pcon_can_encode_dsc(struct intel_dp *intel_dp)
@@ -1274,7 +1281,7 @@ intel_dp_pcon_dsc_enc_compute(struct intel_dp *intel_dp,
 	slice_width = DIV_ROUND_UP(mode->hdisplay, num_slices);
 
 	/* The compressed stream has to fit the FRL link */
-	max_link_dsc_bpp = intel_dp_hdmi_frl_payload_bw(intel_dp) / pixel_clock;
+	max_link_dsc_bpp = intel_dp_hdmi_frl_payload_bw(intel_dp, true) / pixel_clock;
 	if (!max_link_dsc_bpp)
 		return false;
 
@@ -3094,8 +3101,8 @@ intel_dp_pcon_compute_config(struct intel_dp *intel_dp,
 	if (!intel_dp_is_hdmi_2_1_sink(intel_dp))
 		return 0;
 
-	crtc_state->pcon_config.frl_rate_gbps =
-		min(intel_dp->dfp.pcon_max_frl_bw, intel_dp_hdmi_sink_max_frl(intel_dp));
+	/* The HDMI link carries an uncompressed stream, unless the PCON compresses it */
+	crtc_state->pcon_config.frl_rate_gbps = intel_dp_pcon_max_frl_rate(intel_dp, false);
 
 	if (crtc_state->dsc.compression_enable)
 		crtc_state->pcon_config.dsc_op = INTEL_PCON_DSC_DECODE;
@@ -3127,6 +3134,7 @@ intel_dp_pcon_compute_config(struct intel_dp *intel_dp,
 	}
 
 	crtc_state->pcon_config.dsc_op = INTEL_PCON_DSC_DECODE_ENCODE;
+	crtc_state->pcon_config.frl_rate_gbps = intel_dp_pcon_max_frl_rate(intel_dp, true);
 
 	return 0;
 }
@@ -4478,7 +4486,7 @@ static int intel_dp_pcon_set_frl_mask(int max_frl)
 	return 0;
 }
 
-static int intel_dp_hdmi_sink_max_frl(struct intel_dp *intel_dp)
+static int intel_dp_hdmi_sink_max_frl(struct intel_dp *intel_dp, bool dsc)
 {
 	struct intel_connector *connector = intel_dp->attached_connector;
 	struct drm_connector *drm_connector = &connector->base;
@@ -4487,12 +4495,10 @@ static int intel_dp_hdmi_sink_max_frl(struct intel_dp *intel_dp)
 
 	/*
 	 * The sink's DSC max FRL rate only applies to compressed video
-	 * transport, which requires a DSC 1.2 encoder in the PCON. Without
-	 * one the HDMI link always carries uncompressed video, for which
-	 * the regular max FRL rate is the limit.
+	 * transport. For uncompressed video the regular max FRL rate is the
+	 * limit.
 	 */
-	if (drm_dp_pcon_enc_is_dsc_1_2(intel_dp->pcon_dsc_dpcd) &&
-	    dsc_max_frl_rate)
+	if (dsc && dsc_max_frl_rate)
 		return min(max_frl_rate, dsc_max_frl_rate);
 
 	return max_frl_rate;
@@ -4578,7 +4584,7 @@ static bool intel_dp_is_hdmi_2_1_sink(struct intel_dp *intel_dp)
 {
 	if (drm_dp_is_branch(intel_dp->dpcd) &&
 	    intel_dp_has_hdmi_sink(intel_dp) &&
-	    intel_dp_hdmi_sink_max_frl(intel_dp) > 0)
+	    intel_dp_hdmi_sink_max_frl(intel_dp, false) > 0)
 		return true;
 
 	return false;
-- 
2.50.1

