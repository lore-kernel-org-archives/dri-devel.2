Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2613606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ffKBWU/p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B9E5112F99;
	Thu, 17 Dec 2026 12:28:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEE4E112FC0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797510515; x=1829046515;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ArOtBITqiq42SOIr40loQBFd8gg7Z/ak/mI4KD7VKus=;
 b=ffKBWU/pQ1b2u2ypf9IlyaMhF1/SgUjEy89co6pfRIDNcL76nFEOp3dj
 vWtwsOXPevJYZQDEIW1+j5Q03VfVIY1cLWXjavhYkw4K7Uetgn1m2viZg
 qmTnxTloyjeeTHWQtBaC7RpJtRQvjUuwJ8E2pTIX942SYxdTBZ4gKKw3I
 x11fJOByruO3t4zqg0GkWPdTPAaZWaii4IuDLquHJphLl3VCQw4TjMCIT
 chkWJUhlQegS0k79+kzdvzx9Ny34GhnPjjN0D/BDaa9M4zWrSb5j1MI5o
 Z/CQqqfjaqnn6cS4nxsc9Kx8vS9ZfIDi4uNXXuvprzwzDkA6PHq4M/7gx w==;
X-CSE-ConnectionGUID: W8xXfhhiT02unX5G84fYtA==
X-CSE-MsgGUID: THUikFyCQs2BvUTzRjm0vQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6535628"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6535628"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:28:35 -0800
X-CSE-ConnectionGUID: 0aaMR7CcTOKSkhn7RAEsWw==
X-CSE-MsgGUID: Fmk9TENoTTiwQjEoKcC3Vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19318795"
Received: from try2-8594.igk.intel.com ([10.91.220.58])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:28:34 -0800
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com, dawid.osuchowski@linux.intel.com
Subject: [PATCH 0/4] accel/ivpu: JSM API bumps,
 Quality of Service (QoS) support and renaming of the JSM
 CONTEXT_SCHED_PROPERTIES message types
Date: Thu, 17 Dec 2026 13:22:00 +0100
Message-ID: <20261217122204.3062905-1-dawid.osuchowski@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-31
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The series contains loosely coupled patches related to the JSM API and
the implementation of the Quality of Service (QoS) feature.

The first patch from Andrzej is bumping the JSM API version and
implements the required corresponding changes.

Second patch is removing a redundant priority param from
ivpu_hws_cmdq_init() in order to prepare for the newly introduced
Quality of Service (QoS) support implemented in the third patch. It is
worth noting that QoS is a complimentary feature with regards to the
priority setting and does not replace it.

The fourth patch is a rename of the
VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES and its response message
types based on the changes introduced in version 3.43 of the JSM API.

Andrzej Kacprowski (1):
  accel/ivpu: Update JSM API from version 3.34 to 3.41

Dawid Osuchowski (3):
  accel/ivpu: Remove redundant priority param in ivpu_hws_cmdq_init()
  accel/ivpu: Add Quality of Service (QoS) support
  accel/ivpu: Rename VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES[_RSP]
    message type

 drivers/accel/ivpu/ivpu_drv.c     |   8 ++
 drivers/accel/ivpu/ivpu_job.c     | 151 ++++++++++++++++++++++++++++--
 drivers/accel/ivpu/ivpu_job.h     |   5 +
 drivers/accel/ivpu/ivpu_jsm_msg.c |  35 +++----
 drivers/accel/ivpu/ivpu_jsm_msg.h |   4 +-
 drivers/accel/ivpu/vpu_jsm_api.h  | 108 ++++++++++++++-------
 include/uapi/drm/ivpu_accel.h     |  38 ++++++++
 7 files changed, 288 insertions(+), 61 deletions(-)

-- 
2.43.0

