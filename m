Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C996A606A331
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F4svbz7F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00EE510FFF2;
	Tue, 15 Dec 2026 14:59:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37E8310FFCA;
 Tue, 15 Dec 2026 14:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346741; x=1828882741;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=cPhkrwpBrDJADPgfIu/uCJrmsQ2jsVbdwQQ+k41eghQ=;
 b=F4svbz7FQPRqPZX5lKsjZ7oWXCB3tHoTVrMJDMip7Bq3AZRUB2l+JqH/
 gM1OLIhJRa4o3Eg6CkcDm/0dqwNnIa7DMdzCddo99Daq9XpuUYIvTaWMM
 3MxWzjbUosOKT6FVmMyvP1YF/9WK5Z/XRr5zWpt0Ku4ltcpRtGmKU9b9q
 L8Y3NVuquWYPrnACDE2HfK3dRxOhj2P1tRcBUM1cGJxt7pLiyTZyFjkIv
 VEGA6aboATYYkdG5vXIl8woo5dknAlL8Biz+gNcSVYaK/lDiAC4gWAKtZ
 9JBaA8UUiVXRsMHArZqzUFAYHPI35G2KJNMsEy3TjJ2mgtPQ0gg4uzqTn A==;
X-CSE-ConnectionGUID: 3gpI1+vnS9WznpmqZcmqhw==
X-CSE-MsgGUID: LFQJuUHDRoiCkue178Y3JQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283177"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283177"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:59:00 -0800
X-CSE-ConnectionGUID: R8la1uKkTXWNKH/oYjLFqA==
X-CSE-MsgGUID: eLiTFG3ERaGkfLbzRGyVjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282120"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:58:59 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v1 06/11] drm/i915/cursor: Program the cursor 3x3 CSC
Date: Tue, 15 Dec 2026 20:05:53 +0530
Message-ID: <20261215143558.3437547-7-chaitanya.kumar.borah@intel.com>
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

Program the cursor CSC coefficients from the plane color pipeline
state and enable the CSC in CURCNTR when a matrix is set. The
coefficients are double buffered and armed by the CURBASE write.
Write them from i9xx_cursor_update_arm() until the cursor register
programming is split into noarm and arm.

Bspec: 50370
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color.c  | 37 +++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_color.h  |  2 ++
 drivers/gpu/drm/i915/display/intel_cursor.c |  9 +++++
 3 files changed, 48 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
index e4e0d550495d..97ec07ae6d89 100644
--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -28,6 +28,7 @@
 #include "intel_color.h"
 #include "intel_color_regs.h"
 #include "intel_crtc.h"
+#include "intel_cursor_regs.h"
 #include "intel_de.h"
 #include "intel_display_types.h"
 #include "intel_display_utils.h"
@@ -3970,6 +3971,35 @@ xelpd_load_plane_csc_matrix(struct intel_dsb *dsb,
 			   ctm_to_twos_complement(input[11], 0, 12));
 }
 
+static void
+intel_color_load_cursor_csc_matrix(struct intel_dsb *dsb,
+				   const struct intel_plane_state *plane_state)
+{
+	struct intel_display *display = to_intel_display(plane_state);
+	enum pipe pipe = to_intel_plane(plane_state->uapi.plane)->pipe;
+	const struct drm_color_ctm *ctm = plane_state->hw.ctm->data;
+	u16 coeffs[9];
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(coeffs); i++)
+		coeffs[i] = ctm_to_csc_coeff(ctm->matrix[i]);
+
+	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 0),
+			   coeffs[0] << 16 | coeffs[1]);
+	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 1),
+			   coeffs[2] << 16);
+
+	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 2),
+			   coeffs[3] << 16 | coeffs[4]);
+	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 3),
+			   coeffs[5] << 16);
+
+	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 4),
+			   coeffs[6] << 16 | coeffs[7]);
+	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 5),
+			   coeffs[8] << 16);
+}
+
 static void
 xelpd_program_plane_pre_csc_lut(struct intel_dsb *dsb,
 				const struct intel_plane_state *plane_state)
@@ -4372,6 +4402,13 @@ void intel_color_plane_program_pipeline(struct intel_dsb *dsb,
 		intel_color_load_3dlut(dsb, plane_state);
 }
 
+void intel_color_cursor_program_pipeline(struct intel_dsb *dsb,
+					 const struct intel_plane_state *plane_state)
+{
+	if (plane_state->hw.ctm)
+		intel_color_load_cursor_csc_matrix(dsb, plane_state);
+}
+
 void intel_color_crtc_init(struct intel_crtc *crtc)
 {
 	struct intel_display *display = to_intel_display(crtc);
diff --git a/drivers/gpu/drm/i915/display/intel_color.h b/drivers/gpu/drm/i915/display/intel_color.h
index 9c7da2d2d77b..ee6b9e13a8dd 100644
--- a/drivers/gpu/drm/i915/display/intel_color.h
+++ b/drivers/gpu/drm/i915/display/intel_color.h
@@ -48,6 +48,8 @@ bool intel_color_lut_equal(const struct intel_crtc_state *crtc_state,
 void intel_color_assert_luts(const struct intel_crtc_state *crtc_state);
 void intel_color_plane_program_pipeline(struct intel_dsb *dsb,
 					const struct intel_plane_state *plane_state);
+void intel_color_cursor_program_pipeline(struct intel_dsb *dsb,
+					 const struct intel_plane_state *plane_state);
 void intel_color_plane_commit_arm(struct intel_dsb *dsb,
 				  const struct intel_plane_state *plane_state);
 void intel_color_plane_disable_arm(struct intel_dsb *dsb,
diff --git a/drivers/gpu/drm/i915/display/intel_cursor.c b/drivers/gpu/drm/i915/display/intel_cursor.c
index 2f33a05bc76e..155aec0d753e 100644
--- a/drivers/gpu/drm/i915/display/intel_cursor.c
+++ b/drivers/gpu/drm/i915/display/intel_cursor.c
@@ -13,6 +13,7 @@
 #include <drm/drm_vblank.h>
 
 #include "intel_atomic.h"
+#include "intel_color.h"
 #include "intel_crtc.h"
 #include "intel_cursor.h"
 #include "intel_cursor_regs.h"
@@ -426,6 +427,9 @@ static u32 i9xx_cursor_ctl(const struct intel_plane_state *plane_state)
 	if (plane_state->hw.rotation & DRM_MODE_ROTATE_180)
 		cntl |= MCURSOR_ROTATE_180;
 
+	if (plane_state->hw.ctm)
+		cntl |= MCURSOR_CSC_ENABLE;
+
 	/* Wa_22012358565:adl-p */
 	if (intel_display_wa(display, INTEL_DISPLAY_WA_22012358565))
 		cntl |= MCURSOR_ARB_SLOTS(1);
@@ -698,6 +702,11 @@ static void i9xx_cursor_update_arm(struct intel_dsb *dsb,
 	if (DISPLAY_VER(display) >= 9)
 		skl_write_cursor_wm(dsb, plane, crtc_state);
 
+	if (plane_state && plane_state->uapi.visible &&
+	    (plane_state->need_color_update ||
+	     intel_crtc_needs_modeset(crtc_state)))
+		intel_color_cursor_program_pipeline(dsb, plane_state);
+
 	if (plane_state)
 		i9xx_cursor_update_sel_fetch_arm(dsb, plane, crtc_state, plane_state);
 	else
-- 
2.50.1

