Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B10606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FE/5beSI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83F3E10FBE3;
	Tue, 22 Dec 2026 18:31:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C569010FBC3;
 Tue, 22 Dec 2026 18:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797964298; x=1829500298;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=mjeMa+EbaEXMSlPN913tlCvUy9HL4xMbB4PisFFHr1E=;
 b=FE/5beSI0kz8VHBun5jbyHMw6FTn41BYF1d+JTlGgq1JRSLddxFDQo5E
 rxNTYevDzdJ1QH6Fi/VNKPGri7sJWs/zLwJeSFca0V55dBg2cmxiNO1gi
 caH9+oRLFeNwo7pZqZkwgPjoQuZqcZbBc+BhyU+7dTEcrExI+DkmPtGci
 bJ1NdOudr+dDVK7JLAIipG5kLJjL/Nemob8aE4YVtIJact9tmnR2AEOoI
 5P33JtP06S6gG/MHTAfeQhD5usZPSWvAtPaJxYmdaUv9G3a4womLH+M7G
 x+3bJ/mpdNye1++I/ezgs0NH0pgELB2KOxodftuiKjhKFSzhBfRKnOKLl Q==;
X-CSE-ConnectionGUID: 3q77lmsZR9+D6lv8oXmaLQ==
X-CSE-MsgGUID: qgs8wfUoQra4z9IGBRGmkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7041057"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7041057"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:31:37 -0800
X-CSE-ConnectionGUID: 5I4Urj/6QmiCJtggIbvEog==
X-CSE-MsgGUID: wFuQRQIbQNWoO5t55KQwOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="16243999"
Received: from srr4-3-linux-101-amanna.iind.intel.com ([10.190.238.88])
 by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 10:31:35 -0800
From: Animesh Manna <animesh.manna@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: jouni.hogander@intel.com, jani.nikula@intel.com, suraj.kandpal@intel.com,
 Animesh Manna <animesh.manna@intel.com>
Subject: [PATCH v8 06/20] drm/i915/alpm: alpm_init() for DP2.1
Date: Wed, 23 Dec 2026 00:00:12 +0530
Message-ID: <20261222183110.3466923-7-animesh.manna@intel.com>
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

Initialize ALPM for DP2.1 and separate out ALPM mutex-init
from alpm-init.

v2: Separate out mutex-init. [Jani]
v3: Refactor further to avoid DISPLAY_VER check in multiple places. [Jani]
v4: Cosmetic changes. [Suraj]
v5: Reset alpm_dpcd and simplify source-supported check.
v6: Drop display-version check for eDP for backward compatible.
v7:
- Read ALPM DPCD in detect only for DP, eDP already does it. [Jouni]
- Move source-supported check into intel_alpm_init/_dpcd(). [Jouni]
- Check source support instead of sink caps in intel_alpm_disable()
  as alpm_dpcd is reset on disconnect before the CRTC is disabled.
  [Sashiko]

Cc: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
Signed-off-by: Animesh Manna <animesh.manna@intel.com>
Reviewed-by: Jouni Högander <jouni.hogander@intel.com>
---
 drivers/gpu/drm/i915/display/intel_alpm.c | 19 ++++++++++++++++++-
 drivers/gpu/drm/i915/display/intel_dp.c   |  9 ++++++---
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index fed7c6224a60..a1d2e957a238 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -44,11 +44,21 @@ bool intel_alpm_is_alpm_aux_less(struct intel_dp *intel_dp,
 		(crtc_state->has_lobf && intel_alpm_aux_less_wake_supported(intel_dp));
 }
 
+static bool intel_alpm_source_supported(struct intel_dp *intel_dp)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+
+	return intel_dp_is_edp(intel_dp) || DISPLAY_VER(display) >= 35;
+}
+
 int intel_alpm_init_dpcd(struct intel_dp *intel_dp)
 {
 	u8 dpcd;
 	int ret;
 
+	if (!intel_alpm_source_supported(intel_dp))
+		return 0;
+
 	ret = drm_dp_dpcd_read_byte(&intel_dp->aux, DP_RECEIVER_ALPM_CAP, &dpcd);
 	if (ret < 0)
 		return ret;
@@ -60,6 +70,9 @@ int intel_alpm_init_dpcd(struct intel_dp *intel_dp)
 
 void intel_alpm_init(struct intel_dp *intel_dp)
 {
+	if (!intel_alpm_source_supported(intel_dp))
+		return;
+
 	mutex_init(&intel_dp->alpm.lock);
 	intel_dp->alpm.transcoder = INVALID_TRANSCODER;
 }
@@ -754,7 +767,11 @@ void intel_alpm_disable(struct intel_dp *intel_dp)
 	struct intel_display *display = to_intel_display(intel_dp);
 	enum transcoder cpu_transcoder;
 
-	if (DISPLAY_VER(display) < 20 || !intel_dp->alpm_dpcd)
+	/*
+	 * Don't check sink ALPM caps here, they are reset on disconnect
+	 * before the CRTC is disabled.
+	 */
+	if (DISPLAY_VER(display) < 20 || !intel_alpm_source_supported(intel_dp))
 		return;
 
 	mutex_lock(&intel_dp->alpm.lock);
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 4e8133966556..35361b85468b 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -6661,6 +6661,7 @@ intel_dp_detect(struct drm_connector *_connector,
 		connector->dp.panel_replay_caps.su_support = false;
 		connector->dp.panel_replay_caps.dsc_support =
 			INTEL_DP_PANEL_REPLAY_DSC_NOT_SUPPORTED;
+		intel_dp->alpm_dpcd = 0;
 
 		intel_dp_mst_disconnect(intel_dp);
 
@@ -6683,8 +6684,10 @@ intel_dp_detect(struct drm_connector *_connector,
 	if (ret == 1)
 		connector->base.epoch_counter++;
 
-	if (!intel_dp_is_edp(intel_dp))
+	if (!intel_dp_is_edp(intel_dp)) {
+		intel_alpm_init_dpcd(intel_dp);
 		intel_psr_init_dpcd(intel_dp, connector);
+	}
 
 	intel_dp_detect_dsc_caps(intel_dp, connector);
 
@@ -7335,8 +7338,6 @@ static bool intel_edp_init_connector(struct intel_dp *intel_dp,
 	 */
 	intel_hpd_enable_detection(encoder);
 
-	intel_alpm_init(intel_dp);
-
 	/* Cache DPCD and EDID for edp. */
 	has_dpcd = intel_edp_init_dpcd(intel_dp, connector);
 
@@ -7552,6 +7553,8 @@ intel_dp_init_connector(struct intel_digital_port *dig_port,
 
 	intel_psr_init(intel_dp);
 
+	intel_alpm_init(intel_dp);
+
 	return true;
 
 fail:
-- 
2.43.0

