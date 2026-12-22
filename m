Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B4B606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GXgADOOd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3706910FBE2;
	Tue, 22 Dec 2026 18:31:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8B3E10FBDA;
 Tue, 22 Dec 2026 18:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797964292; x=1829500292;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=SAgmRHrYW1/iCRre8A7ciimBZBI8X7VYxHeZutu06OU=;
 b=GXgADOOdmQFwyxzbHZZXu6bZ4orv8pImV1LMuj5ff5oSJfGstMMlRjmT
 +ekPAfUPrVL/gI4IkgORJnqFvuheEv4dvJ53dyxlo5FUS7m5aJFHFpAKI
 xf1HkpLPeqo38L+sZ1NNpIQWBcjawjnUp7EO9mkdUxeEPvUkk1gC1PRDR
 ZmPSuvPIrGNdWf2yV0PslyAulxLTAs7FpI34A/7BMgMtzeWYrktQQQEY6
 vpiUHxqJiSqNQMYCdrxecQ2M5e0M9kqUX7ECdeBzlLqUlf+r/sHR9kj+6
 /rT4IobTN/cy9owmibTbd5+BH7tZk/ENoHos+oUDdrJuRFzvD4GvXLrTs A==;
X-CSE-ConnectionGUID: QHYi4mUgT5KomyPgfe2fEw==
X-CSE-MsgGUID: TpaemF7IR6aBJItmsYVlbw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7041028"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7041028"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:31:32 -0800
X-CSE-ConnectionGUID: Q4iaFPjARfWHxzsB6LT98Q==
X-CSE-MsgGUID: IpDRMU8hRqO9IMQwouWYBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="16243977"
Received: from srr4-3-linux-101-amanna.iind.intel.com ([10.190.238.88])
 by fmviesa001.fm.intel.com with ESMTP; 22 Dec 2026 10:31:30 -0800
From: Animesh Manna <animesh.manna@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: jouni.hogander@intel.com, jani.nikula@intel.com, suraj.kandpal@intel.com,
 Animesh Manna <animesh.manna@intel.com>
Subject: [PATCH v8 04/20] drm/dp: Add DPCD definition for USB4 CL1 exit time
Date: Wed, 23 Dec 2026 00:00:10 +0530
Message-ID: <20261222183110.3466923-5-animesh.manna@intel.com>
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

Add the USB4 CL1 exit time register (0xe002a) of the DP tunneling
capabilities. The exit time is reported in 10 us units and is needed to
compute the AUX-less ALPM wake time when DP is tunneled over USB4.

Cc: Jouni Högander <jouni.hogander@intel.com>
Cc: dri-devel@lists.freedesktop.org
Signed-off-by: Animesh Manna <animesh.manna@intel.com>
---
 include/drm/display/drm_dp.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/drm/display/drm_dp.h b/include/drm/display/drm_dp.h
index 03dd713ff64d..221bd2b05499 100644
--- a/include/drm/display/drm_dp.h
+++ b/include/drm/display/drm_dp.h
@@ -1507,6 +1507,9 @@
 #define DP_TUNNELING_MAX_LANE_COUNT			0xe0029
 #define  DP_TUNNELING_MAX_LANE_COUNT_MASK		0x1f
 
+#define DP_USB4_CL1_EXIT_TIME				0xe002a
+#define  DP_USB4_CL1_EXIT_TIME_MASK			0x3f	/* in 10 us units */
+
 #define DP_TUNNELING_MAIN_LINK_CHANNEL_CODING		0xe002b
 #define  DP_128B132B_DP_SUPPORTED			(1 << 0)
 
-- 
2.43.0

