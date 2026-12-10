Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DB0606A329
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dojXgChp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1040010EC4C;
	Thu, 10 Dec 2026 13:51:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC32B10EBAA;
 Thu, 10 Dec 2026 13:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796910665; x=1828446665;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8dGEkl206ttl/PRcha6aPiTgomQvY9S9de75MYdmseI=;
 b=dojXgChp/y7RbRL7DaNg0zRmt1MeJyjDDDPNawyMxcUOeKR7BnEyb2y6
 K+FElglAzq9D5qhHrqQicRja4LAuZ8Dg0GK+fxW2M3g//ffkj4EvWaDlC
 VWc0UBRn4on3/FJVzCfrmYYu+Po3F9VJQc/2f+2/8zYin0lpMJ3iNwcFl
 fY/EIkujMaU7fUEj90H8h7E5yFjKCWEVA4fUsIKQLRc8ENv1M5rhoTOYk
 lw+eGG588GBhB1VcN+EYio58B21LZbRAU55zEbIM+ipBuIMKM2Rdm/++S
 JVmwALIndTLUtAXeRzT0udVfY6JwTIVTwLSme9NSI6FEGRxNy/YGR7DXv A==;
X-CSE-ConnectionGUID: ligsjt6JQEuKungafy86pg==
X-CSE-MsgGUID: cu53DysZSY2H6B5sOgMwhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5781301"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5781301"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:51:04 -0800
X-CSE-ConnectionGUID: QiGwZa6uSl+QJdTUQV0fhg==
X-CSE-MsgGUID: KsAmE3xyQHOY82FzAfrWpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16115052"
Received: from black.igk.intel.com ([10.91.253.5])
 by orviesa009.jf.intel.com with ESMTP; 10 Dec 2026 05:51:02 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>, Ramesh Babu B <ramesh.babu.b@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 anshuman.gupta@intel.com, badal.nilawar@intel.com, stable@vger.kernel.org
Subject: [PATCH v1 1/2] drm/xe: Add xe_irq_synchronize_irq() helper
Date: Thu, 10 Dec 2026 14:50:57 +0100
Message-ID: <20261210135058.977642-2-heikki.krogerus@linux.intel.com>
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

Extract the MSI/MSI-X interrupt synchronization logic from
xe_irq_suspend() into a dedicated public helper function.

This allows other driver components to cleanly flush outstanding
interrupts (for example, during GPU resets or runtime PM transitions)
without forcing a full IRQ subsystem suspension.

Signed-off-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_irq.c | 12 ++++++++----
 drivers/gpu/drm/xe/xe_irq.h |  1 +
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
index 187140965e93f..a6ff7defbe13c 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -848,15 +848,19 @@ static void xe_irq_msi_synchronize_irq(struct xe_device *xe)
 	synchronize_irq(to_pci_dev(xe->drm.dev)->irq);
 }
 
-void xe_irq_suspend(struct xe_device *xe)
+void xe_irq_synchronize_irq(struct xe_device *xe)
 {
-	atomic_set(&xe->irq.enabled, 0); /* no new irqs */
-
-	/* flush irqs */
 	if (xe_device_has_msix(xe))
 		xe_irq_msix_synchronize_irq(xe);
 	else
 		xe_irq_msi_synchronize_irq(xe);
+}
+
+void xe_irq_suspend(struct xe_device *xe)
+{
+	atomic_set(&xe->irq.enabled, 0); /* no new irqs */
+
+	xe_irq_synchronize_irq(xe); /* flush irqs */
 	xe_irq_reset(xe); /* turn irqs off */
 }
 
diff --git a/drivers/gpu/drm/xe/xe_irq.h b/drivers/gpu/drm/xe/xe_irq.h
index a28bd577ba52a..367bd07cd8b2e 100644
--- a/drivers/gpu/drm/xe/xe_irq.h
+++ b/drivers/gpu/drm/xe/xe_irq.h
@@ -22,5 +22,6 @@ void xe_irq_enable_hwe(struct xe_gt *gt);
 int xe_irq_msix_request_irq(struct xe_device *xe, irq_handler_t handler, void *irq_buf,
 			    const char *name, bool dynamic_msix, u16 *msix);
 void xe_irq_msix_free_irq(struct xe_device *xe, u16 msix);
+void xe_irq_synchronize_irq(struct xe_device *xe);
 
 #endif
-- 
2.50.1

