Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914F3606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baEXNY+q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBF3A10E884;
	Tue, 15 Dec 2026 06:14:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A73E510E98E;
 Tue, 15 Dec 2026 06:14:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B1F04535C;
 Tue, 15 Dec 2026 06:14:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797315247;
 b=btmKh4aAwNB51Vv4ecFkEnUWJrj7miL1HMK6TYBZW/IwPUGUx+zBSWlit3vRSPcO5F9k
 2JhdpY9ZNOOdoqzlDgbmKdj6yOZzPTP7SLmyMzDdHjdKtGK93xzpTLujtCFhIpylpv4U4
 nIXEf/eF8N5UVMDimrL+k774EHLLyyML113ngjXHj30x8AIYMgSzhx59AgssnQGpCDrie
 SorIH1lGTHVun4BWOC4h0k1hzGlJ+zBwPQDh6XVYZycgvQWyT6b2j7TKtW3xQ2QTuDO3J
 VqICGQS+3KG0UeA+DfeSh4pPtPwnIFtnCP/TGv36K2eKdwZF1js3vcttTAd8NGBrEdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797315247;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=xtzTinPN8I0K7W10KvKxvNXkUGVG5B9Zk4HyUM1qPlU=;
 b=igbco4rDeG5RvAor9lfC/GS4D9p4MCB1EKPVc+K9fP0Ifzetizt7BphT9vfbD4cscW9f
 ofEDcftGvHOIAUGd0CyC6EZvtSkpatyOoYEFv5P4cbNVdRTN27uckEgFs2Agrgp88wGNB
 50UZXRCkNB/FrJ4PQiBtgcHQmDzdgI0Hm13DbGykbe4wUPhvEGYrYADYnpvEHrEsV2cLh
 pkybJbiMmuiAbxF8pQmplkO+3CsOMvUCJwkMnvM2XUkkDz67/ErYqi3Nj+lZ8s1ZoUdCB
 VZutrnG5QNUUNUOCq/ScNAp0yi3vjhyfDVKM7D80H97dEJG89PxdswcXXVkwAQ0+GQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CBBBF1F01569;
 Tue, 15 Dec 2026 06:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797315247;
 bh=xtzTinPN8I0K7W10KvKxvNXkUGVG5B9Zk4HyUM1qPlU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=baEXNY+qNHMrt1MeoCNxVS5Tm1D76/DzT7yLnDrhP+YtGma49zdXKFR3RWyNcw1x2
 oGYwZgB2wh9JsWIfO3Ayky+9BVqzm+2DNyWNkjhNsV8ADJ5vD1jhF89+23SxNv+CZK
 9e1RTze1nbT4uhlWffKFfLQkdmfrRwx4LKS2uzJZs8f9gjK1fySLYWOa55jJLd/nBo
 qpxHJq5xySrBda5XH6Kb3sIQtnmsuLVrbli4xpjiBj1+TLe6awXwVVXAKv9QEH9IXb
 K2lW1qJlmQ6d5dVUynGjTHczvAJ7tkOiLj9Ls6FvIgvhDPRyQRW0By2ipIdITX10I+
 +87vb+UcIwEiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 58A3F53FC1;
 Tue, 15 Dec 2026 06:14:06 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Tue, 15 Dec 2026 16:13:56 +1000
Subject: [PATCH 1/4] drm/nouveau/fifo: add nvkm_fifo_engine_sclass_get()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-nouveau-no-wake-v1-1-f498cc90a688@redhat.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
In-Reply-To: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4491; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=/KgJNfkjYZHXSOf9FypBrbcB57LW0Pds8tDqgvuhga4=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrINqsbHojcl0Ptt4LVYg7NDX5t4+PgiJLmqFma
 HIeFT+nkZSJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCayDarAAKCRAMdPNZecSG
 vimLD/9T/T6nFsVG21lN/sq0pogdq2N8FfSnvJGQVK6fplyiOOXVf2cYCEnCxxVWRPNi34zqtni
 jmZrKmB3wSkWfJ7NBkqmV/dLg+sxMxJXRVb7WL/zDm+hOlXyYwFUL/KtTU1b9AJPEJG6O182xGq
 reEIMAVKNs9hRisMe+ROb1vMpl2V3q33m+Ocp/4aMA9ZyFiC0Ltp37jAxLHkwEEBscJXgu22GnV
 bFRdCY7aZ05Il7oaJ+6/FGxH1+uuCtfSdqVuWWabaEBR6pS4+dPJHKylUh0D4yHEcLOUW2nRLP0
 C5GCALmJy+3dbL9nxsDtWqIo0EJeQiPwosfi+9hJZTBdh6zlAJ5anJ13a7ygW6hO90NHXblrmpA
 J0UcRfdAun6YOMm7XyNVEjLVsA5g6uIkQF2FL3MhTPneap+TIoHmktOWcBYWPhKXsc3kPw54xwO
 suC7Q2mHURAdlAhDx5urAWeaExZ5R8anQ6Ni1C7SGtzYfVqhtWtwqTgVNBIF2Za1SCH4cR7JHk0
 kBzovEQqSd6BCO91FbzNCWqdG/sxQes/NhS5psx8I0qYsYT7QnyLN+wSyvmJrUm5WyIhnzROmjC
 TzESdG39Xcm74X9GGoCF/bv6eK1UCZ/zPUAlBz2lKCsyyElPe0iU+WXPD7YjCOz5ZDelspi3rPA
 o4PMqYwvoEDD1uQ==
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

This adds a helper to wake over every runlist of the device,
and return a combined list of engine classes. This is all
static data from engine construction so doesn't require
waking up the GPU or having an active channel.

This lets us build a total list of classes to give to userspace
at probe time to avoid powering up a channel.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h |  4 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c    | 86 ++++++++++++++++++++++
 2 files changed, 90 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h b/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h
index 96c16cfccf16..5107803367db 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h
@@ -93,6 +93,10 @@ void nvkm_fifo_pause(struct nvkm_fifo *, unsigned long *);
 void nvkm_fifo_start(struct nvkm_fifo *, unsigned long *);
 bool nvkm_fifo_ctxsw_in_progress(struct nvkm_engine *);
 
+struct nvif_sclass;
+
+int nvkm_fifo_engine_sclass_get(struct nvkm_device *, struct nvif_sclass **);
+
 int nv04_fifo_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_fifo **);
 int nv10_fifo_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_fifo **);
 int nv17_fifo_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_fifo **);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c
index 9dd924694306..63e2913117ae 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c
@@ -27,12 +27,15 @@
 #include "runl.h"
 #include "runq.h"
 
+#include <core/device.h>
 #include <core/gpuobj.h>
+#include <core/oclass.h>
 #include <subdev/bar.h>
 #include <subdev/mc.h>
 #include <subdev/mmu.h>
 
 #include <nvif/cl0080.h>
+#include <nvif/object.h>
 #include <nvif/unpack.h>
 
 bool
@@ -393,3 +396,86 @@ nvkm_fifo_new_(const struct nvkm_fifo_func *func, struct nvkm_device *device,
 
 	return nvkm_engine_ctor(&nvkm_fifo, device, type, inst, true, &fifo->engine);
 }
+
+static int
+nvkm_fifo_engine_sclass_add(struct nvif_sclass **psclass, int *pcount,
+			    const struct nvkm_sclass *sclass)
+{
+	struct nvif_sclass *ret;
+
+	ret = krealloc(*psclass, sizeof(**psclass) * (*pcount + 1), GFP_KERNEL);
+	if (!ret)
+		return -ENOMEM;
+
+	ret[*pcount].oclass = sclass->oclass;
+	ret[*pcount].minver = sclass->minver;
+	ret[*pcount].maxver = sclass->maxver;
+
+	*psclass = ret;
+	(*pcount)++;
+	return 0;
+}
+
+/* Enumerate the object classes that can be instantiated on a channel,
+ * across every runlist, without requiring a channel to exist.
+ *
+ * Everything walked here is static data (engine class tables are built
+ * during engine construction, including on RM from static info), so it
+ * is safe to call with the device runtime-suspended.
+ *
+ * The returned kmalloc()ed array (owned by the caller) may contain
+ * duplicates, eg. one entry per CE instance for the copy class.
+ */
+int
+nvkm_fifo_engine_sclass_get(struct nvkm_device *device, struct nvif_sclass **psclass)
+{
+	struct nvkm_engine *engine = nvkm_device_engine(device, NVKM_ENGINE_FIFO, 0);
+	struct nvif_sclass *sclass = NULL;
+	struct nvkm_fifo *fifo;
+	struct nvkm_runl *runl;
+	struct nvkm_engn *engn;
+	int ret = 0, count = 0;
+
+	*psclass = NULL;
+	if (!engine)
+		return 0;
+	fifo = nvkm_fifo(engine);
+
+	list_for_each_entry(runl, &fifo->runls, head) {
+		nvkm_runl_foreach_engn(engn, runl) {
+			const struct nvkm_engine_func *func = engn->engine->func;
+
+			if (func->fifo.sclass) {
+				struct nvkm_oclass oclass;
+
+				for (int index = 0; ; index++) {
+					memset(&oclass, 0x00, sizeof(oclass));
+					oclass.engine = engn->engine;
+
+					func->fifo.sclass(&oclass, index);
+					if (!oclass.base.oclass)
+						break;
+
+					ret = nvkm_fifo_engine_sclass_add(&sclass, &count, &oclass.base);
+					if (ret)
+						break;
+				}
+			} else {
+				for (int index = 0; func->sclass[index].oclass; index++) {
+					ret = nvkm_fifo_engine_sclass_add(&sclass, &count,
+									  &func->sclass[index]);
+					if (ret)
+						break;
+				}
+			}
+
+			if (ret) {
+				kfree(sclass);
+				return ret;
+			}
+		}
+	}
+
+	*psclass = sclass;
+	return count;
+}

-- 
2.56.1


