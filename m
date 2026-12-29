Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661BE606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a2HoMGVE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 886C210F517;
	Tue, 29 Dec 2026 10:25:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C58910F4CD;
 Tue, 29 Dec 2026 10:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798539895; x=1830075895;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=/ojWV2UPORKUmb/ELlU/WBzvfug/5QdJQqhFuAc0x60=;
 b=a2HoMGVEvAaHF7Sd55McK2Fo49lnHHuAU6dm/MGJpWER/p0hjRFPIpkM
 fHNUa7MJTC4fgYnEPXqv0gpgGrOcrEYP64CJ5VN+rxBhz5PnFWaTDMA/+
 eGbdHMsofgc3OvP/MBZ2gDdexNnt/VzaPqwQYkQKeG8lmVRHbrEzDWNYQ
 LDAzNiScVwLyanWaBqRoeHykM1qFEY6Hm8WLCt6Vk3QLNv+YWywhduxj2
 g92oArhKl4RWzooQkUlS+HFfUD8OKyslXc2E0xnGG42SQ/PcplKKGVnKQ
 ehNSoX7EiHFNNSgTp4AI4vs+TMRn/WFrlryHH1828+kfo43Y/eUXnYl7j Q==;
X-CSE-ConnectionGUID: R1m4CY7DQVuGk3kdCJldNg==
X-CSE-MsgGUID: 5AkjtNp4SBKXiM1zUdbYgw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7366981"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7366981"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 02:24:54 -0800
X-CSE-ConnectionGUID: 9s02FG0oRoGNVMBBgcyd9Q==
X-CSE-MsgGUID: odmlz9/JSAatE7gg+6DAOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20488537"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 02:24:51 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 15:48:36 +0530
Subject: [PATCH v9 11/19] drm/i915/dp: Don't compute the Min Hblank with
 the symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v9-11-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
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

The Min Hblank mechanism must not be used together with the symbol based
timing generator, which has its own Hblank handling. Skip computing the
Min Hblank for a stream using the symbol timing generator, leaving it 0.

v5: Skip computing min_hblank if the symbol TG is used, instead of
    clearing it (Chaitanya)
v8: Split from the symbol TG parameter computation patch (Chaitanya)

Bspec: 68922
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 1c2774bb1826b6706e8eac5d5ef1d3b52bdbae60..893629a810bbef8feac204f62f8319ee52e9008f 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3862,6 +3862,10 @@ void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state)
 	if (DISPLAY_VER(display) < 30)
 		return;
 
+	/* The Min Hblank mechanism must not be used with the symbol based timing generator */
+	if (crtc_state->dp_symbol_tg.enable)
+		return;
+
 	/* MIN_HBLANK should be set only for 8b/10b MST or for 128b/132b SST/MST */
 	if (!is_mst && !intel_dp_is_uhbr(crtc_state))
 		return;

-- 
2.25.1

