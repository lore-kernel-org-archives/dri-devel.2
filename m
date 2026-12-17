Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E94E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mJAKgw6M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B057112FC0;
	Thu, 17 Dec 2026 12:29:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA35F112FC2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797510537; x=1829046537;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=JK5DPIikTaV9yK9XmNnVtiM5oSs/Roy7trM7QOl54Bg=;
 b=mJAKgw6M/H9yhBCWVl77eQINLd9ENg30uSAen0FOCDF0rwbuqiv4syfz
 jDs+jpFE+lZzSCcpgXnbPjDWfOEBhDgvn+RNuFc5INAsvMu+mbgPQZ+Y2
 G8SPm/9UPDB74ZGEiL5qx53wrBaxsQhfjVZDgA6QP1/vjWVQHmusQvll2
 QpeQsEMLYLgF9wSrC6A5uVe0s8kB5esM5HdaMkuo46qk1hXU1EOmRORL5
 aDp8Wa/1cKeJsFValDICokxM6gSnZNRzUkv4IaQnMBPMYkbtmbaC6fTZy
 tZyElJYaOH9NZAcrNuUHukEn/7Tp80SnmHh1lowHptFUIZ5yu4NwA8wmp Q==;
X-CSE-ConnectionGUID: RxoKFqsCTVGiv+3jmGe/qA==
X-CSE-MsgGUID: UJxd6dFyR/O4x82EdXkv4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6535647"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6535647"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:28:57 -0800
X-CSE-ConnectionGUID: n7buveY/SPuZAEVVkvHB8A==
X-CSE-MsgGUID: AQ0072fdQqqKlq6Yofkjcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19318858"
Received: from try2-8594.igk.intel.com ([10.91.220.58])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:28:56 -0800
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com, dawid.osuchowski@linux.intel.com
Subject: [PATCH 2/4] accel/ivpu: Remove redundant priority param in
 ivpu_hws_cmdq_init()
Date: Thu, 17 Dec 2026 13:22:02 +0100
Message-ID: <20261217122204.3062905-3-dawid.osuchowski@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217122204.3062905-1-dawid.osuchowski@linux.intel.com>
References: <20261217122204.3062905-1-dawid.osuchowski@linux.intel.com>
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cmdq structure already stores the priority value, and that structure
is currently passed as an argument of ivpu_hws_cmdq_init(). There is
only one caller of ivpu_hws_cmdq_init() making this cleanup a small
change.

Signed-off-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
---
 drivers/accel/ivpu/ivpu_job.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index 4624d7c754fc..6942f17022bf 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -194,8 +194,8 @@ static struct ivpu_cmdq *ivpu_cmdq_create(struct ivpu_file_priv *file_priv, u8 p
 	return NULL;
 }
 
-static int ivpu_hws_cmdq_init(struct ivpu_file_priv *file_priv, struct ivpu_cmdq *cmdq, u16 engine,
-			      u8 priority)
+static int
+ivpu_hws_cmdq_init(struct ivpu_file_priv *file_priv, struct ivpu_cmdq *cmdq, u16 engine)
 {
 	struct ivpu_device *vdev = file_priv->vdev;
 	int ret;
@@ -207,7 +207,7 @@ static int ivpu_hws_cmdq_init(struct ivpu_file_priv *file_priv, struct ivpu_cmdq
 		return ret;
 
 	ret = ivpu_jsm_hws_set_context_sched_properties(vdev, file_priv->ctx.id, cmdq->id,
-							priority);
+							cmdq->priority);
 	if (ret)
 		ivpu_jsm_hws_destroy_cmdq(vdev, file_priv->ctx.id, cmdq->id);
 
@@ -276,7 +276,7 @@ static int ivpu_cmdq_register(struct ivpu_file_priv *file_priv, struct ivpu_cmdq
 	ivpu_cmdq_jobq_reset(vdev, cmdq->jobq);
 
 	if (vdev->fw->sched_mode == VPU_SCHEDULING_MODE_HW) {
-		ret = ivpu_hws_cmdq_init(file_priv, cmdq, VPU_ENGINE_COMPUTE, cmdq->priority);
+		ret = ivpu_hws_cmdq_init(file_priv, cmdq, VPU_ENGINE_COMPUTE);
 		if (ret)
 			return ret;
 	}
-- 
2.43.0

