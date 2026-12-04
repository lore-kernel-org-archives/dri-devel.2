Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3772F606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=igS/xKxh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B9E8112DEA;
	Fri,  4 Dec 2026 09:20:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8580C112DFF;
 Fri,  4 Dec 2026 09:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796376045; x=1827912045;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8a1MInnUDNjqb85yRzRCO3/oBamzM6q15xnbSl8Ze8g=;
 b=igS/xKxhfMK81mnCSen8tR4LWlB1SiQSTEZk44963bBttWMJM+J0jB3f
 obN9Z8Y4T/dyPLKNZpswLcRlhViL5mg1tFjc52mx+v2sFZkBqkGsoAhi5
 mKtya6r3vu5yFX7RYwcZJ0eS1QsuxPWAFaPk95Ec8ksELwsQ7GqsEEoEw
 WVi+j0nOc9ozcMDIXbmTchhmf7WwCI9a2KnuTg85v0BJkxU4+9tGfqZxv
 nYWVoQ21lYWT4AuaNOh+/2m17zkf83paptlKbby47JTxoJ2USKnAfToK/
 5ZpljimFOx8ddVriBSD6vQ7ljZibkD5PIv8kbDc4rifb6kndkPFtWuNuF w==;
X-CSE-ConnectionGUID: uJkxv+CnRLaTiq6sQvX8lA==
X-CSE-MsgGUID: ETOQ/JR1RWSm8JH3nacWuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="109021"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="109021"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:27 -0800
X-CSE-ConnectionGUID: GeDeulsjTj6wh4SDw6/oSw==
X-CSE-MsgGUID: mYHyEheiQVG6Ll1Xbin38A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13864114"
Received: from srr4-3-linux-103-aknautiy.iind.intel.com ([10.223.34.160])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:26 -0800
From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, alexander.kaplan@sms-medipool.de,
 suraj.kandpal@intel.com, Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Subject: [PATCH v5 07/15] drm/i915/dp: Disable the PCON DSC encoder unless it
 is needed
Date: Fri,  4 Dec 2026 14:27:38 +0530
Message-ID: <20261204085746.391918-8-ankit.k.nautiyal@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PCON DSC encoder is only used when the PCON re-encodes the DP stream
as DSC 1.2 for the HDMI sink. Otherwise the PCON either decodes the
stream, or there is no DSC at all.

Currently the encoder is enabled with PPS override parameters whenever
the PCON and the HDMI sink support DSC 1.2, even for streams that do not
need it, and it is never disabled again.

Program the encoder only for the decode and re-encode operation, and
explicitly disable it for all the other operations.

Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 999faf29be45..a469766c0a6b 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -4610,6 +4610,13 @@ intel_dp_pcon_dsc_configure(struct intel_dp *intel_dp,
 	    !hdmi_is_dsc_1_2)
 		return;
 
+	if (crtc_state->pcon_config.dsc_op != INTEL_PCON_DSC_DECODE_ENCODE) {
+		ret = drm_dp_pcon_dsc_enc_disable(&intel_dp->aux);
+		if (ret < 0)
+			drm_dbg_kms(display->drm, "Failed to disable pcon DSC encoder\n");
+		return;
+	}
+
 	slice_height = intel_dp_pcon_dsc_enc_slice_height(crtc_state);
 	if (!slice_height)
 		return;
-- 
2.50.1

