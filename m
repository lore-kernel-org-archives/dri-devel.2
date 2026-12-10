Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CAD606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KWH7kw1s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C1D511285D;
	Thu, 10 Dec 2026 08:14:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B58E91126BD;
 Thu, 10 Dec 2026 08:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796890464; x=1828426464;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=a3KmY1Cl+Tymt9YDGA+ea1RFyOYSFyTM7dP3vKdgtg4=;
 b=KWH7kw1sLr1YM3HFrEY2v568ia55x+ApiY0dc705TGdPfVoTgoCavtVp
 HbTSfd8737gxXKkOGGIJg2dIGlE1IYVQjmGCI87C6p6K1A89Sxxz+LyWz
 QQe+KJzyDNPsCmvmLerN9Tuawx9eGKnWrKaonkI+SoRehyO2kxWBgopmj
 tbcsvH6QYTCA81eS8lsw7ohaiHamrbd5GgGmRjoX1j5Gj2u8zhos+pjcC
 W7y0EK079ppYXdhLNwpwYFmhcBx8xR/YFX46SWMM45sRND5e0TwAUvFpp
 4Gd1PFkVCNF9IslY9YrnsR9NabwGEMps1ur5+xJJSiFwKhAfhWl0Ea8qA Q==;
X-CSE-ConnectionGUID: Rjklxl6aQOGSF0fG5jUaAg==
X-CSE-MsgGUID: S6HL5SB/S/ijJk9377VeoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5956558"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5956558"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:14:24 -0800
X-CSE-ConnectionGUID: bBmOIfQVRsG5Jp+LGSb9bA==
X-CSE-MsgGUID: 20TKWTHyReKTgC5ui6VRSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15479048"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa006.jf.intel.com with ESMTP; 10 Dec 2026 00:14:21 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 10 Dec 2026 13:39:03 +0530
Subject: [PATCH v7 05/13] drm/dp: Add the DPCD definitions of the Rx
 minimum Hblank
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-vlk-64036-dp-symbol-tg-v7-5-3565f5ad9bf3@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the DPCD registers with which an Rx enumerates its minimum Hblank
requirement, in link layer symbol cycles, for 8b/10b and 128b/132b.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 include/drm/display/drm_dp.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/drm/display/drm_dp.h b/include/drm/display/drm_dp.h
index a2a7338552e1336db60727a91478e009196c68b0..2ba914ca599f708a598c41aa7ac0c183c08a92a5 100644
--- a/include/drm/display/drm_dp.h
+++ b/include/drm/display/drm_dp.h
@@ -1224,6 +1224,11 @@
 # define DP_AS_SDP_FAVT_PAYLOAD_FIELDS_PARSING_SUPPORTED			BIT(2) /* 2.1 */
 # define DP_VSC_EXT_SDP_FRAMEWORK_VERSION_1_SUPPORTED				BIT(4)
 
+#define DP_RX_MIN_HBLANK_8B10B				0x221a /* 2.1 */
+#define DP_RX_MIN_HBLANK_128B132B			0x221b /* 2.1 */
+# define DP_RX_MIN_HBLANK_MASK				0x0f
+# define DP_RX_MIN_HBLANK_ENABLE			BIT(4)
+
 #define DP_128B132B_SUPPORTED_LINK_RATES       0x2215 /* 2.0 */
 # define DP_UHBR10                             (1 << 0)
 # define DP_UHBR20                             (1 << 1)

-- 
2.25.1

