Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2270606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhnU74fV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC28410EFA8;
	Tue, 22 Dec 2026 08:34:47 +0000 (UTC)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3BEB10EA8C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:52:19 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c59a1620ef2so49967466b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:52:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797897138; cv=none;
 d=google.com; s=arc-20260327;
 b=hiz1jZTWt+IDjCQZqdhjnSyy1gtR1m+wDNPcIi5MGhw3/z+Ozp4M2/gguJhsD7BdFp
 6CYENqSYSAOSc5Ks3WozPT6Oe2D6RWYayx2IGJHrL67Uy3bJjZ/P7oisMPxoLnn76weD
 QFP+kZ1nAMk1mZxTg0RTlWOyaTO/BpiYwedQyux2Krms+kL2FhGrEG0VrgHsUkDsZ3gO
 x3rJ7OEL4r5+YajBti+KmlTegIJ3lMIcO364J7s1DhtgqSDnitFxj+P6Khg3vQ/fBk52
 o8ITSD1jREKeOnTsn2GTFuSXht0mNYTgdhtAlCgNwslY+38H7vnpCmYF4ANtawsKGEP7
 4Mew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=vZ0jkshqQQriZvTq4mOdl8IULLBoCXvlUuvUUkGyFhc=;
 fh=z09CUlJKKDekJ8G1BJ36lynoocBRBHbb7sFldR7koIc=;
 b=DiPuahMfDONjqvPF6qZBrusP8zc92/HZcXeJeB0n3xvGZp/y2fTnTt0AHsU1pmRzjn
 rX1VjxZnD51gLW8n7ezAMSFoR3oGb2BPZlNvFxNUBAvCOSrnny0VN8j6dXKdPdYjjMBT
 DtY13lwt5eozy6LeDkB4G62FC9ObNUe1TIZuXZQiOlHruyAQclCYqCC7tZBwHLTMfBUi
 nL5HM2iYADqGkPVZcoHZ4N0KeBDnB+3IgO1ltiXF3eIOEXQhYrx2CCR6bnCYJ2I7efk0
 qP416RpXNDmGZQY/3YZag/LDfJebX5q+kUT/F8cTNL6lh93BJ9JVCQYk2G2sDO73jR4C
 CpYg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897138; x=1798501938; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vZ0jkshqQQriZvTq4mOdl8IULLBoCXvlUuvUUkGyFhc=;
 b=GhnU74fV8NcNYYawG1iCt6hs+cFXF7ssPA5L+WhINO5pZ7g3CwAy0pTq6sp2VVk9DX
 WxSYvG4hEH4QwW14UCT7TBqZODxbKK2DgjnHOZEzORXGY0vtg3s/9MolVaqVC/Z8+rhY
 Q8noqq8Urt/nL9lcCq3KvG3ZkGjs2W4dSVVdWMNh/pC4/rsNL0QJUQJS40r9y3Zs1q5/
 Unrac0AccYDf4N9NKn5bDE99FWK3chZU9EtMErjPSRgAIAHSzBHyEhCkSQ7La0g64UNm
 AyNne9tOnFql2dWiKEwNxrZZlFgq8kkczD/eJKFB6brlOKxgfQ135zmQg95tg8TxAb5E
 3FzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897138; x=1798501938;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vZ0jkshqQQriZvTq4mOdl8IULLBoCXvlUuvUUkGyFhc=;
 b=EXlLQaaXrs426Oxp3ZGqEduyEnhhWYntU+s5x3kfsFgyhBMVP1YZQu1+kk5ioXIGyD
 RAXp8Pr1Vq+wNYjh+GFTJdE/M6sWsr5+nDie5ljUWzRQ7rZP+nw5Vc0kq4aV5omSokOE
 NfaxgTszpL7ogEtL19sAPX8l69iLDjHeAzCZmdafyLlM2g3F7WbNwNa1O/BESf/3sDuW
 xIptpcwCYQZ/PQbGFF1bta8XmsH2nVWB1YwF+T4uAY3QmFd1coZvylYENxyKUAV0mzQJ
 Qez7dr8d0Ft/2cnKqVQykEPaT3wnxzX4FnT3fJNXlurptmTDbqdkY9OPdIpZ6ZnN47UD
 QZ7A==
X-Gm-Message-State: AB4q+uHVC4k/EcsYNDG9bAi2gz6ybeqKeAMd/KKfMltGFWgiZCBNPfn9
 IIaYDyKC1xKVvZOG1vf6bRam3XAA5NHx/3JDWoG/wH5bdjQM79x8X3c5KNaB8GcxH5ffeITKSfE
 L2I/l3xmHOywPpcoRbY1y9BWBWgO32mM=
X-Gm-Gg: AZFdTZcou/RUQdr3xx3EAwxn/LTSNbaPvvgBaqGOeafNEpq3W3xbcw3d82FMdiCKfkS
 54v0U3etiSCKRPexvp4QqHHs8VrjKFwWp85bSgiOLl5Ql0/k0R4SssqJQAsq0oqAAn6Ox6fy5n5
 d7pAmkwTcDaslHzwhFmdFK9YzUFMhq08W8xnytVsFmF0pGnSi+yFbtL2rtyjXP7ixKD6KNQByuS
 lQ1OMOU+z9G00eR6ixFmbuCJU5nLEmkoRzeBERxOvNS2myB4vhWJB5Zhs24zem9K8/7wH4WNO03
 7BGZk9XaFcDsCfFWPCKprV5CTAhqywX1yaE3sRIMEyP6fQwAOPNhAMyxuqqeQVjzgrMLDSnJUjK
 tLxrDgOq2pR0TerNXvaLfPWmSOhLPsLXRT6AeiNqyoiB23pS46EM7CiejP68=
X-Received: by 2002:a17:907:728b:b0:c55:dc4a:c2c8 with SMTP id
 a640c23a62f3a-c59ea8258b6mr5860466b.38.1797897138195; Mon, 21 Dec 2026
 15:52:18 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 21 Dec 2026 15:52:16 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: john3909@gmail.com
Date: Mon, 21 Dec 2026 15:52:16 -0800
X-Gm-Features: Aa3M54qeRw8l_EvdWkwVPQsLjyLNvg4h2Pm8XQDX8YjWGMlxNtOkpcnjqEXw124
Message-ID: <CAG_2M598Psmyvdi85_rvv+DqfzuVPWCqeY-KefUJT7CBBapETA@mail.gmail.com>
Subject: [RFC PATCH 05/13] drm/nouveau: extend GK107 engine state diagnostics
To: nouveau@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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

Extend paired snapshots with GPU engine and mapping state for
correlation with rendering corruption after wake.

Signed-off-by: John Syne <john3909@gmail.com>
---
 .../drm/nouveau/nouveau_suspend_snapshot.c    | 156 +++++++++++++++++-
 1 file changed, 148 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
index 42c5e47..fc2dc31 100644
--- a/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
+++ b/drivers/gpu/drm/nouveau/nouveau_suspend_snapshot.c
@@ -8,6 +8,14 @@
 #include <core/subdev.h>
 #include <subdev/instmem.h>
 #include <subdev/ltc.h>
+#include <subdev/fb.h>
+#include <engine/disp.h>
+#include <engine/fifo.h>
+#include "nvkm/engine/gr/gf100.h"
+#include "nvkm/engine/fifo/runl.h"
+#include "nvkm/engine/fifo/runq.h"
+#include "nvkm/engine/fifo/cgrp.h"
+#include "nvkm/engine/disp/head.h"

 #include "nouveau_drv.h"
 #include "nouveau_uvmm.h"
@@ -49,8 +57,10 @@ static const u32 gk107_registers[] = {
 	0x400100, 0x400108, 0x400110, 0x400118, 0x40060c,
 	0x400700, 0x400704, 0x400708, 0x404000, 0x404600,
 	0x405840, 0x40601c, 0x407020, 0x408030, 0x408850,
-	0x408958, 0x409604, 0x409800, 0x409804, 0x409808,
+	0x408958, 0x409604, 0x409614, 0x409800, 0x409804, 0x409808,
 	0x40980c, 0x409810, 0x409814, 0x40981c, 0x409b00, 0x409c18,
+	0x400500, 0x418880, 0x418888, 0x41888c, 0x418890, 0x418894,
+	0x4188a4, 0x4188b4, 0x4188b8, 0x419cc0, 0x419eb4, 0x100800,
 	/* Display configuration for head zero; other live heads below. */
 	0x616548, 0x616588, 0x61658c, 0x616610, 0x616618,
 	0x616620, 0x616624, 0x616798, 0x6167a4,
@@ -124,6 +134,122 @@ snapshot_gpuva(struct nouveau_drm *drm, struct
seq_buf *buf)
 	mutex_unlock(&drm->clients_lock);
 }

+static void
+snapshot_memory(struct seq_buf *buf, const char *name, struct nvkm_memory *mem)
+{
+	if (mem)
+		seq_buf_printf(buf, "kernel-memory %s addr=%llx size=%llu\n",
+			       name, nvkm_memory_addr(mem), nvkm_memory_size(mem));
+}
+
+static void
+snapshot_graphics(struct nvkm_device *device, struct seq_buf *buf)
+{
+	struct gf100_gr *gr;
+	unsigned int gpc, tpc, rop, i;
+	static const u32 gpc_regs[] = {
+		0x0420, 0x0434, 0x0438, 0x043c, 0x0824, 0x0900,
+		0x0910, 0x0914, 0x0918, 0x1028, 0x2608, 0x2c90,
+	};
+	static const u32 tpc_regs[] = {
+		0x005c, 0x0084, 0x0224, 0x0430, 0x048c, 0x0508, 0x0648, 0x0650,
+	};
+
+	if (!device->gr || !device->gr->engine.subdev.use.enabled)
+		return;
+	gr = gf100_gr(device->gr);
+	seq_buf_printf(buf, "graphics gpcs=%u tpcs=%u rops=%u
context-size=%u zcull-size=%u\n",
+		       gr->gpc_nr, gr->tpc_total, gr->rop_nr, gr->size, gr->size_zcull);
+	snapshot_memory(buf, "gr-pagepool", gr->pagepool);
+	snapshot_memory(buf, "gr-bundle", gr->bundle_cb);
+	snapshot_memory(buf, "gr-attribute", gr->attrib_cb);
+	snapshot_memory(buf, "gr-unknown", gr->unknown);
+	for (gpc = 0; gpc < gr->gpc_nr; gpc++) {
+		seq_buf_printf(buf, "gpc %u tpcs=%u ppcs=%u mask=%x\n",
+			       gpc, gr->tpc_nr[gpc], gr->ppc_nr[gpc], gr->ppc_mask[gpc]);
+		for (i = 0; i < ARRAY_SIZE(gpc_regs); i++)
+			snapshot_register(device, buf, GPC_UNIT(gpc, gpc_regs[i]));
+		for (tpc = 0; tpc < gr->tpc_nr[gpc]; tpc++)
+			for (i = 0; i < ARRAY_SIZE(tpc_regs); i++)
+				snapshot_register(device, buf, TPC_UNIT(gpc, tpc, tpc_regs[i]));
+	}
+	for (rop = 0; rop < gr->rop_nr; rop++) {
+		snapshot_register(device, buf, ROP_UNIT(rop, 0x070));
+		snapshot_register(device, buf, ROP_UNIT(rop, 0x144));
+	}
+}
+
+static void
+snapshot_fifo(struct nouveau_drm *drm, struct seq_buf *buf)
+{
+	struct nvkm_device *device = drm->nvkm;
+	struct nvkm_fifo *fifo = device->fifo;
+	struct nvkm_runl *runl;
+	struct nvkm_runq *runq;
+	unsigned int i;
+
+	if (!fifo || !fifo->engine.subdev.use.enabled)
+		return;
+	for (i = 0; i < min_t(unsigned int, drm->chan_total, 4096); i++)
+		snapshot_register(device, buf, 0x800004 + i * 8);
+
+	nvkm_runq_foreach(runq, fifo) {
+		snapshot_register(device, buf, 0x003080 + runq->id * 4);
+		snapshot_register(device, buf, 0x002390 + runq->id * 4);
+		snapshot_register(device, buf, 0x040120 + runq->id * 0x2000);
+		snapshot_register(device, buf, 0x040148 + runq->id * 0x2000);
+		snapshot_register(device, buf, 0x04014c + runq->id * 0x2000);
+	}
+	nvkm_runl_foreach(runl, fifo) {
+		struct nvkm_engn *engn;
+		struct nvkm_cgrp *cgrp;
+
+		mutex_lock(&runl->mutex);
+		seq_buf_printf(buf, "runlist %d channels=%d groups=%d blocked=%d
offset=%u changed=%d\n",
+			       runl->id, runl->chan_nr, runl->cgrp_nr,
+			       runl->blocked, runl->offset, atomic_read(&runl->changed));
+		snapshot_register(device, buf, 0x002284 + runl->id * 8);
+		nvkm_runl_foreach_engn(engn, runl) {
+			if (engn->engine->subdev.type != NVKM_ENGINE_SW)
+				snapshot_register(device, buf, 0x002640 + engn->id * 8);
+		}
+		nvkm_runl_foreach_cgrp(cgrp, runl) {
+			struct nvkm_chan *chan;
+
+			seq_buf_printf(buf, "group %d:%d channels=%d recovery=%d name=%s\n",
+				       runl->id, cgrp->id, cgrp->chan_nr, atomic_read(&cgrp->rc),
cgrp->name);
+			nvkm_cgrp_foreach_chan(chan, cgrp)
+				seq_buf_printf(buf, "channel %d:%d runq=%d inst=%llx userd=%llx
blocked=%d errored=%d name=%s\n",
+					       runl->id, chan->id, chan->runq,
+					       chan->inst ? chan->inst->addr : 0,
+					       chan->userd.mem ? nvkm_memory_addr(chan->userd.mem) +
chan->userd.base : 0,
+					       atomic_read(&chan->blocked), atomic_read(&chan->errored),
chan->name);
+		}
+		mutex_unlock(&runl->mutex);
+	}
+}
+
+static void
+snapshot_display(struct nvkm_device *device, struct seq_buf *buf)
+{
+	struct nvkm_head *head;
+	static const u32 head_regs[] = {
+		0x616548, 0x616588, 0x61658c, 0x616610, 0x616618,
+		0x616620, 0x616624, 0x616798, 0x6167a4,
+	};
+	unsigned int i;
+
+	if (!device->disp || !device->disp->engine.subdev.use.enabled)
+		return;
+	list_for_each_entry(head, &device->disp->heads, head) {
+		seq_buf_printf(buf, "head %d htotal=%u vtotal=%u hz=%u depth=%u\n",
+			       head->id, head->arm.htotal, head->arm.vtotal,
+			       head->arm.hz, head->arm.or.depth);
+		for (i = 0; i < ARRAY_SIZE(head_regs); i++)
+			snapshot_register(device, buf, head_regs[i] + head->id * 0x800);
+	}
+}
+
 static void
 snapshot_live(struct nouveau_drm *drm, struct seq_buf *buf)
 {
@@ -132,6 +258,8 @@ snapshot_live(struct nouveau_drm *drm, struct seq_buf *buf)
 	struct nvkm_subdev *subdev;
 	struct nvkm_ltc *ltc = device->ltc;
 	u32 i, val;
+	bool gr_enabled = device->gr && device->gr->engine.subdev.use.enabled;
+	bool fifo_enabled = device->fifo && device->fifo->engine.subdev.use.enabled;

 	seq_buf_printf(buf, "device chipset=%x revision=%x pci_power=%d
bus_master=%u\n",
 		       device->chipset, device->chiprev, pdev->current_state,
pdev->is_busmaster);
@@ -141,14 +269,26 @@ snapshot_live(struct nouveau_drm *drm, struct
seq_buf *buf)

 		seq_buf_printf(buf, "pci %03x %08x status=%d\n", i, val, ret);
 	}
-	for (i = 0; i < ARRAY_SIZE(gk107_registers); i++)
-		snapshot_register(device, buf, gk107_registers[i]);
+	for (i = 0; i < ARRAY_SIZE(gk107_registers); i++) {
+		u32 addr = gk107_registers[i];

-	/* Kepler has a 4096-entry PFIFO channel control table. The
-	 * second word is explicitly read/modified/written by the driver.
-	 */
-	for (i = 0; i < min_t(unsigned int, drm->chan_total, 4096); i++)
-		snapshot_register(device, buf, 0x800004 + i * 8);
+		if (addr >= 0x400000 && addr < 0x600000 && !gr_enabled)
+			continue;
+		if (addr >= 0x002000 && addr < 0x003000 && !fifo_enabled)
+			continue;
+		if (addr >= 0x600000)
+			continue; /* Display heads are captured individually below. */
+		snapshot_register(device, buf, addr);
+	}
+	snapshot_graphics(device, buf);
+	snapshot_fifo(drm, buf);
+	snapshot_display(device, buf);
+	if (device->fb) {
+		snapshot_memory(buf, "fb-mmu-read", device->fb->mmu_rd);
+		snapshot_memory(buf, "fb-mmu-write", device->fb->mmu_wr);
+		seq_buf_printf(buf, "fb page=%u flush-page=%llx\n", device->fb->page,
+			       (u64)device->fb->sysmem.flush_page_addr);
+	}

 	list_for_each_entry(subdev, &device->subdev, head)
 		seq_buf_printf(buf, "subdev %s enabled=%u initialized=%u references=%u\n",
-- 
2.55.0
