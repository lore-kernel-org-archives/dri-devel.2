Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5381606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QEInGfV6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32A6B10EC27;
	Thu, 10 Dec 2026 18:31:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D513F10EC27;
 Thu, 10 Dec 2026 18:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796927508; x=1828463508;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=9obtCk3QdQE8SXwMROma8Lejxwk7ayZybWzwJG9RkvM=;
 b=QEInGfV6qpnVP+OuJNP1k2qEVs9rzcWJYbcbzTUlqfCzw7Nmc7VHIrvH
 Xenw2RiwYzEtZkip+d0PRS33U0y+9oshKNYAq1Ol3xaO4T7a3U9h/Q031
 jrhtVXTOgx1IrIv6eb+aT3/tpPP5LiEeErq+a60bpMXghsT0igoX7WSmY
 lqFH5xUYcf6fTWFIVF1N62N/jy4SXKtbc4mjwm8alhinS2YxvHdAa2yGo
 LnsgseBF0xQ5gCxCIq4lMhlPJl9sS7WS2tHIFEVtvHzQGb/S6qfss5MfB
 mvBF95zCK4WYB49eYhc5m8EQ9ebQA6fDt9Orjj2OgZwHPRc05BBCRaLT1 g==;
X-CSE-ConnectionGUID: lJnKkWKOSomIRGZWIuiq9Q==
X-CSE-MsgGUID: y0t1iyxPQp6Hef7dnsidYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5815695"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5815695"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:31:43 -0800
X-CSE-ConnectionGUID: hczqgN2/TTChWapVvEPqDg==
X-CSE-MsgGUID: mFel9bjLRAuGV463+FBEUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15783820"
Received: from rabbit.fm.intel.com ([10.36.54.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:31:42 -0800
From: Jonathan Cavitt <jonathan.cavitt@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: alex.zuo@intel.com, jonathan.cavitt@intel.com,
 intel-xe@lists.freedesktop.org
Subject: [PATCH v2 0/2] drm/drm_gpusvm: Convert drm_gpusvm struct flags to u16
Date: Fri, 11 Dec 2026 02:31:39 +0800
Message-ID: <20261210183141.1333124-1-jonathan.cavitt@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, drm_gpusvm_pages and drm_gpusvm_range store their flags as
structs, using unions to store specific flag identifiers in the
same place as the raw flag values.  This allows users to type pun
specific flag properties to or from the raw flag value using struct
variables in the union.

Unfortunately, this can cause confusion with some static analyzers that
aren't configured to recognize type punning, and doesn't offer any
additional beneficial features that couldn't be accomplished using a
BITMASK.  We also probably shouldn't be using a union for this task
anyways as it's inconsistent with the way we manage flags in almost
every other case.

Just use a u16 and some defined BIT masks to represent and read the
flags for drm_gpusvm_pages and drm_gpusvm_range.

v2:
- Fix checkpatch issues
- Update amdxdna_gem functions (Sashiko)
- Update drm_gpusvm_pages kernel docs correctly (Sashiko)
- Update drm_gpusvm docs for __driver_garbage_collector() example
  (Sashiko)

Jonathan Cavitt (2):
  drm/drm_gpusvm: Convert drm_gpusvm_pages flags to u16
  drm/drm_gpusvm: Convert drm_gpusvm_range flags to u16

 drivers/accel/amdxdna/amdxdna_gem.c | 13 +++--
 drivers/gpu/drm/drm_gpusvm.c        | 62 +++++++++-----------
 drivers/gpu/drm/xe/xe_svm.c         | 33 ++++-------
 drivers/gpu/drm/xe/xe_svm.h         |  2 +-
 include/drm/drm_gpusvm.h            | 89 +++++++++++------------------
 5 files changed, 80 insertions(+), 119 deletions(-)

-- 
2.43.0

