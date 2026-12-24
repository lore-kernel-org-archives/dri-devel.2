Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0312606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mcuJwFCS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8C9410FDE1;
	Thu, 24 Dec 2026 09:02:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A9D610FBED;
 Thu, 24 Dec 2026 09:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102959; x=1829638959;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=Un/KoQFB0Ri5DpX/E+Mcqq8FAkwejAD1nMih/D1AUUc=;
 b=mcuJwFCS+9yDSCoRHEglTyXOIfLXN00MAivuNn1qh4GeSBW0xZ7cDrIQ
 KMIef6Bvm/B81JHQ8PvSKXw3Odl88D94/jdCqxwRYHOUJHSlg5Mt44qxg
 oaP2kCaMtoTCJf6wZMCOzcRyMDC0Abop2UDJaptPBcHcNkKgo5oZBlDGe
 tfKgsWujlSoPcb37u1pGZ3XeyJ/e7ruUlSUzEuIFkN69XfScB/fqK1PJH
 ve6M28Fay9S1B2Gqa0LJ6y1lUin+U9IOtONNoRma2zokbXGFB8dTsb2K9
 RF/K0VsPSAee5+QH8FvEJYSvU9eMV53zV2dYGKomDkCpnRz/EHvq/4DYz A==;
X-CSE-ConnectionGUID: Ndh6N2ZcR+mFLBnuLQ0jzQ==
X-CSE-MsgGUID: +GCQ79dxTxOaJMASwH220Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354353"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354353"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:39 -0800
X-CSE-ConnectionGUID: pxxu49egQSaIcLQPwx3LRw==
X-CSE-MsgGUID: uxBx8S6VRDSkQIqmj+w1Ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274868"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:02:37 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:27:03 +0530
Subject: [PATCH v8 18/19] drm/i915/dp: Enable the DP symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-18-c193173c6215@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable symbol TG for 8b/10b MST and 128b/132b SST/MST on the platforms
supporting it.

v6: dropped debugfs knob (Jani N)
v8: Split the pixel TG fallback removal to the compute patch and the
    debugfs knob to a separate patch (Chaitanya)

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 7afd3303b9922ae513a0cb87e6a40f3d930a8ea4..0eaa10267ec3a384f6ac39edb5c2b931ec3a4d8d 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1307,15 +1307,13 @@ bool intel_dp_has_dsc(const struct intel_connector *connector)
 	return true;
 }
 
-/*
- * The symbol based timing generator is to be used for 8b/10b MST and 128b/132b
- * SST/MST, but only once all the pieces needed for that are in place, which is
- * done by a later patch.
- */
+/* The symbol based timing generator is used for 8b/10b MST and 128b/132b SST/MST */
 bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
 			    bool is_mst, bool is_uhbr)
 {
-	return false;
+	struct intel_display *display = to_intel_display(connector);
+
+	return HAS_DP_SYMBOL_TG(display) && (is_mst || is_uhbr);
 }
 
 static int

-- 
2.25.1

