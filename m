Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5803606A684
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kFDxj/bm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08EC7112E05;
	Fri,  4 Dec 2026 09:20:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2DD9112DF9;
 Fri,  4 Dec 2026 09:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796376040; x=1827912040;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=9UmKejwhA9Jj1rki4dH7wO7dQpksgdoG8SGS0jYiAMc=;
 b=kFDxj/bmRz4knU+5KbvQkPnRLCb8a4i9L08zmN4eoe27MFOklrwby6o+
 w3RjwHClJwhFnHULKoLdt5zfsrxAgpLos+kV7DylTtfxzQWXu+zCSdafP
 AunO9KlhPXcB9J2lUmHEBD4eyZfMzW5aneXAV0w1PWA45VSG0jQ0yf1C2
 f4ZWPrtyCL8QyAv+pX9Q7ImmEFFVGJd7/wyhGzOWzizh28/07o/pmeqMG
 QxDPJbus3MmHmgDQvqhIlb8srrzKnASId19xsviAz5MVouzoGDHUaGd7K
 aMsnj4wLNPgfVPtTuHwHyr+cVSXPQT31zB6q7FSMMIY/eZ0zmdrVFhUeB g==;
X-CSE-ConnectionGUID: 0nFGjel+Rq6bnqSbd+ZNyA==
X-CSE-MsgGUID: BBCIzWtdQzy9iEyvHddmPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="109039"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="109039"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:32 -0800
X-CSE-ConnectionGUID: z08qn3TOSHi6TlnnetHJ7g==
X-CSE-MsgGUID: phZoiXtAQ0WL815NkoxOiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13864144"
Received: from srr4-3-linux-103-aknautiy.iind.intel.com ([10.223.34.160])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:30 -0800
From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, alexander.kaplan@sms-medipool.de,
 suraj.kandpal@intel.com, Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Subject: [PATCH v5 09/15] drm/i915/dp: Add a helper for the FRL payload
 bandwidth
Date: Fri,  4 Dec 2026 14:27:40 +0530
Message-ID: <20261204085746.391918-10-ankit.k.nautiyal@intel.com>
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

The payload bandwidth of the HDMI FRL link is limited by both the PCON
and the HDMI 2.1 sink. Add a helper for it, so that the following
changes can use it as well.

No functional change.

Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index e84c060e5563..ca218481182f 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1190,6 +1190,18 @@ static int frl_required_bw(int clock, int bpc,
 	return clock * bpc * 3;
 }
 
+/*
+ * Both the PCON and the HDMI 2.1 sink limit the FRL rate. FRL uses 16b/18b
+ * line coding, so only 16/18 of the raw rate carries payload. Returns kbps.
+ */
+static int intel_dp_hdmi_frl_payload_bw(struct intel_dp *intel_dp)
+{
+	int max_frl_rate = min(intel_dp->dfp.pcon_max_frl_bw,
+			       intel_dp_hdmi_sink_max_frl(intel_dp));
+
+	return max_frl_rate * 1000000 * 16 / 18;
+}
+
 static enum drm_mode_status
 intel_dp_frl_bw_valid(struct intel_dp *intel_dp, int target_clock,
 		      int bpc, enum intel_output_format sink_format,
@@ -1204,14 +1216,7 @@ intel_dp_frl_bw_valid(struct intel_dp *intel_dp, int target_clock,
 	target_bw = frl_required_bw(target_clock, bpc, sink_format);
 
 	/* check for MAX FRL BW for both PCON and HDMI2.1 sink */
-	max_frl_bw = min(intel_dp->dfp.pcon_max_frl_bw,
-			 intel_dp_hdmi_sink_max_frl(intel_dp));
-
-	/*
-	 * Convert the rate from Gbps to kbps. FRL uses 16b/18b line coding, so
-	 * only 16/18 of the raw rate carries payload.
-	 */
-	max_frl_bw = max_frl_bw * 1000000 * 16 / 18;
+	max_frl_bw = intel_dp_hdmi_frl_payload_bw(intel_dp);
 
 	/* #FIXME check bandwidth with DSC if both PCON and HDMI sink support DSC */
 	if (target_bw > max_frl_bw)
-- 
2.50.1

