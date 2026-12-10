Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65E0606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=daXJRHNW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21CCB112AF4;
	Thu, 10 Dec 2026 13:51:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A5BD10EC4C;
 Thu, 10 Dec 2026 13:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796910667; x=1828446667;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=G0ekFmv8FQo0Vn6hLhe76sxXTY9IiqHRqKLd1JsDU34=;
 b=daXJRHNWo+wy0mHdAD0Ct5lZrxm1K2eoElEzW/xXZ3OMeVAHtjLu00SQ
 WePpBkox18iqbZMPigHPGRHvXP7m3aOkv6phWGN+dEp39dj23srKLM7P0
 H0nIFhF2fJhtZc737dvBbjy1PsB1blTzn/vbh/RGxpTsmPvvZUHx5dyNU
 B8pRK328QBwGnOFhL65gcjac+aAsIkI2duZc1gAYJ5CPbBwiPynDutnKE
 m9KT0SlSspLiICL2I19QnIs0pwUH8VvM++e6Ku98lTBhQQ5TtMwKXrmN6
 IYE6v4PDwx/zALMLRXPmHgQRQMqa+CI8rmlslV92XuxPaW5IeuVFRdEc+ g==;
X-CSE-ConnectionGUID: a8UOWp1yRE+xoWblih6pJQ==
X-CSE-MsgGUID: C6+YSpJuRX2Jwgk3e1/6sQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5781309"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5781309"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:51:07 -0800
X-CSE-ConnectionGUID: Ps38Lr+JTbyxm6uDsLRRBQ==
X-CSE-MsgGUID: TpUEZZw5TdOyOIJFndoPYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16115062"
Received: from black.igk.intel.com ([10.91.253.5])
 by orviesa009.jf.intel.com with ESMTP; 10 Dec 2026 05:51:05 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>, Ramesh Babu B <ramesh.babu.b@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 anshuman.gupta@intel.com, badal.nilawar@intel.com, stable@vger.kernel.org
Subject: [PATCH v1 2/2] drm/xe/i2c: Fix teardown race condition in
 xe_i2c_remove
Date: Thu, 10 Dec 2026 14:50:58 +0100
Message-ID: <20261210135058.977642-3-heikki.krogerus@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
References: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When tearing down the I2C module, it is possible for a
late-firing hardware interrupt to trigger and run a handler
concurrently with the exit sequence in xe_amc_exit(). This
results in a use-after-free condition on AMC structures.

Fix this race condition by performing the teardown in a
strict, safe order:
1. Turn off I2C interrupts at the hardware level with
   xe_i2c_irq_reset().
2. Wait for any in-flight interrupt handlers to complete
   execution using xe_irq_synchronize_irq().
3. Safely tear down and free the AMC structures via
   xe_amc_exit().

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-e2bb2e7e-d158-4981-a226-338921893668
Fixes: f43fa4b8522b ("drm/xe/i2c: Fix the interrupt handling")
Cc: stable@vger.kernel.org
Signed-off-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_i2c.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_i2c.c b/drivers/gpu/drm/xe/xe_i2c.c
index 27784636b7b78..ad84497fb6c29 100644
--- a/drivers/gpu/drm/xe/xe_i2c.c
+++ b/drivers/gpu/drm/xe/xe_i2c.c
@@ -31,6 +31,7 @@
 #include "xe_amc.h"
 #include "xe_device.h"
 #include "xe_i2c.h"
+#include "xe_irq.h"
 #include "xe_mmio.h"
 #include "xe_sriov.h"
 #include "xe_survivability_mode.h"
@@ -322,6 +323,7 @@ static void xe_i2c_remove(void *data)
 	unsigned int i;
 
 	xe_i2c_irq_reset(xe);
+	xe_irq_synchronize_irq(xe);
 	xe_amc_exit(i2c);
 
 	/* Stop the notifier from arming the client work before teardown. */
-- 
2.50.1

