Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E387606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FN+h1iju
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1F6A10FFF3;
	Tue, 15 Dec 2026 14:59:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2E8310FFD0;
 Tue, 15 Dec 2026 14:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346748; x=1828882748;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=zemC/fvdi2kjqAGPDz+GvcPZnVOVti3e6IDjYdkByeg=;
 b=FN+h1ijuLm4w52JMsu23jl1HS4UDMgbpBvOi7EqefTCgZ09S9LU+LlQm
 wjgT8lcjbDMzxR2Ixzu4jcMncJqoXn+qZsW5tp6oQwG1zGn7MzfRSb4bm
 MhYIm9aPqg3eRfrNOKDxVs0ESDXX2Jxf4PSLKIqW1iwABV6foN5h89iKE
 VtrKu2+pi7QMeSoM3wA6gIY3ypT1n29aFiXyxJkIYbwrVt8spplntkCTB
 6c2AEw2qu23+rinqI1yc76ZfOqIRjqCsB4vpYBzvjKA7alvYEk7iTkqW7
 WMeWKnycX3EgUpD4fw6CChr8jZG2gzb0m1uPxFUaRXjiBTtBR+O86xSS2 g==;
X-CSE-ConnectionGUID: 3rMFQlo5Qny51ZYjY/ZmjA==
X-CSE-MsgGUID: O29Evy5CRJSD+kJnIFE6+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283189"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283189"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:59:06 -0800
X-CSE-ConnectionGUID: ZEGuQprPQ4+I0IvKc3ruGQ==
X-CSE-MsgGUID: StyqEcaQRUiKUpSaqaJ3kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282166"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:59:06 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v1 10/11] drm/i915/cursor: Use the slow path for legacy
 updates with a color pipeline
Date: Tue, 15 Dec 2026 20:05:57 +0530
Message-ID: <20261215143558.3437547-11-chaitanya.kumar.borah@intel.com>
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

The legacy cursor fastpath rebuilds the hw plane state from the uapi
state without going through the colorops, which would drop the color
pipeline state programmed by an atomic commit. Take the slow path when
a color pipeline is set so that the colorops are carried through the
normal atomic check and the color state is preserved.

The slow path of a legacy cursor update still programs the registers
without waiting for the vblank, so the cost is limited to the atomic
commit overhead.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_cursor.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_cursor.c b/drivers/gpu/drm/i915/display/intel_cursor.c
index 155aec0d753e..4f7ca5f4feba 100644
--- a/drivers/gpu/drm/i915/display/intel_cursor.c
+++ b/drivers/gpu/drm/i915/display/intel_cursor.c
@@ -929,6 +929,14 @@ intel_legacy_cursor_update(struct drm_plane *_plane,
 	    intel_crtc_needs_fastset(crtc_state))
 		goto slow;
 
+	/*
+	 * The fastpath rebuilds the hw state without the colorops, which
+	 * would drop the color pipeline. Take the slowpath, the color
+	 * state is then preserved by the atomic helpers.
+	 */
+	if (old_plane_state->uapi.color_pipeline)
+		goto slow;
+
 	/*
 	 * If any parameters change that may affect watermarks,
 	 * take the slowpath. Only changing fb or position should be
-- 
2.50.1

