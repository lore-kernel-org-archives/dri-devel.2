Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE5C606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SqVc1+nr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C42810F695;
	Tue, 29 Dec 2026 14:54:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16A0610F680;
 Tue, 29 Dec 2026 14:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798556071; x=1830092071;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=thmqQQ9gy6qnNTVbICTTfCMI335bA66kMCDBBUPME1Q=;
 b=SqVc1+nrXlJiqQhirSpSa3TEENza1BFyYGbdz5NEtmojx3VRqEMNakr4
 7PGNWrarSs3+YqnlHB0IU/CQReCjom7ycihgoImnx4PeX/zzeHRMPW6FU
 +sdd1AY3J34wBrbC1JVWsHkIicbn02+y6fhjiSXdmBv451lsBanCjC8CU
 HBrZKTgeNGA340L8ZQt41DhZIXPaw8rJvXakx+PboNO8tcb2zGF/rEY9A
 YFgrfNvDQAjJ1LPASMkZFeEuMd+H2ocERNVGNMPNLDlViKka8Ik4Ynl8P
 AEbGGqNdQr4hyn4FX/C41EuZWPUlzffWYBZfP4tj677/U0OLxlPyDQg89 w==;
X-CSE-ConnectionGUID: 3dfs/uKKQgabVHwH1kou0w==
X-CSE-MsgGUID: 3dOFN5cYRlmPUv4wAMulgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7359318"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7359318"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:54:31 -0800
X-CSE-ConnectionGUID: nfP91QqWQ7actF8PngAtcA==
X-CSE-MsgGUID: AYxpjk5jSxqYaALC1Ffwtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20528461"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 06:54:29 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 20:18:12 +0530
Subject: [PATCH v10 14/19] drm/i915/display: Keep the symbol TG Data M/N
 across fastsets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v10-14-cdaa1f51f953@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@linux.intel.com>, 
 chaitanya.kumar.borah@intel.com, uma.shankar@intel.com, 
 suraj.kandpal@intel.com, Arun R Murthy <arun.r.murthy@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The active port DPLL, and with it the symbol TG Data M/N, is updated at
commit time. For fastsets the DPLL state is copied from the old crtc
state at that point, as the new state may have been duplicated before
the preceding commit updated it. Do the same for the Data M/N, as it
depends on the DPLL state.

v8: Copy the symbol TG Data M/N from the old crtc state for fastsets in
    intel_encoders_update_prepare(), like the DPLL state (Sashiko)
    Split from the Data M/N selection patch (Chaitanya)

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index e6d9f3645ad9f14098995a64790c2eee6e3ec579..2919e04d9ae89b21f22ddaaf7afe4e3d97416c6a 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -1366,6 +1366,20 @@ static void intel_encoders_update_prepare(struct intel_atomic_state *state)
 
 			new_crtc_state->intel_dpll = old_crtc_state->intel_dpll;
 			new_crtc_state->dpll_hw_state = old_crtc_state->dpll_hw_state;
+
+			/*
+			 * The symbol TG Data M/N depends on the SSC state of the
+			 * active DPLL, so it needs to be kept in sync with it.
+			 */
+			if (old_crtc_state->dp_symbol_tg.enable &&
+			    new_crtc_state->dp_symbol_tg.enable) {
+				memcpy(new_crtc_state->dp_symbol_tg.data_m,
+				       old_crtc_state->dp_symbol_tg.data_m,
+				       sizeof(new_crtc_state->dp_symbol_tg.data_m));
+				memcpy(new_crtc_state->dp_symbol_tg.data_n,
+				       old_crtc_state->dp_symbol_tg.data_n,
+				       sizeof(new_crtc_state->dp_symbol_tg.data_n));
+			}
 		}
 	}
 }

-- 
2.25.1

