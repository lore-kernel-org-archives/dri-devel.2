Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4215606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YWSuIpJ7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56F3F11289F;
	Thu, 10 Dec 2026 08:59:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 516E910E8A8;
 Thu, 10 Dec 2026 08:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796893145; x=1828429145;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=GI79y/1m54rxa5DZKETHWOSRHT5xl/N9vWfHzGJQh9Y=;
 b=YWSuIpJ7HsBfW+h7D4BloXSsndCZDwRt4ty+gn69V9Sgf0Zzdi1feBe8
 k8Mto7oRMwyEuqOpTQ/gnPmv3dO3hIpZ/Nwy0zVviHIDTQhJExCuMiXc8
 QC/9HYg+zeHCbwVNcCelOMQXgCn2AxLGubD3Q8jqD5xD5HyhfaPl9jbsd
 Ah09J8C8dbG8hHEsmedY7TeQLcI6L2h+JNZyT3fCRbpjbJrZOxT6ciXV6
 WCm+1PJGW1VvT/JKmg1p/qDrwHfedTsV1TrP3LWXaOj4nMyYvNNSXMfYL
 6zNJPkVNe29U2zPvx9ySvpFkUKvHGj3Iv87lp2CulGWERHETeFhB6gaiz A==;
X-CSE-ConnectionGUID: rs7hwtfxQimA5zbYLGXjjg==
X-CSE-MsgGUID: xvNx36j0RZCtkOUMBXzdag==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5788830"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5788830"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:05 -0800
X-CSE-ConnectionGUID: OzsuzRgzT1iB75zw6pSqog==
X-CSE-MsgGUID: EDocFL13SdG6y0y2deGANg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15560226"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:59:01 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jani.nikula@intel.com
Subject: [PATCH v2 0/6] drm/displayid: cleanups and refactors
Date: Thu, 10 Dec 2026 10:58:52 +0200
Message-ID: <cover.1796893097.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add helpers for checking data block ids, and more. v2 is a rebase with a
few tweaks.

Jani Nikula (6):
  drm/displayid: add displayid_block_rev() helper for block revision
  drm/displayid: convert data block ids to enum displayid_data_block_id
  drm/displayid: add displayid_is_block() for checking data block ids
  drm/displayid: add displayid_is_cta_block()
  drm/edid: use displayid_is_block() and displayid_is_cta_block()
  drm/edid: use container_of_const() to get at the enclosing displayid
    struct

 drivers/gpu/drm/drm_displayid.c          | 50 +++++++++++++
 drivers/gpu/drm/drm_displayid_internal.h | 91 ++++++++++++++----------
 drivers/gpu/drm/drm_edid.c               | 58 ++++++---------
 3 files changed, 125 insertions(+), 74 deletions(-)


base-commit: f055ffb5a80087df29113c38075a2dbfb29a8b34
-- 
2.47.3

