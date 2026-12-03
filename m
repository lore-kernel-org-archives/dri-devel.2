Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9393B606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRGzuq2X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EED7C10E0E4;
	Thu,  3 Dec 2026 04:21:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66DEF10E396;
 Thu,  3 Dec 2026 04:21:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4DC0541B72;
 Thu,  3 Dec 2026 04:21:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796271690;
 b=NOnkbhsSQzpBH89m1KhP1h8BH1F/R1sVkrctZ9Y8B/q5PBANxP9GDtYEdOLG3RrZFNvk
 f9ffSsm4291cCbdgndThVRX4X87jC9kLFErGOWFooUvYbFRRpzm3spQRXYYp67w/TPKrh
 QCwuZW2Xd34ciSDAMaxgDhX99TtNdDHNeXFCIGittuCo9Xt4XdEmnQP8lBVsJLRa5gAin
 sCta/CrOO1FNBwDrVEcPwFKKnduZUee4wYHsiiAVimYDRchcmfaV37V5nIyX7+KHtfER4
 rSDF0MKusHn54Q9zGWZedoYmA3kupjJGtQKd+0FyzicusxWaUiTP+jYxkNqxEhd10Kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796271690;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=vrVMJ1dO8gKcY4s5301HljgyX7C+mACDM54u8L3YcVY=;
 b=J8nrGKyNWVH+sZ+ig3Wxg/xgHbkKYTnJtX+8nZ4h7ZfR45cG1bzbnnWCqygVbYGweq4y
 NoVKRV9ftmwMmh9UlyEzzZJQwsW8+FwXmHyC9Axlhs8o5Yvb9BZ9l/Q3TF/CeM3pJ7DR6
 xhbfBlEn4Oj8PU5n1OZgr+R2M4BD79RPJRr6YrNyEfoqRZ5Knnq0RZgAB5MBGREmHfxUB
 71NKO92LFFeNAIGVHcixLb9owh8w/GRRrUjQJVa2PwxxADud2Ixl+KuA0AWTHEj16u79M
 r1E5DuygLfJtQ1YmvHSPEOXE+O7DChVuvpGUaL7uPUE7kemP+R28Zb3jAgSH+dLxUYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3C3851F000C1;
 Thu,  3 Dec 2026 04:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796271690;
 bh=vrVMJ1dO8gKcY4s5301HljgyX7C+mACDM54u8L3YcVY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FRGzuq2XFE3yz09BVkTu5r/NC0NLbZY/yJBeIsYr6O11nuMe4XC0+3Svy7BFr3ERX
 BCiHdp09qeSO0C7Os0VraHVlxySPVE32eSAGqjc8nhgqaxEZmvKamEVeKbnHINRjdy
 f1MRWwiXFS+s7HVbobt1Mb0vP+juQQoVh0aCBPS6F+e6F+rcrusLB8raeDMC+0Zh3X
 2mM7li+HniZLop+lvibkmXh2N5FrCTMDbixSt6wdQH/JNKx1ZsEhDESzk5OAAf3KN/
 uA3YqFjQ4EwTt2ikErDrB+hrGnDTeY8W8GNaZ2q5CNsvuncCpaWqpmUNzTbGki5G3x
 /PKMagWNkHsyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B7CED4F7A7;
 Thu,  3 Dec 2026 04:21:28 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Thu, 03 Dec 2026 14:21:11 +1000
Subject: [PATCH v4 1/2] drm/nouveau: leave GSP-capable GPUs to nova-core
 when requested
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-nova-nouveau-gsp-v4-1-eb3e5e111968@redhat.com>
References: <20261203-nova-nouveau-gsp-v4-0-eb3e5e111968@redhat.com>
In-Reply-To: <20261203-nova-nouveau-gsp-v4-0-eb3e5e111968@redhat.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 nova-gpu@lists.linux.dev, Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9916; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=W5YESWC/cIMmdPFGXk33U0c8GIt9XmQQIcONF3BulFo=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrEO5H2Z4S/R7ZwwrmFqTaZpMR+wI80FDbEthcN
 OhAH+KJQHmJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxDuRwAKCRAMdPNZecSG
 vhO0D/wJtq8V+TGfwJ/0UoUKJ2TNX9GI42OLbHzdH6x8x1xshdVJYN5Lkcg29ElHn1OQr0HwXYp
 BXYoQNPlsC1VGh3sdVLqBKDVjYkkfNi69Qu6SWo4z3K7f3nHce4Yhshy7g7UllHbPTe8FjQRY3Y
 6jcbd0rQnBNkAVD/a8y2OgHwwQf+WnPC2iWQATnbvXvG1NMqGfda6ayjRLCb4CVXDc15ZkFlHKw
 6v6tg3oQrkF0HngO5cAIJ28uP7go8gXc7fYcWF7BiqzM33sD2xaI+COfPtgqPokZxATdcV2FNH+
 rSnCVArEQ38KTEuA3AQS86UwWf6SB2Auf54pMsYhWZ7RLZyNgdCyQtjbjDPh90jz5mqKoop7pyo
 R9ZhR8PK3VYT15do7n/5P6bB4laBNcBFUfyjkELOkUzFX6sn/xyA76cIQTF2Ewp3BhRyU0wzhMo
 I/I9p6kLNjfb3s0kzcpfYLIUHygAxGx8Dq64gzSp4ToIyvzrFTPkGZZ1PyEeOcPF1iALaduYd/f
 z2qqkLWDuxJYoJqSkPHOjIz6+QhVIwsaly+90INb65EWyasuF5Z55NZqEs3FszmiUouvqrvUapu
 tRFP8M0Ak3BZZzUux5y2jFWkf5iCaTO6hW7lkRzWqqEYGzUeOfKSZmTh4q1WFXFstFU9SoRy6BD
 CrmtJGS6YAHP3XQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: airlied@redhat.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

nouveau currently binds to every NVIDIA GPU it encounters. The
nova-core driver is being written for GSP-capable (Turing and later)
GPUs, so the two drivers compete for the same devices, with whichever
registers first winning.

Make nouveau leave GSP-capable GPUs to nova-core when nova-core has
been made the default driver for them: the nouveau bind_gsp module
parameter now defaults to the inverse of the NOVA_CORE_BIND_GSP option
introduced by the follow-up patch ("nova-core: only bind to GPUs when
explicitly requested"). Until that option exists, or in configurations
that do not build nova-core at all, its value is N and nouveau keeps
binding as before. The parameter still overrides the default in both
directions.

The GPU is rejected in nvkm_device_ctor(), right after the chipset
has been identified and before any subdevs are constructed;
constructing subdevs would already load GSP firmware for a GPU that
is not going to be used.

Since a rejected GPU is handed off to another driver, the ctor failure
path now cleans up after itself: a new nvkm_device_dtor() (also used
by nvkm_device_del()) releases the subdevs, interrupt state, BAR
mapping and nv_devices membership of a partially constructed device,
so that the callers only have to release the resources they allocated
themselves. nvkm_device_pci_new() disables the PCI device and frees
the container on failure; the Tegra error handling already did the
equivalent. This also fixes the pre-existing leaks on the other ctor
failure paths (unknown chipset, vGPU detection), where the device
stayed on nv_devices with the PCI device enabled and the allocation
leaked.

Pre-Turing GPUs are always bound, as no other driver claims them, and
Tegra platform devices are unaffected since nova-core only handles
PCI devices.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/core/pci.h   |  6 +-
 drivers/gpu/drm/nouveau/nouveau_drm.c             | 10 +++-
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c | 67 ++++++++++++++++++-----
 drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c  | 11 +++-
 4 files changed, 75 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/core/pci.h b/drivers/gpu/drm/nouveau/include/nvkm/core/pci.h
index 7444c4d59e09..4ba9313a736b 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/core/pci.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/core/pci.h
@@ -7,8 +7,12 @@ struct nvkm_device_pci {
 	struct nvkm_device device;
 	struct pci_dev *pdev;
 	bool suspend;
+	/* GSP-capable (Turing and later) GPUs may be bound; mirrors the
+	 * bind_gsp module parameter.
+	 */
+	bool bind_gsp;
 };
 
 int nvkm_device_pci_new(struct pci_dev *, const char *cfg, const char *dbg,
-			struct nvkm_device **);
+			bool bind_gsp, struct nvkm_device **);
 #endif
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 5e1336615cf6..6f279d78066c 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -112,6 +112,12 @@ MODULE_PARM_DESC(runpm, "disable (0), force enable (1), optimus only default (-1
 static int nouveau_runtime_pm = -1;
 module_param_named(runpm, nouveau_runtime_pm, int, 0400);
 
+MODULE_PARM_DESC(bind_gsp, "bind to GSP-capable (Turing and later) GPUs "
+		 "(default: Y unless CONFIG_NOVA_CORE_BIND_GSP is set; "
+		 "0 = leave them to other drivers, e.g. nova)");
+static bool nouveau_bind_gsp = !IS_ENABLED(CONFIG_NOVA_CORE_BIND_GSP);
+module_param_named(bind_gsp, nouveau_bind_gsp, bool, 0400);
+
 static const struct drm_driver driver_legacy_kms;
 static const struct drm_driver driver_atomic_kms;
 
@@ -881,7 +887,8 @@ static int nouveau_drm_probe(struct pci_dev *pdev,
 	/* We need to check that the chipset is supported before booting
 	 * fbdev off the hardware, as there's no way to put it back.
 	 */
-	ret = nvkm_device_pci_new(pdev, nouveau_config, nouveau_debug, &device);
+	ret = nvkm_device_pci_new(pdev, nouveau_config, nouveau_debug,
+				  nouveau_bind_gsp, &device);
 	if (ret)
 		return ret;
 
@@ -1460,6 +1467,7 @@ static void nouveau_display_options(void)
 	DRM_DEBUG_DRIVER("... runpm        : %d\n", nouveau_runtime_pm);
 	DRM_DEBUG_DRIVER("... vram_pushbuf : %d\n", nouveau_vram_pushbuf);
 	DRM_DEBUG_DRIVER("... hdmimhz      : %d\n", nouveau_hdmimhz);
+	DRM_DEBUG_DRIVER("... bind_gsp      : %d\n", nouveau_bind_gsp);
 }
 
 static const struct dev_pm_ops nouveau_pm_ops = {
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
index a2ed8c4fe52a..9d8e82781a25 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
@@ -25,6 +25,7 @@
 #include "acpi.h"
 
 #include <core/option.h>
+#include <core/pci.h>
 
 #include <subdev/bios.h>
 #include <subdev/therm.h>
@@ -3081,22 +3082,37 @@ nvkm_device_init(struct nvkm_device *device)
 	return ret;
 }
 
+/* Release the state constructed by nvkm_device_ctor(), apart from the
+ * resources owned by the caller (bus-specific state and the container
+ * allocation).
+ *
+ * Must be called with nv_devices_mutex held.
+ */
+static void
+nvkm_device_dtor(struct nvkm_device *device)
+{
+	struct nvkm_subdev *subdev, *tmp;
+
+	nvkm_intr_dtor(device);
+
+	list_for_each_entry_safe_reverse(subdev, tmp, &device->subdev, head)
+		nvkm_subdev_del(&subdev);
+
+	if (device->pri)
+		iounmap(device->pri);
+
+	list_del(&device->head);
+}
+
 void
 nvkm_device_del(struct nvkm_device **pdevice)
 {
 	struct nvkm_device *device = *pdevice;
-	struct nvkm_subdev *subdev, *subtmp;
+
 	if (device) {
 		mutex_lock(&nv_devices_mutex);
 
-		nvkm_intr_dtor(device);
-
-		list_for_each_entry_safe_reverse(subdev, subtmp, &device->subdev, head)
-			nvkm_subdev_del(&subdev);
-
-		if (device->pri)
-			iounmap(device->pri);
-		list_del(&device->head);
+		nvkm_device_dtor(device);
 
 		if (device->func->dtor)
 			*pdevice = device->func->dtor(device);
@@ -3152,6 +3168,14 @@ nvkm_device_ctor(const struct nvkm_device_func *func,
 	unsigned chipset;
 
 	mutex_lock(&nv_devices_mutex);
+
+	/* Initialize the state that the failure unwinding at done: relies
+	 * on, so that it is safe to run on every error path.
+	 */
+	INIT_LIST_HEAD(&device->head);
+	INIT_LIST_HEAD(&device->subdev);
+	nvkm_intr_ctor(device);
+
 	if (nvkm_device_find_locked(handle))
 		goto done;
 
@@ -3165,7 +3189,6 @@ nvkm_device_ctor(const struct nvkm_device_func *func,
 	device->name = name;
 	list_add_tail(&device->head, &nv_devices);
 	device->debug = nvkm_dbgopt(device->dbgopt, "device");
-	INIT_LIST_HEAD(&device->subdev);
 
 	mmio_base = device->func->resource_addr(device, NVKM_BAR0_PRI);
 	mmio_size = device->func->resource_size(device, NVKM_BAR0_PRI);
@@ -3381,6 +3404,21 @@ nvkm_device_ctor(const struct nvkm_device_func *func,
 		goto done;
 	}
 
+	/* Unless nouveau is the default NVIDIA driver, leave GSP-capable
+	 * (Turing and later) PCI GPUs to other drivers, such as nova-core.
+	 * Older GPUs are always bound.
+	 *
+	 * Reject before subdevs are constructed, as that would already load
+	 * GSP firmware for GPUs that are not going to be used.
+	 */
+	if (device->func->pci && device->card_type >= TU100 &&
+	    !device->func->pci(device)->bind_gsp) {
+		nvdev_info(device, "leaving GSP-capable GPU to other drivers "
+			   "(bind_gsp=0)\n");
+		ret = -ENODEV;
+		goto done;
+	}
+
 	/* read strapping information */
 	strap = nvkm_rd32(device, 0x101000);
 
@@ -3402,7 +3440,6 @@ nvkm_device_ctor(const struct nvkm_device_func *func,
 		device->name = device->chip->name;
 
 	mutex_init(&device->mutex);
-	nvkm_intr_ctor(device);
 
 #define NVKM_LAYOUT_ONCE(type,data,ptr)                                                      \
 	if (device->chip->ptr.inst) {                                                        \
@@ -3446,9 +3483,11 @@ nvkm_device_ctor(const struct nvkm_device_func *func,
 
 	ret = nvkm_intr_install(device);
 done:
-	if (ret && device->pri) {
-		iounmap(device->pri);
-		device->pri = NULL;
+	if (ret) {
+		/* Unwind the partially constructed device, so that the caller
+		 * only has to release the resources it allocated itself.
+		 */
+		nvkm_device_dtor(device);
 	}
 	mutex_unlock(&nv_devices_mutex);
 	return ret;
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c
index 248623b91e29..7e0127ff415f 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c
@@ -1650,7 +1650,7 @@ nvkm_device_pci_func = {
 
 int
 nvkm_device_pci_new(struct pci_dev *pci_dev, const char *cfg, const char *dbg,
-		    struct nvkm_device **pdevice)
+		    bool bind_gsp, struct nvkm_device **pdevice)
 {
 	const struct nvkm_device_quirk *quirk = NULL;
 	const struct nvkm_device_pci_device *pcid;
@@ -1692,8 +1692,8 @@ nvkm_device_pci_new(struct pci_dev *pci_dev, const char *cfg, const char *dbg,
 		pci_disable_device(pci_dev);
 		return -ENOMEM;
 	}
-	*pdevice = &pdev->device;
 	pdev->pdev = pci_dev;
+	pdev->bind_gsp = bind_gsp;
 
 	ret = nvkm_device_ctor(&nvkm_device_pci_func, quirk, &pci_dev->dev,
 			       pci_is_pcie(pci_dev) ? NVKM_DEVICE_PCIE :
@@ -1705,8 +1705,13 @@ nvkm_device_pci_new(struct pci_dev *pci_dev, const char *cfg, const char *dbg,
 				    PCI_FUNC(pci_dev->devfn), name,
 			       cfg, dbg, &pdev->device);
 
-	if (ret)
+	if (ret) {
+		pci_disable_device(pci_dev);
+		kfree(pdev);
 		return ret;
+	}
+
+	*pdevice = &pdev->device;
 
 	/* Set DMA mask based on capabilities reported by the MMU subdev. */
 	if (pdev->device.mmu && !pdev->device.pci->agp.bridge)

-- 
2.56.1


