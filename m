Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE53E606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gwuaVdei
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27E4A112DBB;
	Fri,  4 Dec 2026 09:20:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CECC112DBB;
 Fri,  4 Dec 2026 09:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796376019; x=1827912019;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=n2/ULs4Wkpi/McNDS6RVKPWa70a/n2m3rKgZ/MQGJaY=;
 b=gwuaVdeijj7lSYf58+ZqAPuxYmHoVIQM8W3vEdbxP5BDCIuR4NLvQXwm
 LWqiJrNp3WwIhgObp/z5zK6Vz7vUTu7ilakh7SDkUYBXgzs8on3USEPtN
 dauoyhdDqjho89wpV7RkmNAezw+eR0yLlq/I/y7cXwRcGtd4AvwoMghHJ
 ie5H7/fVYAEtMj4yLi/aDOO2/+FVWlGt8hmarFds+Qe4TbP0MU+BiHWjL
 AGZyoBRMWjaH/BVtc9+PSPwAOIUMGJaz0sA7IPYoADuJ2CjeHxKOoafBM
 1coonb7fxkDO2f3cJjM20UyPWBZjiyo38e38k7OTT3EXvlXcao6XZMJ80 A==;
X-CSE-ConnectionGUID: RWoHTekbS8erDZQDCDZ7Cw==
X-CSE-MsgGUID: +dQoKXH+R9eGN+DYGzLwkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="108963"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="108963"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:14 -0800
X-CSE-ConnectionGUID: tcbg/UM0RN2FM0uWBwAevg==
X-CSE-MsgGUID: 3eUbuWBYQJq1EImiOSaecQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13863972"
Received: from srr4-3-linux-103-aknautiy.iind.intel.com ([10.223.34.160])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:13:12 -0800
From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, alexander.kaplan@sms-medipool.de,
 suraj.kandpal@intel.com, Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Subject: [PATCH v5 00/15] DP-HDMI PCON DSC fixes
Date: Fri,  4 Dec 2026 14:27:31 +0530
Message-ID: <20261204085746.391918-1-ankit.k.nautiyal@intel.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first part of this series, which reworks the HDMI DSC helpers and
fixes the FRL/TMDS downstream bandwidth checks of a DP->HDMI 2.1 PCON,
is already merged. This is the rest of it, the PCON DSC operations.

A DP->HDMI 2.1 PCON that gets a compressed DP stream either decodes it,
if the HDMI link doesn't need DSC, or decodes it and encodes it again
for the HDMI sink, which is also how a DSC 1.1 stream is converted to
the DSC 1.2 that HDMI 2.1 needs. The driver doesn't pick the operation,
doesn't program the PCON DSC encoder per stream, and doesn't check that
the compressed bpp fits the FRL configuration.

The DP spec has three DSC operations for a PCON: pass-through, decoding,
and decoding with re-encoding. The re-encoding is defined only for a
DSC v1.1 source, and a DSC v1.2a (or higher) stream is meant to be passed
through. This series doesn't handle the pass-through: with the external
DP-HDMI 2.1 PCON dongle I tested (BizLink) it doesn't come up, and the
PCON drops the HPD and resets itself some seconds after the enable.
Decoding and re-encoding with the same dongle works, so the series
re-encodes a DSC 1.2a stream too, which is outside what the spec defines.
The pass-through can be added later, for the PCONs on which it works.

Tested with that external dongle and a 4k 240Hz HDMI 2.1 sink on PTL:
4k 60, 120 and 165Hz (decode), and 200 and 240Hz (decode and re-encode)
come up.

Rev2:
 - Rebase and address comments from Suraj.
 - Drop drm/i915/dp: Use FRL pair check for the DFP dotclock limit as no
   longer required.

Rev3:
 - Address Comments from Sashiko.
 - Account for FRL encoding overhead during bw calculation.
 - Pass pixel clock instead of using mode->crtc_clock to make it work
   with mode-valid case.
 - Clamp the target bpp only when it equals the pipe bpp to avoid
   missing the case when dsc min_bpp and max_bpp are same.

Rev4:
 - Add the PCON DSC operations as per DP Spec: decode,
   decode and re-encode, and pass-through for a DSC 1.2a stream.
 - Add the PCON DSC state to crtc_state, compute the operation and the
   PCON DSC encoder parameters in compute_config, and only program them
   at enable. Disable the PCON DSC encoder unless it is needed.
 - Enable DSC pass-through in the PCON, and limit the slice count and
   the compressed bpp of the DP stream to what the HDMI sink supports.
 - Store the FRL rate in crtc_state, use the regular or the DSC max FRL
   rate depending on the stream on the HDMI link, and retrain the FRL
   link from the link check work.
 - Use link bpp instead of pipe bpp in the target_bpp clamp patch and
   reuse intel_dp_output_format_link_bpp_x16(). (Suraj)

Rev5:
 - Rebase. The first part of the series is merged.
 - Drop the pass-through patches: pass-through of a DSC 1.2a stream
   doesn't work with the external PCON dongle I tested, decode and
   re-encode does, so use that for a DSC 1.2a stream too.
 - Add a patch to forget the PCON FRL training state on a long HPD.
 - Keep the FRL 16b/18b overhead in the uncompressed FRL check: without
   it 4k 165Hz at 10bpc and 4k 200Hz at 8bpc are accepted and don't
   come up.
 - Add a helper for the FRL payload bandwidth, used for the compressed
   bpp clamp and the check.
 - Reword the commit messages: a DSC 1.1 stream is converted to DSC 1.2,
   as HDMI 2.1 supports DSC 1.2 and beyond only.

Ankit Nautiyal (15):
  drm/i915/dp: Forget the PCON FRL training state on a long HPD
  drm/i915/dp: Account for FRL 16b/18b encoding overhead
  drm/i915/hdmi: Clamp the target_bpp only when it equals the link bpp
  drm/i915/dp: Add PCON DSC state to crtc_state
  drm/dp: Add a helper to disable the PCON DSC encoder
  drm/i915/dp: Compute the PCON DSC operation
  drm/i915/dp: Disable the PCON DSC encoder unless it is needed
  drm/i915/dp: Clamp PCON DSC bpp to the FRL link bandwidth
  drm/i915/dp: Add a helper for the FRL payload bandwidth
  drm/i915/dp: Compute the PCON DSC encoder parameters
  drm/i915/dp: Retrain the PCON FRL link from the link check work
  drm/i915/dp: Store the PCON FRL rate in the crtc state
  drm/i915/dp: Use the FRL rate of the stream on the HDMI link
  drm/i915/dp: Pick the bpc for a PCON DSC stream
  drm/i915/dp: Allow PCON DSC modes through the FRL bw check

 drivers/gpu/drm/display/drm_dp_helper.c       |  23 ++
 drivers/gpu/drm/i915/display/g4x_dp.c         |   2 +-
 .../drm/i915/display/intel_crtc_state_dump.c  |  16 +
 drivers/gpu/drm/i915/display/intel_ddi.c      |   4 +-
 .../drm/i915/display/intel_display_types.h    |  29 ++
 drivers/gpu/drm/i915/display/intel_dp.c       | 383 ++++++++++++------
 drivers/gpu/drm/i915/display/intel_dp.h       |   5 +-
 .../drm/i915/display/intel_dp_link_training.c |   5 +-
 drivers/gpu/drm/i915/display/intel_hdmi.c     |  23 +-
 drivers/gpu/drm/i915/display/intel_hdmi.h     |   3 +-
 include/drm/display/drm_dp_helper.h           |   1 +
 11 files changed, 370 insertions(+), 124 deletions(-)

-- 
2.50.1

