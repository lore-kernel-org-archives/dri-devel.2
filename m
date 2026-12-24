Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93B9606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VWfejc05
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C93610FDF4;
	Thu, 24 Dec 2026 09:03:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB9AD10FDC0;
 Thu, 24 Dec 2026 09:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798102944; x=1829638944;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=0oJmp7w332i7DAE9zggYacoHzJmTF0sM0CwoQ4gENzs=;
 b=VWfejc05P3ItnYF6TM0f0TawH4T8fh1rBcwcEP88Lz7DL7WzHg3SdpKx
 96XBICvEi/SCDIMICKQ2lYQYW6ljD1iMPKluO/PqDk4eaqUfJEhS7INE8
 /P1AYu63TPnqhTYQA4Em8UnakmjlWUu233eDvLgrs0nK2NEnUKTUk1DaW
 4lsfqW+MnHjF1hPG9F1r7+26GNTdrj5XybrUlxI2805Ji6/yonsbSO0qn
 1PbsmkIRNi+PtPTqrTAWtSxatq7YjKtbaQUOF9axh2Sf9Fg4Y6u9JhjF4
 pz8ibZB+u0niFXRB9W4l6wzoeOOe1c0vV4aO9B1iFwUUJ5Y7Sbrmmk0mu g==;
X-CSE-ConnectionGUID: Qm3S+PJCTHSas5UqA+o40Q==
X-CSE-MsgGUID: Vh+my9JOTRe5OB7e9+ysIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7354312"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7354312"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 01:02:23 -0800
X-CSE-ConnectionGUID: 1E4U+RWzSw6K3hylQ+w3aw==
X-CSE-MsgGUID: YI1rA6JWQ+eNIBfnBVPJlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="17274800"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa009.jf.intel.com with ESMTP; 24 Dec 2026 01:02:22 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Thu, 24 Dec 2026 14:26:56 +0530
Subject: [PATCH v8 11/19] drm/i915/dp: Don't compute the Min Hblank with
 the symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-vlk-64036-dp-symbol-tg-v8-11-c193173c6215@intel.com>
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
index 76d35f8a73ff291fdeba8471b9346e0156f24411..8ba83ad1c0dc7565eb75018c98944d4d9aef11b4 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3814,6 +3814,10 @@ int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 	if (DISPLAY_VER(display) < 30)
 		return 0;
 
+	/* The Min Hblank mechanism must not be used with the symbol based timing generator */
+	if (crtc_state->dp_symbol_tg.enable)
+		return 0;
+
 	/* MIN_HBLANK should be set only for 8b/10b MST or for 128b/132b SST/MST */
 	if (!is_mst && !intel_dp_is_uhbr(crtc_state))
 		return 0;

-- 
2.25.1

