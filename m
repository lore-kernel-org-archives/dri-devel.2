Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759C1606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lb+3NEea
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6E3C10F90B;
	Mon, 14 Dec 2026 17:54:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BB4310EC2E;
 Mon, 14 Dec 2026 17:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797270856; x=1828806856;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=AJUn1UhOUsmN03dgfSSIQGUcoKuzxNEEjsiaPV0KYQA=;
 b=Lb+3NEeaeEHuLdWXacGXIYMoUdAIKJMFvLsWqBXSkBC59l6BcbzxXMdl
 vAXpd5EIhzidpKb5mH7sFfmiVSJQZdk3qSK3SFUXQQMYVoEKEwDc1D2Em
 xF+Bq5N/haslnJEhSj1rr09iLWrtSUIifMDpM4bTr6OY67jHZejwW7yE+
 p89TijfO+vmenbsu+TKwtKX1arg4AK3uqF3cHRDuQ0HA0hasqwDaoNy/c
 IqRJAD0mG0QdLMagrV7hT+dUa7FboObX3DKagiRRNifeIkDMptJb2Ivp/
 COQ0erWeHPH/yzLjN2sovMGoY4hymVEIn0TtHnoRwZiskN47KgqTcBLq8 w==;
X-CSE-ConnectionGUID: yhJA6y5XQmiBmSI1uNd0OA==
X-CSE-MsgGUID: bE4wi2+ISvSxXsKZUTG4uQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6291293"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6291293"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:54:15 -0800
X-CSE-ConnectionGUID: 5fK5IZ2aSR6D8cw0NQOlMQ==
X-CSE-MsgGUID: 2DhBR5n3Ta22jU5BocFmnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16521362"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 09:54:11 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: intel-gfx@lists.freedesktop.org,
	jani.nikula@intel.com
Subject: [PATCH v3 0/6] drm/displayid: cleanups and refactors
Date: Mon, 14 Dec 2026 19:53:56 +0200
Message-ID: <cover.1797270804.git.jani.nikula@intel.com>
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

Add helpers for checking data block ids, and more.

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
 drivers/gpu/drm/drm_edid.c               | 81 +++++++--------------
 3 files changed, 130 insertions(+), 92 deletions(-)


base-commit: eefbc0befadd75da090b0768b3ae8c2c9f08fc33
-- 
2.47.3

