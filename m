Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6816606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FiPaeG3d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 941D01130FD;
	Thu, 17 Dec 2026 14:42:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 613211130FD;
 Thu, 17 Dec 2026 14:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797518547; x=1829054547;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=2eUboNleCtyVT0HiFBu5V9TKBpf0qBGwGQMr0lQ6AwE=;
 b=FiPaeG3d4k2EupFCNozk82VvmKv1s00/hO20dVEMuqpTts4qUe2vt4Eg
 T7I4TnZ3WcDwn+oR1Ni5ZyGaJM+WCw+4lxt3anoH2vvAfWxo3Bpd7BzYB
 vpw/IvP8z2LtjtY7wto7Lo77bUJT/UTKwJDwr8f1FN0cnK8fM7KsWRhWe
 nyAWzyC9KOjPRcvp30Tc3j+Es56uZHC0gNNhjYTlDUTXOcHKnJUoqHrcD
 eGruiizme9FtIiQNAI6Eytq0Fy9+9htpvOnhc1EaPogMnyRB86x3i5mHd
 45JJBRGALrAx//J6pj7pLahPZctwqiYbGYX9iJgbktwu1KzodRLvYCKfb w==;
X-CSE-ConnectionGUID: kGrGs89bRwi884TY3dq6Sw==
X-CSE-MsgGUID: swA4AcRTSsWmeI7nCatdUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6639776"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6639776"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 06:42:26 -0800
X-CSE-ConnectionGUID: LxSYMYiiSti1Idd8wh5UwA==
X-CSE-MsgGUID: KdIMu4wWQna11lHjT9GTHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17795224"
Received: from black.igk.intel.com ([10.91.253.5])
 by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 06:42:24 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>, Ramesh Babu B <ramesh.babu.b@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 anshuman.gupta@intel.com, badal.nilawar@intel.com, stable@vger.kernel.org
Subject: [PATCH v2 2/2] drm/xe/i2c: Prevent IRQ race and UAF during
 xe_i2c_remove()
Date: Thu, 17 Dec 2026 15:42:18 +0100
Message-ID: <20261217144218.428160-3-heikki.krogerus@linux.intel.com>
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

xe_i2c_remove() runs from devres while the xe interrupt handler is
still installed, but nothing waits for a handler that is already
running:

- xe_i2c_irq_handler() reads xe->i2c twice, once in
  xe_i2c_irq_present() and once for xe_i2c_handle_smbus_alert(). If
  xe_i2c_remove() clears xe->i2c in between, the handler dereferences
  NULL.
- A handler that is still running can queue i2c->amc->work after
  xe_amc_exit() has freed i2c->amc, or touch struct xe_i2c after
  devres has freed it.

Fix this by having the handler read xe->i2c only once, and by having
xe_i2c_remove() first disable the I2C interrupt (with a posting read),
then clear xe->i2c, and then wait for running handlers with
xe_irq_synchronize_irq() before tearing down the AMC. The wait is
skipped when the I2C interrupt was never enabled, for example in boot
survivability mode, where xe_irq_install() is never called.

Because xe->i2c is now cleared before xe_amc_exit() removes the AMC
alert sysfs file, make amc_alert_reason_show() handle a NULL xe->i2c.
device_remove_file() waits for running readers, so struct xe_i2c and
i2c->amc stay valid for a reader that saw a non-NULL xe->i2c.

Fixes: f43fa4b8522b ("drm/xe/i2c: Fix the interrupt handling")
Fixes: f0e9f963a3d2 ("drm/xe/i2c: Disable IRQ on unbind")
Cc: stable@vger.kernel.org
Signed-off-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_amc.c | 23 ++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_i2c.c | 25 ++++++++++++++++++++-----
 2 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
index 570c0fa1fe4c4..32df2dd3bb424 100644
--- a/drivers/gpu/drm/xe/xe_amc.c
+++ b/drivers/gpu/drm/xe/xe_amc.c
@@ -129,8 +129,19 @@ static ssize_t amc_alert_reason_show(struct device *dev,
 				     struct device_attribute *attr, char *buf)
 {
 	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
-	struct xe_amc *amc = xe->i2c->amc;
+	struct xe_i2c *i2c = READ_ONCE(xe->i2c);
 	enum xe_amc_alert alert_reason;
+	struct xe_amc *amc;
+
+	/*
+	 * xe_i2c_remove() clears xe->i2c before xe_amc_exit() removes this
+	 * file. The removal waits for running readers, so i2c and i2c->amc
+	 * stay valid once xe->i2c has been seen non-NULL.
+	 */
+	if (!i2c)
+		return -ENODEV;
+
+	amc = i2c->amc;
 
 	/* Pairs with smp_store_release() to make alert_reason visible. */
 	if (!smp_load_acquire(&amc->alert_seen))
@@ -272,10 +283,12 @@ int xe_amc_init(struct xe_i2c *i2c)
 
 void xe_amc_exit(struct xe_i2c *i2c)
 {
-	if (i2c->amc) {
+	struct xe_amc *amc = i2c->amc;
+
+	if (amc) {
 		amc_remove_alert_sysfs(i2c);
-		cancel_work_sync(&i2c->amc->work);
-		kfree(i2c->amc);
-		i2c->amc = NULL;
+		WRITE_ONCE(i2c->amc, NULL);
+		cancel_work_sync(&amc->work);
+		kfree(amc);
 	}
 }
diff --git a/drivers/gpu/drm/xe/xe_i2c.c b/drivers/gpu/drm/xe/xe_i2c.c
index 27784636b7b78..ceaa69b22074a 100644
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
@@ -166,12 +167,17 @@ bool xe_i2c_present(struct xe_device *xe)
 	return xe->i2c && xe->i2c->ep.cookie == XE_I2C_EP_COOKIE_DEVICE;
 }
 
-static bool xe_i2c_irq_present(struct xe_device *xe)
+static bool xe_i2c_irq_active(struct xe_device *xe, struct xe_i2c *i2c)
 {
-	return xe->i2c && xe->i2c->ep.capabilities & XE_I2C_EP_CAP_IRQ &&
+	return i2c && i2c->ep.capabilities & XE_I2C_EP_CAP_IRQ &&
 		!xe_survivability_mode_is_boot_enabled(xe);
 }
 
+static bool xe_i2c_irq_present(struct xe_device *xe)
+{
+	return xe_i2c_irq_active(xe, READ_ONCE(xe->i2c));
+}
+
 /**
  * xe_i2c_irq_handler: Handler for I2C interrupts
  * @xe: xe device instance
@@ -182,10 +188,12 @@ static bool xe_i2c_irq_present(struct xe_device *xe)
  */
 void xe_i2c_irq_handler(struct xe_device *xe, u32 master_ctl)
 {
-	if (!(master_ctl & I2C_IRQ) || !xe_i2c_irq_present(xe))
+	struct xe_i2c *i2c = READ_ONCE(xe->i2c);
+
+	if (!(master_ctl & I2C_IRQ) || !xe_i2c_irq_active(xe, i2c))
 		return;
 
-	xe_i2c_handle_smbus_alert(xe->i2c);
+	xe_i2c_handle_smbus_alert(i2c);
 }
 
 void xe_i2c_irq_reset(struct xe_device *xe)
@@ -197,6 +205,7 @@ void xe_i2c_irq_reset(struct xe_device *xe)
 
 	xe_mmio_rmw32(mmio, I2C_CONFIG_CMD, 0, PCI_COMMAND_INTX_DISABLE);
 	xe_mmio_rmw32(mmio, I2C_BRIDGE_PCICFGCTL, ACPI_INTR_EN, 0);
+	xe_mmio_read32(mmio, I2C_BRIDGE_PCICFGCTL);
 }
 
 void xe_i2c_irq_postinstall(struct xe_device *xe)
@@ -319,9 +328,16 @@ static void xe_i2c_remove(void *data)
 {
 	struct xe_i2c *i2c = data;
 	struct xe_device *xe = tile_to_xe(i2c->mmio->tile);
+	bool has_irq = xe_i2c_irq_present(xe);
 	unsigned int i;
 
 	xe_i2c_irq_reset(xe);
+
+	/* Cut off the software IRQ gate and flush in-flight handlers if active */
+	WRITE_ONCE(xe->i2c, NULL);
+	if (has_irq)
+		xe_irq_synchronize_irq(xe);
+
 	xe_amc_exit(i2c);
 
 	/* Stop the notifier from arming the client work before teardown. */
@@ -334,7 +350,6 @@ static void xe_i2c_remove(void *data)
 	}
 
 	xe_i2c_unregister_adapter(i2c);
-	xe->i2c = NULL;
 }
 
 /**
-- 
2.50.1

