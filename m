Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4633B606A32A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G10cZZOe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A739410FBED;
	Thu, 24 Dec 2026 09:02:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6073B10EBC2;
 Thu, 24 Dec 2026 09:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102950; x=1829638950;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=m9YsELZTSltHoxisbN85wsmAv4AUzukVRU6pg5bD4Ko=;
 b=G10cZZOem4GOJc9oxUfQRvc7yuf5B9TJiWnnMuDlMNNQbpksSWIIkqQc
 zQn0LAkPexE9EiwHXggbQUBqnM7i4s1hIsZAykSSbhATk+cw7pR/f6J33
 wY6wOOoS1uPtWKCwsdYBTMcgFWvwHFBaTUP6lx9Fj+8wd7eYlidbtl/Jt
 wK/oGrkrQlgBIREQ4PhpOKB20Vxz5Xtn5uH403Z17ZRqSyw+3147ZRwOk
 XYfB+QMtzvrvl1OYbyGXAZ6wpJAcQS8FFo+dpQFDb/k+wO6Kquo67YOb+
 IPuqpzv6k4MvtTVlrtQtyGRmnAabYL9UB5zrJCs4Jvrl+/TvO07US/wiW Q==;
X-CSE-ConnectionGUID: ZA5eE4YnQFqSFOKTVSS0tQ==
X-CSE-MsgGUID: Ca65Dy7ZTRG7j+DssmPcoA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354319"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354319"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:30 -0800
X-CSE-ConnectionGUID: ssEEs/BJThqYfKEoP3W5Jg==
X-CSE-MsgGUID: q4Tltr8cQHOIflGsMoC9cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274839"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:02:28 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:26:59 +0530
Subject: [PATCH v8 14/19] drm/i915/display: Keep the symbol TG Data M/N
 across fastsets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-14-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 84fb255ccc4377781ad5534ceae746941a0c63de..851447984edffead3202277ecbccda150a07318a 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -1358,6 +1358,20 @@ static void intel_encoders_update_prepare(struct intel_atomic_state *state)
 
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

