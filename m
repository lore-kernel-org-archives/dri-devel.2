Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D940B606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WeUQQYBe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 092D610FBCE;
	Tue, 22 Dec 2026 18:31:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C47510E5A2;
 Tue, 22 Dec 2026 18:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797964287; x=1829500287;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=vB/VNljYwLqcXVvXz6giuXP4e6z5gYkW59Uzm1w2rvA=;
 b=WeUQQYBekVpvtudbCjPsSt2gFUtmTSBPyxcr/0c9XoX+TdcB4JIq67uQ
 ApMSupDtC9a+jpaHaQIaF2YQG/Wi9S6enNmiYO/5QIBa3QLkQWLIL4BFZ
 IaseAsgGiB+sln+KnySxsKPF6iZeH2L02T0HKcyIcJr0iC1nKnYt2j4a1
 mhEKdbMn47GIHu9fGr2TFo9WvAdfZ2CcE9gig8SS2+WIX45r6UcowQPA2
 nVmlDQnDG33PIQh2eWv+im09g5r/MtXPd/A/OMTd4TVlA7iE5LBdctsrP
 iendqfxy1OLoPTdPYui55MctchlxuZdyMIngfnhq1bnShheIL+3BENkxK w==;
X-CSE-ConnectionGUID: yRKxgfu4Q9Gd86pCiWWbMQ==
X-CSE-MsgGUID: A/9gBobLRtCrTpocqy6GFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7041015"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7041015"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:31:26 -0800
X-CSE-ConnectionGUID: J5OYj8ddTPKd9Q2mrSHN2Q==
X-CSE-MsgGUID: YSSbt2PlT22FcV86nrsHnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="16243964"
Received: from srr4-3-linux-101-amanna.iind.intel.com ([10.190.238.88])
 by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 10:31:24 -0800
From: Animesh Manna <animesh.manna@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: jouni.hogander@intel.com, jani.nikula@intel.com, suraj.kandpal@intel.com,
 Animesh Manna <animesh.manna@intel.com>
Subject: [PATCH v8 02/20] drm/i915/alpm: Program zero-based silence period
Date: Wed, 23 Dec 2026 00:00:08 +0530
Message-ID: <20261222183110.3466923-3-animesh.manna@intel.com>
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

The Silence Period field in PORT_ALPM_CTL is zero-based: per Bspec the
value programmed must be tSilence,Sym - 1. The number of symbol clocks
was programmed directly, making the silence period one symbol clock
longer than intended.

Subtract one in the PORT_ALPM_CTL_SILENCE_PERIOD field macro so the
programmed value matches the zero-based field encoding.

Since the field now encodes 1 to 256 symbol clocks, update the bounds
check in _lnl_compute_aux_less_alpm_params() to accept a silence period
of 256 symbol clocks and reject 0, which cannot be encoded.

Bspec: 71632
Fixes: 1ccbf135862b ("drm/i915/psr: Enable ALPM on source side for eDP Panel replay")
Cc: Jouni Högander <jouni.hogander@intel.com>
Signed-off-by: Animesh Manna <animesh.manna@intel.com>
---
 drivers/gpu/drm/i915/display/intel_alpm.c     | 3 ++-
 drivers/gpu/drm/i915/display/intel_psr_regs.h | 6 +++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index 3bf4aabed73e..845c50077608 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -135,7 +135,8 @@ _lnl_compute_aux_less_alpm_params(struct intel_dp *intel_dp,
 	lfps_half_cycle = get_lfps_half_cycle_clocks(crtc_state);
 
 	if (aux_less_wake_lines > ALPM_CTL_AUX_LESS_WAKE_TIME_MASK ||
-	    silence_period > PORT_ALPM_CTL_SILENCE_PERIOD_MASK ||
+	    silence_period < 1 ||
+	    silence_period > PORT_ALPM_CTL_SILENCE_PERIOD_MASK + 1 ||
 	    lfps_half_cycle < 1 ||
 	    lfps_half_cycle > PORT_ALPM_LFPS_CTL_LAST_LFPS_HALF_CYCLE_DURATION_MASK + 1)
 		return false;
diff --git a/drivers/gpu/drm/i915/display/intel_psr_regs.h b/drivers/gpu/drm/i915/display/intel_psr_regs.h
index 31f984c84b2d..7241965d8da6 100644
--- a/drivers/gpu/drm/i915/display/intel_psr_regs.h
+++ b/drivers/gpu/drm/i915/display/intel_psr_regs.h
@@ -325,8 +325,12 @@
 #define  PORT_ALPM_CTL_MAX_PHY_SWING_SETUP(val)	REG_FIELD_PREP(PORT_ALPM_CTL_MAX_PHY_SWING_SETUP_MASK, val)
 #define  PORT_ALPM_CTL_MAX_PHY_SWING_HOLD_MASK	REG_GENMASK(19, 16)
 #define  PORT_ALPM_CTL_MAX_PHY_SWING_HOLD(val)	REG_FIELD_PREP(PORT_ALPM_CTL_MAX_PHY_SWING_HOLD_MASK, val)
+/*
+ * The silence period field is zero-based, i.e. the value programmed is
+ * tSilence,Sym - 1.
+ */
 #define  PORT_ALPM_CTL_SILENCE_PERIOD_MASK	REG_GENMASK(7, 0)
-#define  PORT_ALPM_CTL_SILENCE_PERIOD(val)	REG_FIELD_PREP(PORT_ALPM_CTL_SILENCE_PERIOD_MASK, val)
+#define  PORT_ALPM_CTL_SILENCE_PERIOD(val)	REG_FIELD_PREP(PORT_ALPM_CTL_SILENCE_PERIOD_MASK, (val) - 1)
 
 #define _PORT_ALPM_LFPS_CTL_A					0x16fa30
 #define _PORT_ALPM_LFPS_CTL_B					0x16fc30
-- 
2.43.0

