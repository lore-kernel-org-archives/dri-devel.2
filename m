Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DE3606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fdY2Gxer
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DE6710E50B;
	Wed, 23 Dec 2026 04:17:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CEBC10E28E;
 Wed, 23 Dec 2026 04:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797999441; x=1829535441;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=JHRyC+EHbskobyR2mRK0HKf4IfoWhldoH9Zm9ehxpw4=;
 b=fdY2GxernoX+Ue5rS5SW+0fj0W1JAhml6KzvrgeBy8MQEVx8wddlfn2h
 xK66U+vmAZeqN7XSd+NlaKfIMJj/UHUoqBl2CS+DOMYVXCnymk/50EXLf
 lFqLyS3tCutMNy0mIeJZlJK8Ap/xhRYykIX44FQQiPEc4zgUkDHCgVkOi
 6lCluTlvTIsYkqKoEKUEplxY+14kEImTUeaaBoyD4bzJPmLTYmoHlAde1
 rmMlBz3laGFWRGEcJCof8yuNzg8hkCG7Z+qgoqFSNPo5rFPw7cDuBKsrW
 haIFx6zQDEE+5zqX/8CW6SeCwFOmtwVrFZhoMl0EPYszV/x7YYdj9i+Kn g==;
X-CSE-ConnectionGUID: 3UHXExWWRMGoeHHb4KdI6Q==
X-CSE-MsgGUID: E5CMT6JSRFuMwWYPjIQhtg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7039255"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7039255"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 20:17:18 -0800
X-CSE-ConnectionGUID: oVXzTw1OTku5xvJ2/lMppw==
X-CSE-MsgGUID: 3LNvoA37RaKi3MGsQFgFQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19448772"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 20:17:16 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Wed, 23 Dec 2026 09:41:50 +0530
Subject: [PATCH v2 1/3] drm/i915/dp: Apply the VBT data rate override to
 all DP ports
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-uhbr13-v2-1-b75b5c02e0bf@intel.com>
References: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
In-Reply-To: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
Cc: Uma Shankar <uma.shankar@intel.com>, suraj.kandpal@intel.com, 
 Arun R Murthy <arun.r.murthy@intel.com>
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

VBT 263+ has a per port data rate override mask in the child device
config. A set bit masks the corresponding link rate and the next higher
rate is used instead. So far only eDP honoured it.

Platforms with UHBR13.5 need a per port way to disable that rate while
keeping UHBR10 and UHBR20, e.g. when the retimer on the port can't do
13.5 Gbps. That is the VBT override mask bit 10, which is not eDP
specific.

Filter the sink rates of non-eDP ports with the override mask as well and
rename the helpers accordingly.

Bspec: 20124
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_bios.c |  4 ++--
 drivers/gpu/drm/i915/display/intel_bios.h |  4 ++--
 drivers/gpu/drm/i915/display/intel_dp.c   | 37 ++++++++++++++++---------------
 3 files changed, 23 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
index bcb379ec097af9a590a69c4cde457964caca3607..2fd24d4067f86590343713e192fe38ce2880497d 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.c
+++ b/drivers/gpu/drm/i915/display/intel_bios.c
@@ -2622,8 +2622,8 @@ int intel_bios_dp_max_lane_count(const struct intel_bios_encoder_data *devdata)
 }
 
 bool
-intel_bios_encoder_reject_edp_rate(const struct intel_bios_encoder_data *devdata,
-				   int rate)
+intel_bios_encoder_reject_dp_rate(const struct intel_bios_encoder_data *devdata,
+				  int rate)
 {
 	if (!devdata || devdata->display->vbt.version < 263)
 		return false;
diff --git a/drivers/gpu/drm/i915/display/intel_bios.h b/drivers/gpu/drm/i915/display/intel_bios.h
index 196b8b3f434f54c7db4bcc3bfc721d2d9c1de530..0942c2d07e311239d5da79d800a15cdeda48f1b8 100644
--- a/drivers/gpu/drm/i915/display/intel_bios.h
+++ b/drivers/gpu/drm/i915/display/intel_bios.h
@@ -101,8 +101,8 @@ bool intel_bios_encoder_is_lspcon(const struct intel_bios_encoder_data *devdata)
 bool intel_bios_encoder_lane_reversal(const struct intel_bios_encoder_data *devdata);
 bool intel_bios_encoder_hpd_invert(const struct intel_bios_encoder_data *devdata);
 enum port intel_bios_encoder_port(const struct intel_bios_encoder_data *devdata);
-bool intel_bios_encoder_reject_edp_rate(const struct intel_bios_encoder_data *devdata,
-					int rate);
+bool intel_bios_encoder_reject_dp_rate(const struct intel_bios_encoder_data *devdata,
+				       int rate);
 enum aux_ch intel_bios_dp_aux_ch(const struct intel_bios_encoder_data *devdata);
 int intel_bios_dp_boost_level(const struct intel_bios_encoder_data *devdata);
 int intel_bios_dp_max_lane_count(const struct intel_bios_encoder_data *devdata);
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index bc7d86d83cc91116843c61cf2f2f131947e5b8ef..d7a7435866a82bfb6c655907c523acaff3bf8bc3 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -294,6 +294,23 @@ static void intel_dp_set_dpcd_sink_rates(struct intel_dp *intel_dp)
 	intel_dp->num_sink_rates = i;
 }
 
+static void
+intel_dp_set_data_override_rates(struct intel_dp *intel_dp)
+{
+	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
+	int *sink_rates = intel_dp->sink_rates;
+	int i, count = 0;
+
+	for (i = 0; i < intel_dp->num_sink_rates; i++) {
+		if (intel_bios_encoder_reject_dp_rate(encoder->devdata,
+						      intel_dp->sink_rates[i]))
+			continue;
+
+		sink_rates[count++] = intel_dp->sink_rates[i];
+	}
+	intel_dp->num_sink_rates = count;
+}
+
 static void intel_dp_set_sink_rates(struct intel_dp *intel_dp)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
@@ -4950,23 +4967,6 @@ static void intel_edp_mso_init(struct intel_dp *intel_dp)
 	intel_dp->mso_pixel_overlap = mso ? info->mso_pixel_overlap : 0;
 }
 
-static void
-intel_edp_set_data_override_rates(struct intel_dp *intel_dp)
-{
-	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
-	int *sink_rates = intel_dp->sink_rates;
-	int i, count = 0;
-
-	for (i = 0; i < intel_dp->num_sink_rates; i++) {
-		if (intel_bios_encoder_reject_edp_rate(encoder->devdata,
-						       intel_dp->sink_rates[i]))
-			continue;
-
-		sink_rates[count++] = intel_dp->sink_rates[i];
-	}
-	intel_dp->num_sink_rates = count;
-}
-
 static void
 intel_edp_set_sink_rates(struct intel_dp *intel_dp)
 {
@@ -5025,7 +5025,7 @@ intel_edp_set_sink_rates(struct intel_dp *intel_dp)
 	else
 		intel_dp_set_sink_rates(intel_dp);
 
-	intel_edp_set_data_override_rates(intel_dp);
+	intel_dp_set_data_override_rates(intel_dp);
 }
 
 static void intel_edp_wake_sink(struct intel_dp *intel_dp)
@@ -5153,6 +5153,7 @@ void intel_dp_update_sink_caps(struct intel_dp *intel_dp)
 	struct intel_display *display = to_intel_display(intel_dp);
 
 	intel_dp_set_sink_rates(intel_dp);
+	intel_dp_set_data_override_rates(intel_dp);
 	intel_dp_set_max_sink_lane_count(intel_dp);
 	/*
 	 * Handle unexpected sink cap changes, or a race between setting

-- 
2.25.1

