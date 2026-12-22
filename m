Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0128606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cGhbEL+P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D529B10FC09;
	Tue, 22 Dec 2026 18:32:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3B7210F027;
 Tue, 22 Dec 2026 18:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797964311; x=1829500311;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=WhWu2i8vEm8T2eeNVA3XPRqCpP9PDoLRtNlFy+z6jqM=;
 b=cGhbEL+PiLYZn2bT/NtgsKAgElnL0gCLcP6lG7JylRLsFDJ2j00rN+3h
 g4bedeXcQSTvHR/qJfzloLIkDkrnFcIQ4X6i8bYRWgQeaPVpKlhpzAyuq
 /xNJ1fs0kiT9Wi0Er/HdashdGtWszqZv8GTqZC9N7QiBeyliWMTqHRGjS
 d/aPHj82/8D1lcgo9xIngKniKngpW+HvPrSyZsZbGYQyL4Pqn/ACROCJr
 jgJlC996hTMIN3ZkgLFogwlNN5v3wYOS5sI7Cbubxjc8aOrX/8ZnhZfxM
 JkWz5BlXn9h0bbNnIXd5iiP3WVla53q6uynljp2IQs+6CTH30cEPXk3z4 Q==;
X-CSE-ConnectionGUID: 1QMBUh9nS1WN+wR93dkJnQ==
X-CSE-MsgGUID: 5M52EE5RR7qTsoTPjYH4Eg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7041089"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7041089"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:31:51 -0800
X-CSE-ConnectionGUID: U07lCrilRs2S4U17GN2R3Q==
X-CSE-MsgGUID: s24GRxZkR8C8+Jcn0QgMRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="16244065"
Received: from srr4-3-linux-101-amanna.iind.intel.com ([10.190.238.88])
 by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 10:31:49 -0800
From: Animesh Manna <animesh.manna@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: jouni.hogander@intel.com, jani.nikula@intel.com, suraj.kandpal@intel.com,
 Animesh Manna <animesh.manna@intel.com>
Subject: [PATCH v8 11/20] drm/i915/alpm: Account for USB4 CL1 exit time in
 AUX-less wake time
Date: Wed, 23 Dec 2026 00:00:17 +0530
Message-ID: <20261222183110.3466923-12-animesh.manna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222183110.3466923-1-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When DP is tunneled over USB4 the DP IN adapter reports a USB4 CL1 exit
time in the DP tunneling DPCD (0xe002a, in 10 us units). The USB4 link
has to exit CL1 before the main link can be re-established, which is
not covered by the PHY wake up and establishment periods the AUX-less
wake time is computed from.

Read the USB4 CL1 exit time for external sinks supporting AUX-less ALPM
behind a DP tunnel and add it to the AUX-less wake time. The exit time
is 0 for eDP and for sinks which are not behind a DP tunnel, so the
wake time does not change there.

Cc: Jouni Högander <jouni.hogander@intel.com>
Signed-off-by: Animesh Manna <animesh.manna@intel.com>
---
 drivers/gpu/drm/i915/display/intel_alpm.c     | 28 ++++++++++++++++++-
 .../drm/i915/display/intel_display_types.h    |  1 +
 drivers/gpu/drm/i915/display/intel_dp.c       |  1 +
 3 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index d1911aa4d70b..25a220c91283 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -51,6 +51,29 @@ static bool intel_alpm_source_supported(struct intel_dp *intel_dp)
 	return intel_dp_is_edp(intel_dp) || DISPLAY_VER(display) >= 35;
 }
 
+/*
+ * With DP tunneling the USB4 CL1 exit time has to be accounted for in the
+ * AUX-less wake time. Returns the exit time in us, 0 if the sink is not
+ * behind a DP tunnel.
+ */
+static int read_usb4_cl1_exit_time(struct intel_dp *intel_dp)
+{
+	u8 val;
+
+	if (intel_dp_is_edp(intel_dp) ||
+	    !intel_alpm_aux_less_wake_supported(intel_dp))
+		return 0;
+
+	if (drm_dp_dpcd_read_byte(&intel_dp->aux, DP_TUNNELING_CAPABILITIES, &val) < 0 ||
+	    !(val & DP_TUNNELING_SUPPORT))
+		return 0;
+
+	if (drm_dp_dpcd_read_byte(&intel_dp->aux, DP_USB4_CL1_EXIT_TIME, &val) < 0)
+		return 0;
+
+	return (val & DP_USB4_CL1_EXIT_TIME_MASK) * 10;
+}
+
 int intel_alpm_init_dpcd(struct intel_dp *intel_dp)
 {
 	u8 dpcd;
@@ -64,6 +87,7 @@ int intel_alpm_init_dpcd(struct intel_dp *intel_dp)
 		return ret;
 
 	intel_dp->alpm_dpcd = dpcd;
+	intel_dp->alpm_usb4_cl1_exit_time = read_usb4_cl1_exit_time(intel_dp);
 
 	return 0;
 }
@@ -209,15 +233,17 @@ static int get_establishment_period(struct intel_dp *intel_dp,
  * tML_PHY_LOCK = ML_PHY_LOCK Length * ( Rate Div / (Link Rate in Mbps) )
  * ML_PHY_LOCK Length = 252 symbols for 8b/10b, 396 super symbols for 128b/132b
  * Rate Div = 10 for 8b/10b, 32 for 128b/132b
+ * With DP tunneling the USB4 CL1 exit time is added to the wake time.
  */
 static int _lnl_compute_aux_less_wake_time(struct intel_dp *intel_dp,
 					   const struct intel_crtc_state *crtc_state)
 {
 	int tphy2_p2_to_p0 = get_tphy2_p2_to_p0(crtc_state);
 	int establishment_period = get_establishment_period(intel_dp, crtc_state);
+	int usb4_cl1_exit_time = intel_dp->alpm_usb4_cl1_exit_time * 1000;
 
 	return DIV_ROUND_UP(tphy2_p2_to_p0 + get_lfps_cycle_time(crtc_state) +
-			    establishment_period, 1000);
+			    establishment_period + usb4_cl1_exit_time, 1000);
 }
 
 static int get_aux_less_wake_lines_max(struct intel_display *display)
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index f78ab42a5e81..b173ce69fc6a 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -2002,6 +2002,7 @@ struct intel_dp {
 	} alpm;
 
 	u8 alpm_dpcd;
+	int alpm_usb4_cl1_exit_time;	/* in us */
 
 	struct {
 		unsigned long mask;
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 35361b85468b..e139a1a5507a 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -6662,6 +6662,7 @@ intel_dp_detect(struct drm_connector *_connector,
 		connector->dp.panel_replay_caps.dsc_support =
 			INTEL_DP_PANEL_REPLAY_DSC_NOT_SUPPORTED;
 		intel_dp->alpm_dpcd = 0;
+		intel_dp->alpm_usb4_cl1_exit_time = 0;
 
 		intel_dp_mst_disconnect(intel_dp);
 
-- 
2.43.0

