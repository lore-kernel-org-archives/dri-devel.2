Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EA6606A32C
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fqFSNuN4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6381E10EC42;
	Mon, 14 Dec 2026 19:22:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79D9910E228;
 Mon, 14 Dec 2026 19:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276156; x=1828812156;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=6rhN30HDA6HdkrDixFke6mnkoYhJzRIgzVcUJGC4PzM=;
 b=fqFSNuN4+4ENrG2MV+1esxkA/8vRlyVQlI5mcj8Ba+P1YkNLT+JMM7kH
 uxLduQ7ymYvXfNgUIGbKJHt7rHm7Hfe4cHtVq1J2BMHCTmm0Ly4g+3Nha
 oHYJZEilr0RkKuZsQ3+CEqxJFepPFIvdvwmoRvrDBnT+BOmAKnTTnrk7D
 Nnw67JERMo/v34MGDROrb6bnkYo7y5v2F64KRBuSlnKpAOmNha6N/T9Uh
 xP+37S+k1wLY6bwXtma9RlflwaX1n1ePq/fKKaLmnL/IGukkntQM9HnSx
 IRhOiHX08ccGxjQIBOGnoPEDyHfGF2ctTjSM3lol8OeqUppnO2ge6gAA2 Q==;
X-CSE-ConnectionGUID: IkCA1tU1TpGYQnZ/jFUqhg==
X-CSE-MsgGUID: y/WSGmkZQcSh5nAHGjPmLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6388678"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6388678"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:22:35 -0800
X-CSE-ConnectionGUID: AL8S92MvTaO8UEsse0vp9w==
X-CSE-MsgGUID: dWeEfq4/SS6vHHMm9qL19g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="17189630"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:22:32 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: jani.nikula@intel.com, ryszard.knop@intel.com,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 linux-kbuild@vger.kernel.org
Subject: [PATCH 0/3] drm, i915 & xe: remove local Makefile header tests
Date: Mon, 14 Dec 2026 21:22:22 +0200
Message-ID: <cover.1797275828.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With commit 26d665bef44f ("kbuild: add header check facility as a
manually run static analyzer"), there's no need to carry local Makefile
hacks to run header checks. Remove them. Details in the commit messages.

There are no functional dependencies in the patches; each should be
merged via its own tree.

For patches 1 and 2, we'd probably want to have a CI action in place to
run the equivalent headercheck target before merging this. Cc: Ryszard.

For patch 3, I guess it could be merged immediately since the facility
depends on BROKEN anyway.


BR,
Jani.


Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org

Jani Nikula (3):
  drm/i915: remove local Makefile header test
  drm/xe: remove local Makefile header test
  drm: remove local Makefile header test and Kconfig

 Kbuild                          |  1 -
 drivers/gpu/drm/Kconfig.debug   | 11 -----------
 drivers/gpu/drm/Makefile        | 18 ------------------
 drivers/gpu/drm/i915/.gitignore |  2 --
 drivers/gpu/drm/i915/Makefile   | 17 -----------------
 drivers/gpu/drm/xe/.gitignore   |  1 -
 drivers/gpu/drm/xe/Makefile     | 19 -------------------
 include/Kbuild                  |  1 -
 include/drm/Makefile            | 18 ------------------
 9 files changed, 88 deletions(-)
 delete mode 100644 drivers/gpu/drm/i915/.gitignore
 delete mode 100644 include/Kbuild
 delete mode 100644 include/drm/Makefile


base-commit: eefbc0befadd75da090b0768b3ae8c2c9f08fc33
-- 
2.47.3

