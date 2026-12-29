Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F78606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iDxvpRdy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2601710F73C;
	Tue, 29 Dec 2026 15:44:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44A2010F735;
 Tue, 29 Dec 2026 15:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798559044; x=1830095044;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=71RuwI98BMfg0yHlg7ewSuOwUO4r7PmHueepz/av99w=;
 b=iDxvpRdyd4OpsANOC9p1VU+OJi5YtSxbou1FTv+UoapsGWnPVsPrya/q
 +kJ7oeu8djaX/TqqP3Qis3EPsmoGQ3MwUlTUJjVGFruZlitSt6jQgy7ID
 +BVf2Gio3ViEi6UP8FqTuXGGVVng4VFZY0+fugR+GJ09DGn+1Fj2gqHXT
 70AXySzK8hVYeoQgk8wBsXsWb1CLqMFPcL2WWw/GNj336VuCtXuRWlZ7/
 nsame5c4PhpxSuizavVdkmfc/Ut3xfR7jV1e9dY1KeR/QlVbL25D4vyiY
 GBYhqn1unBw8ygp5iBdamgIMRP4Vz3i/Grw4Xt4vducLAHMME/UfSsRcm A==;
X-CSE-ConnectionGUID: IgX1oItzQ6+CjFGo3FRpnA==
X-CSE-MsgGUID: ZrK0l2XoTWq5A4q8OfoZZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7429197"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7429197"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 07:44:04 -0800
X-CSE-ConnectionGUID: ovUwAH3NRU2h+FcHX29mzQ==
X-CSE-MsgGUID: 9KFsSgAtR2Cnzw8A7k8fLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20249503"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 07:44:02 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Tue, 29 Dec 2026 21:07:45 +0530
Subject: [PATCH v11 11/19] drm/i915/dp: Don't compute the Min Hblank with
 the symbol TG
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vlk-64036-dp-symbol-tg-v11-11-e306d093b529@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

