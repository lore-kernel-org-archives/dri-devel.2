Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B090606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U3HaHuJt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B13E7112CAF;
	Thu, 10 Dec 2026 17:24:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2777D10E1E1;
 Thu, 10 Dec 2026 17:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796923466; x=1828459466;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=WoVVsr9p/8NC537iWWKtRBvAAEQyoCnJqv6MicBr0E4=;
 b=U3HaHuJtq4dZKRpYjRiOTkI9ASwyJ/RGgGXRBTb74liuWjXvs0GTynaz
 WnNT0VF9Swr4NLLLIi0ZF9pVpOXD8HPB8qrwnJ1qe8Vjgr8JfXMoz9k8r
 gavqKqVEnZX7jr5JXqyvqTGZCJ3OcH1vxMOUu1tZCcl9DpxhavQdSTCVd
 S7/rhUxbr/uLyBZ5uiriBSy/94HgKTN+fdwvdhCaId0OxjbeteMztfome
 SCzSfXhuV866aD/dop26/hYrQpIakJ+vV3O3vZEOEp5Cdx7YCxJG4eiOG
 Mzp4UzvpqwxitMCrDQVq6H+zu10oJzqyW0Nu49uaXaeOjlNvThdLPQ20L A==;
X-CSE-ConnectionGUID: GaW0Tx1tQ86PbK0I7qx9Hg==
X-CSE-MsgGUID: zc46bdI8QMWVVHLW6shtTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5935766"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5935766"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 09:24:25 -0800
X-CSE-ConnectionGUID: j45fbomsSIaGVWejfdMlLw==
X-CSE-MsgGUID: ESjQb+BRR+i+crvQg7H6Pg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16182148"
Received: from rabbit.fm.intel.com ([10.36.54.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 09:24:24 -0800
From: Jonathan Cavitt <jonathan.cavitt@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: alex.zuo@intel.com, jonathan.cavitt@intel.com,
 intel-xe@lists.freedesktop.org
Subject: [PATCH 0/2] drm/drm_gpusvm: Convert drm_gpusvm struct flags to u16
Date: Fri, 11 Dec 2026 01:24:22 +0800
Message-ID: <20261210172424.1280627-1-jonathan.cavitt@intel.com>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Jonathan Cavitt (2):
  drm/drm_gpusvm: Convert drm_gpusvm_pages flags to u16
  drm/drm_gpusvm: Convert drm_gpusvm_range flags to u16

 drivers/gpu/drm/drm_gpusvm.c | 60 +++++++++++---------------
 drivers/gpu/drm/xe/xe_svm.c  | 33 ++++++---------
 drivers/gpu/drm/xe/xe_svm.h  |  2 +-
 include/drm/drm_gpusvm.h     | 82 +++++++++++++-----------------------
 4 files changed, 67 insertions(+), 110 deletions(-)

-- 
2.43.0

