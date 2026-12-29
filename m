Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CC5606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nu8IAkPc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADB5F10F686;
	Tue, 29 Dec 2026 14:54:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A4B510E774;
 Tue, 29 Dec 2026 14:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798556064; x=1830092064;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=71RuwI98BMfg0yHlg7ewSuOwUO4r7PmHueepz/av99w=;
 b=nu8IAkPcaJNA9P/2OGJRrM4TOjpsI6OV+HfznjDjHxZX/X+CQQhRzwtP
 kriNtNQ+E3Netu2PJL975gAmfa6+yA2Gg7KHgup2PD2G5lEbqrSSdEdZH
 aZHwfGysroyHWAFrjQ9EOhvhLELzCy9zs21mZ4d5Di4r66demXRdKIQhw
 HozceRYtuohhcHYjaxaICrU29PbP24EgHNbSNiQVzRtRs0bIM6cN43o/L
 C7NrXyhmmExoXr3UdZgkd0o4DYifANFd4DFjcMABHu8KwNmjGP5msdlqR
 ur9NVdSurFQexbcwxyUXO+YiWWp/WA6HvebItERZF+SFVFWDXQDPeoXPY w==;
X-CSE-ConnectionGUID: jO7nrHAOTwCAKP/OsE26xA==
X-CSE-MsgGUID: fQyV5n4qRLm5g+eZMQCWNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7359304"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7359304"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:54:24 -0800
X-CSE-ConnectionGUID: AIGtZMQ0QAmTRCKUqqYqBA==
X-CSE-MsgGUID: dkC+OIt4R7eGoWpX72B98w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20528444"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 06:54:22 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 20:18:09 +0530
Subject: [PATCH v10 11/19] drm/i915/dp: Don't compute the Min Hblank with
 the symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v10-11-cdaa1f51f953@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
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
index 395b59b4b56964fd45eaa0c6804d37b87e8d15e4..46af43514b1b31576ae35806a713fa28e425ccfe 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3865,6 +3865,10 @@ void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state)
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

