Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D328606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aV2Y/fQl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D22C10FFF0;
	Tue, 15 Dec 2026 14:59:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A9A010FFDD;
 Tue, 15 Dec 2026 14:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346746; x=1828882746;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TeijuB/8O8tnj0J4U4KOLApOycaVoz7cNDNLbtGIVQg=;
 b=aV2Y/fQl4sXKDTm0dv+BZ6odzVlxad9UPbHhbRrpqnyBZ9QkNRMP07/O
 guyYO9PrWgSfBX+ThjMNYELa16sizF589kN16J8LJhTiLWa3d7/hH2JCT
 iJIPKARpg4OxOA76BUN67QtmLyTGuibK5V/nF/X5bxUuKFe1gq7MsMjKt
 7BTBRHZmJOfw6a6HfZm0aPeZjUh5O4cNd3gFbrQ+EDYxpIIVO1/WDgrVB
 o/EhMF5z+ulTzx8pCovMWUeHUOzh0hU0wDj5hTGmBXcFh1loYJ65YN7LK
 j2WD4IFP+OuYbcOmPFSfHccTC5T95QbZb3367rJfXSNfG8LR54Q2yXcAo Q==;
X-CSE-ConnectionGUID: 2RpTTuvLSTeV6fzos+FIGg==
X-CSE-MsgGUID: M7IV+GQmQIyx7sqA9liqAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283188"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283188"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:59:05 -0800
X-CSE-ConnectionGUID: GQnFk/osSBS6SYQ5Y8fUdw==
X-CSE-MsgGUID: 1KvhF8GAT0iNZevYGlndEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282156"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:59:04 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v1 09/11] drm/i915/cursor: Program the cursor tone mapping
Date: Tue, 15 Dec 2026 20:05:56 +0530
Message-ID: <20261215143558.3437547-10-chaitanya.kumar.borah@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Program the cursor tone mapper from the DRM_COLOROP_MULTIPLIER colorop
state. The hardware factor is a U0.10 fraction, so the S31.32
multiplier is truncated to it by dropping the 22 least significant
bits. The register is double buffered and armed by the CURBASE write.
Write it together with the CSC coefficients. A bypassed multiplier
disables the tone mapper.

Bspec: 50369
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
index 97ec07ae6d89..54bd4309d64f 100644
--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -4000,6 +4000,25 @@ intel_color_load_cursor_csc_matrix(struct intel_dsb *dsb,
 			   coeffs[8] << 16);
 }
 
+static void
+intel_color_load_cursor_tone_map(struct intel_dsb *dsb,
+				 const struct intel_plane_state *plane_state)
+{
+	struct intel_display *display = to_intel_display(plane_state);
+	enum pipe pipe = to_intel_plane(plane_state->uapi.plane)->pipe;
+	u32 val = 0;
+
+	if (DISPLAY_VER(display) < 12)
+		return;
+
+	/* The factor is U0.10, the multiplier is in [0, 1.0) in S31.32 */
+	if (plane_state->hw.tm_enable)
+		val = CUR_TONE_MAP_ENABLE |
+			CUR_TONE_MAP_FACTOR(plane_state->hw.tm_multiplier >> 22);
+
+	intel_de_write_dsb(display, dsb, CUR_COLOR_CTL(display, pipe), val);
+}
+
 static void
 xelpd_program_plane_pre_csc_lut(struct intel_dsb *dsb,
 				const struct intel_plane_state *plane_state)
@@ -4407,6 +4426,8 @@ void intel_color_cursor_program_pipeline(struct intel_dsb *dsb,
 {
 	if (plane_state->hw.ctm)
 		intel_color_load_cursor_csc_matrix(dsb, plane_state);
+
+	intel_color_load_cursor_tone_map(dsb, plane_state);
 }
 
 void intel_color_crtc_init(struct intel_crtc *crtc)
-- 
2.50.1

