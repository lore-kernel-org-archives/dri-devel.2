Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD2F606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fk5z6i8F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BCD010FFE2;
	Tue, 15 Dec 2026 14:59:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8D8410FFC8;
 Tue, 15 Dec 2026 14:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797346738; x=1828882738;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=BzGc2n/i1HI29jkvnZ6E92kfcVwohy0Hm6T+82u9bls=;
 b=Fk5z6i8FoSMNPwfpT27P3K92+KFlRqM1OmhIM88ARgXyxZ6vgb9MXCcZ
 53Cai2tClYxanlLz+mPl9hnyOyio1G+Y4r0gClUc3qhFtuVugjX21sakS
 dqnCs8YcTYjSSrK0pRKfdHCMpKihuFn3axdf4WhUWelcxHL/ZI9RZy+VA
 YXh6lKyhkuGyXSXRFs9FJYUDLgRiPwadl68YZxYaDE6+hDIuptGgm2QVM
 mEzr7vZCvsZ/02yJEn2wPrK39BdKhYoiV0MCtP3dRvAfkHzX6zpyJNsma
 NyVn+b4elsXYcbFfUpKREAhPjzoCTf89Hhiux1Jj1y+PFaV7k8dK1ONUF w==;
X-CSE-ConnectionGUID: BHeS9PrcQS6afT5zF67eCg==
X-CSE-MsgGUID: UBR3HPcjR8mdcFxcx+pdCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6283173"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283173"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:58:57 -0800
X-CSE-ConnectionGUID: Z7gZ7k9ATY+sORmtTPzAQg==
X-CSE-MsgGUID: 9j9Rupj3QRmrk23ob7FxTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17282098"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 06:58:56 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v1 04/11] drm/i915/cursor: Add cursor colour register
 definitions
Date: Tue, 15 Dec 2026 20:05:51 +0530
Message-ID: <20261215143558.3437547-5-chaitanya.kumar.borah@intel.com>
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

Add the definitions of the cursor registers needed to program the
cursor colour pipeline: the CSC enable bit in CURCNTR, the CSC
coefficients and the colour control register with the tone mapping
controls.

No functional change.

Bspec: 50371, 50369, 50370
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_cursor_regs.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_cursor_regs.h b/drivers/gpu/drm/i915/display/intel_cursor_regs.h
index da2f9630ae2d..cb85ae273abe 100644
--- a/drivers/gpu/drm/i915/display/intel_cursor_regs.h
+++ b/drivers/gpu/drm/i915/display/intel_cursor_regs.h
@@ -28,6 +28,7 @@
 #define   MCURSOR_PIPE_SEL(pipe)	REG_FIELD_PREP(MCURSOR_PIPE_SEL_MASK, (pipe))
 #define   MCURSOR_PIPE_GAMMA_ENABLE	REG_BIT(26)
 #define   MCURSOR_PIPE_CSC_ENABLE	REG_BIT(24) /* ilk+ */
+#define   MCURSOR_CSC_ENABLE		REG_BIT(16)
 #define   MCURSOR_ROTATE_180		REG_BIT(15)
 #define   MCURSOR_TRICKLE_FEED_DISABLE	REG_BIT(14)
 #define   MCURSOR_MODE_MASK		0x27
@@ -74,6 +75,15 @@
 #define _CURASURFLIVE		0x700ac /* g4x+ */
 #define CURSURFLIVE(dev_priv, pipe)	_MMIO_CURSOR2((dev_priv), (pipe), _CURASURFLIVE)
 
+#define _CUR_COLOR_CTL_A	0x700c0
+#define CUR_COLOR_CTL(display, pipe)	_MMIO_CURSOR2((display), (pipe), _CUR_COLOR_CTL_A)
+#define   CUR_TONE_MAP_ENABLE		REG_BIT(15)
+#define   CUR_TONE_MAP_FACTOR_MASK	REG_GENMASK(9, 0)
+#define   CUR_TONE_MAP_FACTOR(x)	REG_FIELD_PREP(CUR_TONE_MAP_FACTOR_MASK, (x))
+
+#define _CUR_CSC_COEFF_A	0x700d0
+#define CUR_CSC_COEFF(display, pipe, i)	_MMIO_CURSOR2((display), (pipe), _CUR_CSC_COEFF_A + (i) * 4)
+
 /* skl+ */
 #define _CUR_WM_A_0		0x70140
 #define _CUR_WM_B_0		0x71140
-- 
2.50.1

