Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32695606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdmidGzR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C274210F80A;
	Tue, 22 Dec 2026 08:35:28 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9951A10EC3F
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:17 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c56c646b924so45903766b.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:52:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897136; cv=none;
 d=google.com; s=arc-20260327;
 b=cIxvmj4rJUbK6npf4HTcTPKqqjs+lfMRmyFwcZyDgxY4GxaYCJYaChUWTN4KYAlCwb
 EusmmPIeI8Hy/RpHkNcFB9OcblLukhJ3AIGOkQ7iCwOXPQmZbiXAcg96OWAUTzU1j4qw
 tG8W4ze7YvIc72skdFDWrUAhZH3hNhrGnwVpWd7mPRBu7Ehe7TQPJj8ui8fjmYx4wjbk
 LoE2G0dbMqIS1OcmMadq5BUjhSSBwMJU7SlI2tjNWkpq2sXcdMLsr/Kbi83JpXJcxKZd
 egQ5l9FACodTXH2tFZcsfirnf3Q5O6qSyweEq13zwWzDlxg5n4Xp1h8JLg2hBe+Y7+aF
 NniA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=RHKXsVE3mWzgaSLcPG50OfmD8HYsPmSZuJbtSRSIlFQ=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=PASF7dtNQpuzWo0x/fD2nakQep/uuX9arfYn0J55vAEk5F2vObAGmb2nTAxqxxgS16
 7C83Obekl0Q28zJc6HuqGUYIya7LL6OYOODPq9nwP41oADllRwUgH71SaVtKH5m9r/G2
 bbJApsHl0iXjI3W5Bgb+2zfl/+TslSDwcqRI/WmP/DIaoue/T4n4rsmcyc+SFQgNWBOF
 V2pTyfjnHzobLVAl+VpBFzJVstEiVMFH57L/SKmKOMkbHOh57K2Tn4xGcmY6Yi8kiSee
 rfzi0V5IZ4nX5qlGGdGTBl8X6wetmQIYf7xNLTNPABPGGdXeL2VgKNM0FfAOmYUlcQa8
 qZ1Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897136; x=1798501936; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RHKXsVE3mWzgaSLcPG50OfmD8HYsPmSZuJbtSRSIlFQ=;
 b=YdmidGzRzsyVbEMi+/1qLMFtM4XrsgugxBGX3WN5ZcQcaWdVhk92drveS8RsfeQQ0J
 hgm1C0hTWkej+c4+d3SHK36omh+OIG6WVxTQiNXP7u3YwUn2L9J3h3+YgkdBCxxOlKOu
 njM79gY4dE33frq24v17OADNry7TjNHnrd5XikEY6JV1i4Af4BP8EqpLiwt3ovbVifn5
 YOlZEDL3bbM1ovQXgeEDjk6ikst4GGWOlmGW962LkI9hUs5HDhb8MPl3FSC2LM+IlBel
 fYt/qcuIwCQtELz6WvPyPE8Xapj5tIECr+LePxkuoLNjQlxOhxkNF0qqe5Xuy5IuFp1j
 Enlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897136; x=1798501936;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RHKXsVE3mWzgaSLcPG50OfmD8HYsPmSZuJbtSRSIlFQ=;
 b=GfBJ389ksBVUeimtkq/kQf8bk3W/q5DcJf2cMfRx1Kb/Yc7qQ4hcaIOkzOkBPSbN81
 QS4AB1N+agfFXRByxOgOG3pDpJl41kgtgYDNmFIlJbXTZzMTx/viOqYlor/tH3QdISS9
 fT7DIZxS3AORTCq1IjFo3kAf/TOsW3CjwowJi5N0BzsrUxUesbbIVFuzSAU88VLuG031
 ebsRdFem0wsiQE+PLLhKZc52JRZ2critzB1mlqH7yibNw2Ex0OIVMq926tdM0Y2ySVU8
 /aBUWjbcJNAOnjA4XVtlZOf90l+xL1J5iGbNw9P/19teiISp7VV0sjmFdPyWlM3kNDkx
 CDWw==
X-Gm-Message-State: AB4q+uEM0HDCqswfwZPQlVSpQjlK6/obyYUR4Ju3syWun/lSaQZedrtl
 YBq6qnNqHr5u1CM9nOcJm4py80jCuNazkAg2jInSfae4lsKUWFISqAKIhQW1Vn4zWyjjvb+ctFj
 F6JqLwFPCjT1sXvQMHDElPKT+HLJlVYY=
X-Gm-Gg: AZFdTZf3O5Eq3Rg3ip8klBr8JOeZNGqny2REzUXFI5qnIZmQEIUiAafzvsaAlsfClTt
 salM4zBknILiBJpZj4Zg8bbtgY3aN5TmWVdSiICGyR91Z2NL8nJu5cVtA+4ikYqlmMef+7LUf3x
 ZCiMl9EJJu9lBKHte4JVkfZpxhJvacHZOrvknJ5aok+sDdw3pqvx+DdBT1fRcsbMoKWzxMTCcHM
 jIH5yT4QvgYLsX9wXTNSKYE2fkDTwYWY8tDKrzspQFAi1CzKp8K0Xv5yjZHWIr0PHEzF0vpMH0a
 03RAjs5HGOO0NmOeVJxFKYN1k0wAOND9iIPbqn5kDnyaFWtbZkRynUbTyTiiQqba3Bosj+P8TPj
 h6kLf+Rlz054fAAm/xQze1J+5vQf4w+ktrc7/fF96Hjy9iUEXit0K4bSMI6Y=
X-Received: by 2002:a17:907:3e20:b0:c59:8ea9:91ec with SMTP id
 a640c23a62f3a-c59ea828547mr4969366b.29.1797897135878; Mon, 21 Dec 2026
 15:52:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:52:14 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:14 -0800
X-Gm-Features: Aa3M54phuigaUOvgRrVn0ttIPHidUi9s3nYdmKOv5MJkJFmRnzngucsJdg96jyw
Message-ID: <CAG_2M593ej42U8YzhEazvOcJLb=rD5Logdr1DqQ4hmNzsBJEzg@mail.gmail.com>
Subject: [RFC PATCH 04/13] drm/nouveau: capture paired GK107 suspend and
 resume state
To: nouveau@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add experimental diagnostics for paired hardware and driver state
snapshots, including selected register readings and instance memory
information. This patch is intended for investigation and needs review
before integration.

Signed-off-by: John Syne <john3909@gmail.com>
---
 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 .../drm/nouveau/include/nvkm/subdev/instmem.h |   2 +
 drivers/gpu/drm/nouveau/nouveau_debugfs.c     |  19 ++
 drivers/gpu/drm/nouveau/nouveau_drm.c         |  11 +-
 drivers/gpu/drm/nouveau/nouveau_drv.h         |   1 +
 .../drm/nouveau/nouveau_suspend_snapshot.c    | 280 ++++++++++++++++++
 .../drm/nouveau/nouveau_suspend_snapshot.h    |  14 +
 .../drm/nouveau/nvkm/subdev/instmem/nv04.c    |  57 +++-
 8 files changed, 382 insertions(+), 3 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
 create mode 100644 drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.h

diff --git a/drivers/gpu/drm/nouveau/Kbuild b/drivers/gpu/drm/nouveau/Kbuild
index 385d245..ff55215 100644
--- a/drivers/gpu/drm/nouveau/Kbuild
+++ b/drivers/gpu/drm/nouveau/Kbuild
@@ -21,6 +21,7 @@ nouveau-$(CONFIG_ACPI) += nouveau_acpi.o
 endif
 nouveau-$(CONFIG_DEBUG_FS) += nouveau_debugfs.o
 nouveau-y += nouveau_drm.o
+nouveau-y += nouveau_suspend_snapshot.o
 nouveau-y += nouveau_hwmon.o
 nouveau-$(CONFIG_COMPAT) += nouveau_ioc32.o
 nouveau-$(CONFIG_LEDS_CLASS) += nouveau_led.o
diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/instmem.h
b/drivers/gpu/drm/nouveau/include/nvkm/subdev/instmem.h
index db835cf..a090b9d 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/instmem.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/instmem.h
@@ -3,12 +3,14 @@
 #define __NVKM_INSTMEM_H__
 #include <core/subdev.h>
 struct nvkm_memory;
+struct seq_buf;

 struct nvkm_instmem {
 	const struct nvkm_instmem_func *func;
 	struct nvkm_subdev subdev;

 	bool suspend;
+	struct seq_buf *snapshot;

 	spinlock_t lock;
 	struct list_head list;
diff --git a/drivers/gpu/drm/nouveau/nouveau_debugfs.c
b/drivers/gpu/drm/nouveau/nouveau_debugfs.c
index 47d5579..f480702 100644
--- a/drivers/gpu/drm/nouveau/nouveau_debugfs.c
+++ b/drivers/gpu/drm/nouveau/nouveau_debugfs.c
@@ -32,6 +32,7 @@
 #include <nvif/class.h>
 #include <nvif/if0001.h>
 #include "nouveau_debugfs.h"
+#include "nouveau_suspend_snapshot.h"
 #include "nouveau_drv.h"

 static int
@@ -249,7 +250,25 @@ static const struct file_operations nouveau_pstate_fops = {
 	.release = single_release,
 };

+static int
+nouveau_debugfs_power_down(struct seq_file *m, void *data)
+{
+	struct drm_info_node *node = m->private;
+
+	return nouveau_snapshot_show(nouveau_drm(node->minor->dev), m, false);
+}
+
+static int
+nouveau_debugfs_wake_up(struct seq_file *m, void *data)
+{
+	struct drm_info_node *node = m->private;
+
+	return nouveau_snapshot_show(nouveau_drm(node->minor->dev), m, true);
+}
+
 static struct drm_info_list nouveau_debugfs_list[] = {
+	{ "gk107_power_down", nouveau_debugfs_power_down, 0, NULL },
+	{ "gk107_wake_up", nouveau_debugfs_wake_up, 0, NULL },
 	{ "vbios.rom",  nouveau_debugfs_vbios_image, 0, NULL },
 	{ "strap_peek", nouveau_debugfs_strap_peek, 0, NULL },
 	DRM_DEBUGFS_GPUVA_INFO(nouveau_debugfs_gpuva, NULL),
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c
b/drivers/gpu/drm/nouveau/nouveau_drm.c
index faca4fd..090c07d 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -66,6 +66,7 @@
 #include "nouveau_abi16.h"
 #include "nouveau_fence.h"
 #include "nouveau_debugfs.h"
+#include "nouveau_suspend_snapshot.h"
 #include "nouveau_connector.h"
 #include "nouveau_platform.h"
 #include "nouveau_svm.h"
@@ -593,6 +594,7 @@ nouveau_drm_device_fini(struct nouveau_drm *drm)
 	nouveau_svm_fini(drm);
 	nouveau_hwmon_fini(dev);
 	nouveau_debugfs_fini(drm);
+	nouveau_snapshot_fini(drm);

 	if (dev->mode_config.num_crtc)
 		nouveau_display_fini(dev, false, false);
@@ -675,6 +677,7 @@ nouveau_drm_device_init(struct nouveau_drm *drm)
 			goto fail_dispinit;
 	}

+	nouveau_snapshot_init(drm);
 	nouveau_debugfs_init(drm);
 	nouveau_hwmon_init(dev);
 	nouveau_svm_init(drm);
@@ -1060,7 +1063,9 @@ nouveau_pmops_suspend(struct device *dev)
 	    drm->dev->switch_power_state == DRM_SWITCH_POWER_DYNAMIC_OFF)
 		return 0;

+	nouveau_snapshot_begin(drm, false);
 	ret = nouveau_do_suspend(drm, false);
+	nouveau_snapshot_end(drm, false, ret);
 	if (ret)
 		return ret;

@@ -1082,17 +1087,21 @@ nouveau_pmops_resume(struct device *dev)
 	    drm->dev->switch_power_state == DRM_SWITCH_POWER_DYNAMIC_OFF)
 		return 0;

+	nouveau_snapshot_begin(drm, true);
 	pci_set_power_state(pdev, PCI_D0);
 	pci_restore_state(pdev);
 	ret = pci_enable_device(pdev);
-	if (ret)
+	if (ret) {
+		nouveau_snapshot_end(drm, true, ret);
 		return ret;
+	}
 	pci_set_master(pdev);

 	ret = nouveau_do_resume(drm, false);

 	/* Monitors may have been connected / disconnected during suspend */
 	nouveau_display_hpd_resume(drm);
+	nouveau_snapshot_end(drm, true, ret);

 	return ret;
 }
diff --git a/drivers/gpu/drm/nouveau/nouveau_drv.h
b/drivers/gpu/drm/nouveau/nouveau_drv.h
index 5fc75dc..a6c11a5 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drv.h
+++ b/drivers/gpu/drm/nouveau/nouveau_drv.h
@@ -298,6 +298,7 @@ struct nouveau_drm {
 	/* power management */
 	struct nouveau_hwmon *hwmon;
 	struct nouveau_debugfs *debugfs;
+	struct nouveau_suspend_snapshot *snapshot;

 	/* led management */
 	struct nouveau_led *led;
diff --git a/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
new file mode 100644
index 0000000..42c5e47
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
@@ -0,0 +1,280 @@
+// SPDX-License-Identifier: MIT
+#include <linux/pci.h>
+#include <linux/seq_buf.h>
+#include <linux/seq_file.h>
+#include <linux/vmalloc.h>
+#include <drm/ttm/ttm_resource.h>
+#include <core/memory.h>
+#include <core/subdev.h>
+#include <subdev/instmem.h>
+#include <subdev/ltc.h>
+
+#include "nouveau_drv.h"
+#include "nouveau_uvmm.h"
+#include "nouveau_suspend_snapshot.h"
+
+#define SNAPSHOT_SIZE (8 * 1024 * 1024)
+
+struct nouveau_suspend_snapshot {
+	struct mutex lock;
+	struct seq_buf down;
+	struct seq_buf up;
+	u64 cycle;
+	bool active;
+	bool complete[2];
+	bool overflow[2];
+};
+
+/*
+ * GK107 registers with known configuration or ordinary status semantics
+ * in the GK104/GF100 Nouveau paths. Never sweep the unrestricted MMIO
+ * aperture: indirect data ports, inaccessible units and read-sensitive
+ * registers cannot safely be treated as ordinary memory.
+ */
+static const u32 gk107_registers[] = {
+	/* PMC, PBUS, BAR and PCIe */
+	0x000000, 0x000100, 0x000200, 0x000204, 0x000260,
+	0x001700, 0x001704, 0x001714, 0x08c040, 0x08c1c0,
+	/* PFIFO */
+	0x002100, 0x002140, 0x002254, 0x00252c, 0x00256c,
+	0x00259c, 0x002630, 0x002a00, 0x002a04,
+	/* FB, MMU and LTC */
+	0x100c10, 0x100c80, 0x100c98, 0x100d10, 0x100d1c,
+	0x100d30, 0x100d3c, 0x100d48, 0x120074,
+	0x17e000, 0x17e030, 0x17e040, 0x17e8c0, 0x17e8d4, 0x17e8d8,
+	0x070004, 0x070010,
+	/* Clock selection */
+	0x137100, 0x1373f4,
+	/* PGRAPH configuration/status and context controller */
+	0x400100, 0x400108, 0x400110, 0x400118, 0x40060c,
+	0x400700, 0x400704, 0x400708, 0x404000, 0x404600,
+	0x405840, 0x40601c, 0x407020, 0x408030, 0x408850,
+	0x408958, 0x409604, 0x409800, 0x409804, 0x409808,
+	0x40980c, 0x409810, 0x409814, 0x40981c, 0x409b00, 0x409c18,
+	/* Display configuration for head zero; other live heads below. */
+	0x616548, 0x616588, 0x61658c, 0x616610, 0x616618,
+	0x616620, 0x616624, 0x616798, 0x6167a4,
+};
+
+static void
+snapshot_register(struct nvkm_device *device, struct seq_buf *buf, u32 addr)
+{
+	seq_buf_printf(buf, "reg %06x %08x\n", addr, nvkm_rd32(device, addr));
+}
+
+static void
+snapshot_resource(struct seq_buf *buf, struct ttm_lru_item *item,
const char *stage)
+{
+	struct ttm_resource *res;
+
+	if (!ttm_lru_item_is_res(item))
+		return;
+	res = ttm_lru_item_to_res(item);
+	seq_buf_printf(buf, "bo %s %p type=%u start=%lx size=%zu
placement=%x pinned=%u\n",
+		       stage, res->bo, res->mem_type, res->start, res->size,
+		       res->placement, res->bo ? res->bo->pin_count : 0);
+}
+
+static void
+snapshot_ttm(struct nouveau_drm *drm, struct seq_buf *buf, const char *stage)
+{
+	struct ttm_device *bdev = &drm->ttm.bdev;
+	struct ttm_resource_manager *man;
+	struct ttm_lru_item *item;
+	int type, priority;
+
+	spin_lock(&bdev->lru_lock);
+	for (type = 0; type < TTM_NUM_MEM_TYPES; type++) {
+		man = ttm_manager_type(bdev, type);
+		if (!man)
+			continue;
+		seq_buf_printf(buf, "ttm %s %d usage=%llu size=%llu\n",
+			       stage, type, man->usage, man->size);
+		for (priority = 0; priority < TTM_MAX_BO_PRIORITY; priority++)
+			list_for_each_entry(item, &man->lru[priority], link)
+				snapshot_resource(buf, item, stage);
+	}
+	list_for_each_entry(item, &bdev->unevictable, link)
+		snapshot_resource(buf, item, stage);
+	spin_unlock(&bdev->lru_lock);
+}
+
+static void
+snapshot_gpuva(struct nouveau_drm *drm, struct seq_buf *buf)
+{
+	struct nouveau_cli *cli;
+	struct drm_gpuva *va;
+
+	mutex_lock(&drm->clients_lock);
+	list_for_each_entry(cli, &drm->clients, head) {
+		struct nouveau_uvmm *uvmm = nouveau_cli_uvmm(cli);
+
+		seq_buf_printf(buf, "client %p name=%s uvmm=%u\n",
+			       cli, cli->name, !!uvmm);
+		if (!uvmm)
+			continue;
+		nouveau_uvmm_lock(uvmm);
+		drm_gpuvm_for_each_va(va, &uvmm->base) {
+			seq_buf_printf(buf, "va %p %016llx size=%llu offset=%llu flags=%x gem=%p\n",
+				       cli, va->va.addr, va->va.range, va->gem.offset,
+				       va->flags, va->gem.obj);
+		}
+		nouveau_uvmm_unlock(uvmm);
+	}
+	mutex_unlock(&drm->clients_lock);
+}
+
+static void
+snapshot_live(struct nouveau_drm *drm, struct seq_buf *buf)
+{
+	struct nvkm_device *device = drm->nvkm;
+	struct pci_dev *pdev = to_pci_dev(drm->dev->dev);
+	struct nvkm_subdev *subdev;
+	struct nvkm_ltc *ltc = device->ltc;
+	u32 i, val;
+
+	seq_buf_printf(buf, "device chipset=%x revision=%x pci_power=%d
bus_master=%u\n",
+		       device->chipset, device->chiprev, pdev->current_state,
pdev->is_busmaster);
+	/* Standard PCI configuration header and conventional capability space. */
+	for (i = 0; i < min_t(unsigned int, pdev->cfg_size, 256); i += 4) {
+		int ret = pci_read_config_dword(pdev, i, &val);
+
+		seq_buf_printf(buf, "pci %03x %08x status=%d\n", i, val, ret);
+	}
+	for (i = 0; i < ARRAY_SIZE(gk107_registers); i++)
+		snapshot_register(device, buf, gk107_registers[i]);
+
+	/* Kepler has a 4096-entry PFIFO channel control table. The
+	 * second word is explicitly read/modified/written by the driver.
+	 */
+	for (i = 0; i < min_t(unsigned int, drm->chan_total, 4096); i++)
+		snapshot_register(device, buf, 0x800004 + i * 8);
+
+	list_for_each_entry(subdev, &device->subdev, head)
+		seq_buf_printf(buf, "subdev %s enabled=%u initialized=%u references=%u\n",
+			       subdev->name, subdev->use.enabled, subdev->oneinit,
+			       refcount_read(&subdev->use.refcount));
+	if (ltc) {
+		seq_buf_printf(buf, "ltc partitions=%u slices=%u tags=%u base=%x\n",
+			       ltc->ltc_nr, ltc->lts_nr, ltc->num_tags, ltc->tag_base);
+		if (ltc->tag_ram)
+			seq_buf_printf(buf, "ltc-tag-ram addr=%llx size=%llu\n",
+				       nvkm_memory_addr(ltc->tag_ram), nvkm_memory_size(ltc->tag_ram));
+		for (i = ltc->zbc_color_min; i <= ltc->zbc_color_max; i++)
+			seq_buf_printf(buf, "zbc-color %u %08x %08x %08x %08x\n",
+				       i, ltc->zbc_color[i][0], ltc->zbc_color[i][1],
+				       ltc->zbc_color[i][2], ltc->zbc_color[i][3]);
+		for (i = ltc->zbc_depth_min; i <= ltc->zbc_depth_max; i++)
+			seq_buf_printf(buf, "zbc-depth %u %08x stencil=%08x\n",
+				       i, ltc->zbc_depth[i], ltc->zbc_stencil[i]);
+	}
+	snapshot_ttm(drm, buf, "live");
+	snapshot_gpuva(drm, buf);
+}
+
+void
+nouveau_snapshot_init(struct nouveau_drm *drm)
+{
+	struct nouveau_suspend_snapshot *snap;
+	char *down, *up;
+
+	if (drm->nvkm->chipset != 0xe7)
+		return;
+	snap = kzalloc_obj(*snap);
+	down = vzalloc(SNAPSHOT_SIZE);
+	up = vzalloc(SNAPSHOT_SIZE);
+	if (!snap || !down || !up) {
+		kfree(snap);
+		vfree(down);
+		vfree(up);
+		NV_ERROR(drm, "GK107 snapshot allocation failed\n");
+		return;
+	}
+	mutex_init(&snap->lock);
+	seq_buf_init(&snap->down, down, SNAPSHOT_SIZE);
+	seq_buf_init(&snap->up, up, SNAPSHOT_SIZE);
+	drm->snapshot = snap;
+}
+
+void
+nouveau_snapshot_fini(struct nouveau_drm *drm)
+{
+	struct nouveau_suspend_snapshot *snap = drm->snapshot;
+
+	if (!snap)
+		return;
+	vfree(snap->down.buffer);
+	vfree(snap->up.buffer);
+	kfree(snap);
+	drm->snapshot = NULL;
+}
+
+void
+nouveau_snapshot_begin(struct nouveau_drm *drm, bool wake)
+{
+	struct nouveau_suspend_snapshot *snap = drm->snapshot;
+	struct seq_buf *buf;
+
+	if (!snap)
+		return;
+	mutex_lock(&snap->lock);
+	if (!wake) {
+		snap->cycle++;
+		snap->complete[true] = false;
+		seq_buf_clear(&snap->up);
+	}
+	buf = wake ? &snap->up : &snap->down;
+	seq_buf_clear(buf);
+	snap->complete[wake] = false;
+	snap->active = true;
+	seq_buf_printf(buf, "GK107 snapshot cycle=%llu phase=%s\n",
+		       snap->cycle, wake ? "wake-up" : "power-down");
+	drm->nvkm->imem->snapshot = buf;
+	if (!wake)
+		snapshot_live(drm, buf);
+}
+
+void
+nouveau_snapshot_end(struct nouveau_drm *drm, bool wake, int status)
+{
+	struct nouveau_suspend_snapshot *snap = drm->snapshot;
+	struct seq_buf *buf;
+
+	if (!snap || !snap->active)
+		return;
+	buf = wake ? &snap->up : &snap->down;
+	if (!status) {
+		if (wake)
+			snapshot_live(drm, buf);
+		else
+			snapshot_ttm(drm, buf, "evacuated");
+	}
+	drm->nvkm->imem->snapshot = NULL;
+	snap->overflow[wake] = seq_buf_has_overflowed(buf);
+	seq_buf_printf(buf, "snapshot-end status=%d\n", status);
+	snap->overflow[wake] |= seq_buf_has_overflowed(buf);
+	snap->complete[wake] = true;
+	snap->active = false;
+	mutex_unlock(&snap->lock);
+	NV_INFO(drm, "GK107 snapshot cycle=%llu phase=%s status=%d overflow=%u\n",
+		snap->cycle, wake ? "wake-up" : "power-down", status, snap->overflow[wake]);
+}
+
+int
+nouveau_snapshot_show(struct nouveau_drm *drm, struct seq_file *m, bool wake)
+{
+	struct nouveau_suspend_snapshot *snap = drm->snapshot;
+	struct seq_buf *buf;
+
+	if (!snap)
+		return -ENODEV;
+	mutex_lock(&snap->lock);
+	buf = wake ? &snap->up : &snap->down;
+	if (snap->complete[wake]) {
+		seq_write(m, buf->buffer, seq_buf_used(buf));
+		if (snap->overflow[wake])
+			seq_puts(m, "\nSNAPSHOT TRUNCATED\n");
+	}
+	mutex_unlock(&snap->lock);
+	return 0;
+}
diff --git a/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.h
b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.h
new file mode 100644
index 0000000..c6d6e67
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: MIT */
+#ifndef __NOUVEAU_SUSPEND_SNAPSHOT_H__
+#define __NOUVEAU_SUSPEND_SNAPSHOT_H__
+
+struct nouveau_drm;
+struct seq_file;
+
+void nouveau_snapshot_init(struct nouveau_drm *);
+void nouveau_snapshot_fini(struct nouveau_drm *);
+void nouveau_snapshot_begin(struct nouveau_drm *, bool wake);
+void nouveau_snapshot_end(struct nouveau_drm *, bool wake, int status);
+int nouveau_snapshot_show(struct nouveau_drm *, struct seq_file *, bool wake);
+
+#endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
index 27444bf..420d813 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/nv04.c
@@ -24,6 +24,8 @@
 #define nv04_instmem(p) container_of((p), struct nv04_instmem, base)
 #include "priv.h"

+#include <linux/crc32.h>
+#include <linux/seq_buf.h>
 #include <core/ramht.h>
 #include <subdev/bar.h>

@@ -155,6 +157,55 @@ nv04_instmem_wr32(struct nvkm_instmem *imem, u32
addr, u32 data)
 	nvkm_wr32(imem->subdev.device, 0x700000 + addr, data);
 }

+static void
+snapshot_saved(struct nvkm_instmem *imem, struct nvkm_instobj *iobj)
+{
+	struct nvkm_memory *mem = &iobj->memory;
+	u64 size = nvkm_memory_size(mem);
+
+	if (!imem->snapshot)
+		return;
+	seq_buf_printf(imem->snapshot, "inst %016llx size=%llu crc=%08x\n",
+		       nvkm_memory_addr(mem), size, crc32_le(0, iobj->suspend, size));
+}
+
+static void
+snapshot_load(struct nvkm_instmem *imem, struct nvkm_instobj *iobj)
+{
+	struct nvkm_memory *mem = &iobj->memory;
+	u64 size = nvkm_memory_size(mem), offset;
+	u32 expected, actual = 0;
+	u8 bytes[256];
+	void __iomem *map;
+
+	if (!imem->snapshot) {
+		nvkm_instobj_load(iobj);
+		return;
+	}
+	expected = crc32_le(0, iobj->suspend, size);
+	nvkm_instobj_load(iobj);
+
+	/* Read back the restored object after nvkm_done() flushed the writes. */
+	map = nvkm_kmap(mem);
+	if (map) {
+		for (offset = 0; offset < size; offset += sizeof(bytes)) {
+			size_t len = min_t(u64, sizeof(bytes), size - offset);
+
+			memcpy_fromio(bytes, map + offset, len);
+			actual = crc32_le(actual, bytes, len);
+		}
+	} else {
+		for (offset = 0; offset < size; offset += sizeof(u32)) {
+			u32 word = nvkm_ro32(mem, offset);
+
+			actual = crc32_le(actual, &word, sizeof(word));
+		}
+	}
+	nvkm_done(mem);
+	seq_buf_printf(imem->snapshot, "inst %016llx size=%llu crc=%08x
expected=%08x match=%u\n",
+		       nvkm_memory_addr(mem), size, actual, expected, actual == expected);
+}
+
 void
 nv04_instmem_resume(struct nvkm_instmem *imem)
 {
@@ -166,7 +217,7 @@ nv04_instmem_resume(struct nvkm_instmem *imem)
 		if (iobj->suspend) {
 			bytes += nvkm_memory_size(&iobj->memory);
 			restored++;
-			nvkm_instobj_load(iobj);
+			snapshot_load(imem, iobj);
 		}
 	}

@@ -176,7 +227,7 @@ nv04_instmem_resume(struct nvkm_instmem *imem)
 		if (iobj->suspend) {
 			bytes += nvkm_memory_size(&iobj->memory);
 			restored++;
-			nvkm_instobj_load(iobj);
+			snapshot_load(imem, iobj);
 		}
 	}

@@ -199,6 +250,7 @@ nv04_instmem_suspend(struct nvkm_instmem *imem)
 				return ret;
 			bytes += nvkm_memory_size(&iobj->memory);
 			saved++;
+			snapshot_saved(imem, iobj);
 		} else {
 			skipped_bytes += nvkm_memory_size(&iobj->memory);
 			skipped++;
@@ -213,6 +265,7 @@ nv04_instmem_suspend(struct nvkm_instmem *imem)
 			return ret;
 		bytes += nvkm_memory_size(&iobj->memory);
 		saved++;
+		snapshot_saved(imem, iobj);
 	}

 	if (imem->subdev.device->chipset == 0xe7)
-- 
2.55.0
