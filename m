Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54253606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UoYL/q0E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95C36113112;
	Thu, 17 Dec 2026 14:42:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADB1F10EA3F;
 Thu, 17 Dec 2026 14:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797518544; x=1829054544;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=hvdRVAswcKXfPzIA21Hs00mijQHlSC2/P5c94Hd7AGA=;
 b=UoYL/q0EuPiQm7R/K9XbhNvc7yPQKVDr1g7Gqc5JgbjIsFNnTuRegFQW
 wsHI/sR50eJO1wXif8CPJ73sDKFTpHFe7c8vmWDoguFHTe6tJhyUNQTkG
 dSdIRXfHXqnO/cLUI38eZGJbkSXDthxBED19Bo7mvGkOpmUWGoQrVI/Ge
 QWtSnlhKt2ehpJUqp9BVhoDIajx0RJgNkU3VyFwiat7aD/P9RJmCF9sRp
 +IdwlPI9gzVaG6bUJM7RbBzBxJ3twJ7U/L1Ypcm9ClR8qi7uVYS/fsb8S
 mv1Sp6eG6DClZ9/8oPriY93hy8dxJXNMdA6kjjVl5axrNg/VFskB1CxMW A==;
X-CSE-ConnectionGUID: PkDB2pGwQf2XQKsdjK42oQ==
X-CSE-MsgGUID: wRpuu/RSQdm1I7gTWnqmFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6639761"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6639761"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 06:42:24 -0800
X-CSE-ConnectionGUID: VPlvjeoRR7CSqFhBTPaCyg==
X-CSE-MsgGUID: 88sxeFMCS0mD+M/5lUO9yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17795221"
Received: from black.igk.intel.com ([10.91.253.5])
 by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 06:42:21 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>, Ramesh Babu B <ramesh.babu.b@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 anshuman.gupta@intel.com, badal.nilawar@intel.com, stable@vger.kernel.org
Subject: [PATCH v2 1/2] drm/xe: Add xe_irq_synchronize_irq() helper
Date: Thu, 17 Dec 2026 15:42:17 +0100
Message-ID: <20261217144218.428160-2-heikki.krogerus@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217144218.428160-1-heikki.krogerus@linux.intel.com>
References: <20261217144218.428160-1-heikki.krogerus@linux.intel.com>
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the MSI/MSI-X interrupt synchronization out of xe_irq_suspend()
into a new exported helper, xe_irq_synchronize_irq().

The I2C code needs it to wait for running interrupt handlers when it
is removed, without suspending the device's interrupts. This patch
does not change how xe_irq_suspend() behaves.

Signed-off-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_irq.c | 20 ++++++++++++++++----
 drivers/gpu/drm/xe/xe_irq.h |  1 +
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
index 187140965e93f..9ad93d4b53a4d 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -848,15 +848,27 @@ static void xe_irq_msi_synchronize_irq(struct xe_device *xe)
 	synchronize_irq(to_pci_dev(xe->drm.dev)->irq);
 }
 
-void xe_irq_suspend(struct xe_device *xe)
+/**
+ * xe_irq_synchronize_irq - Wait for in-flight interrupt handlers
+ * @xe: xe device instance
+ *
+ * Wait for any interrupt handler of @xe that is currently running to finish.
+ * This does not prevent new interrupts from being delivered. Must only be
+ * called after xe_irq_install() has succeeded.
+ */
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

