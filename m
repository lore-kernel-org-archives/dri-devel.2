Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F14606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV20nUQ0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BAA11138CE;
	Fri, 18 Dec 2026 16:48:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48FB31138C8;
 Fri, 18 Dec 2026 16:47:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C0C0960E81;
 Fri, 18 Dec 2026 16:47:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8758E1F000DB;
 Fri, 18 Dec 2026 16:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612473;
 bh=fMR3e2x9Y70XW4JWIPYBF/QMdmBEgK+8qTqCGTsDyno=;
 h=From:To:Cc:Subject:Date;
 b=XV20nUQ0XeGPt4nhvz1FcRUvki9DCoCFnQ8+uO4iHPzhhkbpfn8IAzU21tiKx8CpD
 CSOlujnW/Qa5p+khobHwX+6TeZfgZ2M2Gvgly8G3mvynWwSDtjaAbDolavJ2mQRi83
 VvMNvl7yitu9rWrtbBcXF2cdZ8AIJff6svfRBC9vWcCe19Jl2mfSmehJbRUTLSYm85
 23GiFCw4egNYJPphW07cTcy+zSDJAEWG76m0B9xvM/lL2WxniAl/egz2uc3TsqU0Ad
 /u2A/B8Hf/ByKnvBM12SORD+UHSkyRXyOPKY/jDk7hiw3FYofUgdYUbIfFWA2jB51F
 QlVpwI/TNtPHg==
From: Sasha Levin <sashal@kernel.org>
To: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Michal Wajdeczko <michal.wajdeczko@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/xe/pf: Don't take the master lock in the adverse event
 handler
Date: Fri, 18 Dec 2026 11:47:51 -0500
Message-ID: <20261218164751.3544106-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pf_handle_vf_threshold_event() runs under ct->lock and calls
xe_gt_sriov_pf_config_get_threshold() for a debug message, which takes
the SR-IOV master mutex even when debug output is off. PF provisioning
holds the master mutex while it takes ct->lock to send to the GuC, so
it can deadlock with the G2H worker, or with itself when it dequeues
G2H messages to free credits.

Drop the threshold value from the message so the handler no longer
takes the master mutex.

Found with slockdep.

Fixes: 335d62ade5fe ("drm/xe/pf: Track adverse events notifications from GuC")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c
index a85ba44353789..dfa7975610c6e 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c
@@ -6,7 +6,6 @@
 #include "abi/guc_actions_sriov_abi.h"
 #include "abi/guc_messages_abi.h"
 
-#include "xe_gt_sriov_pf_config.h"
 #include "xe_gt_sriov_pf_helpers.h"
 #include "xe_gt_sriov_pf_monitor.h"
 #include "xe_gt_sriov_printk.h"
@@ -56,9 +55,8 @@ static int pf_handle_vf_threshold_event(struct xe_gt *gt, u32 vfid, u32 threshol
 		return -ENOTCONN;
 	}
 
-	xe_gt_sriov_dbg(gt, "%s exceeded threshold %u %s\n",
-			origin, xe_gt_sriov_pf_config_get_threshold(gt, vfid, e),
-			xe_guc_klv_key_to_string(threshold));
+	xe_gt_sriov_dbg(gt, "%s exceeded threshold %s\n",
+			origin, xe_guc_klv_key_to_string(threshold));
 
 	pf_update_event_counter(gt, vfid, e);
 
-- 
2.53.0

