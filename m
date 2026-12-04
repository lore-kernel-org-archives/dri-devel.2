Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50871606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=InHYRf9c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97BA2112DDA;
	Fri,  4 Dec 2026 09:20:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 542A7112DD0;
 Fri,  4 Dec 2026 09:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796376024; x=1827912024;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=egb363QNckFIaUyueeRiQUPIgyPOTnnpGUSg69+D1iM=;
 b=InHYRf9cP//sYFtIXkkbxWlOW1c4PTg1UJglX9wJDDcNMO4ZoHdABjmH
 uu5CUjtT5LAAZHB+rKNZpRJ6GS8s0UBthQZXlqVB4nStG+cOaY1By7grC
 k1Qy9dnTV+hqPULk/KijJ03Dg+LfccHrBLsUSr1dmKd/RDBDl8XV9v4Lm
 oA6CvcxTKxZOaPcSgGvZhbiZOrs6aC/WOi+MhhQwb7k/q1dlFinTg/PKX
 MYy6l01t0CuMV4xR7utY87dS5neO5lvdw2+/15kx7CZVMUztFWxMENgiS
 OMj6hlJgGfJZpyoNcYND8tZbIgDDLQYCS+9xRLpiNkXju+6MGcAG2vydO Q==;
X-CSE-ConnectionGUID: IfJufkiyTUyqy1I2NVK9BA==
X-CSE-MsgGUID: 6rnvgbj4T9iDuulGv+skRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="108974"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="108974"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:18 -0800
X-CSE-ConnectionGUID: TrA4JUVrRE6WWyI0UJ+YFw==
X-CSE-MsgGUID: t/Sqv2d8TAKLyYFaFgGAzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13864004"
Received: from srr4-3-linux-103-aknautiy.iind.intel.com ([10.223.34.160])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:16 -0800
From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, alexander.kaplan@sms-medipool.de,
 suraj.kandpal@intel.com, Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Subject: [PATCH v5 02/15] drm/i915/dp: Account for FRL 16b/18b encoding
 overhead
Date: Fri,  4 Dec 2026 14:27:33 +0530
Message-ID: <20261204085746.391918-3-ankit.k.nautiyal@intel.com>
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

HDMI 2.1 FRL uses 16b/18b line coding, so only 16/18 of the raw FRL
rate carries payload. The FRL bandwidth check compared the required
bandwidth against the raw rate of the PCON and the sink, and so
accepted modes that cannot be carried.

Use the payload bandwidth for the check. The requirement is still
estimated from the full pixel clock including blanking, so it remains
an upper bound.

Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 179e0d8b89c2..c0cf0938a7b6 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1206,8 +1206,11 @@ intel_dp_frl_bw_valid(struct intel_dp *intel_dp, int target_clock,
 	max_frl_bw = min(intel_dp->dfp.pcon_max_frl_bw,
 			 intel_dp_hdmi_sink_max_frl(intel_dp));
 
-	/* converting bw from Gbps to Kbps*/
-	max_frl_bw = max_frl_bw * 1000000;
+	/*
+	 * Convert the rate from Gbps to kbps. FRL uses 16b/18b line coding, so
+	 * only 16/18 of the raw rate carries payload.
+	 */
+	max_frl_bw = max_frl_bw * 1000000 * 16 / 18;
 
 	/* #FIXME check bandwidth with DSC if both PCON and HDMI sink support DSC */
 	if (target_bw > max_frl_bw)
-- 
2.50.1

