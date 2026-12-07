Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D78D606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XotcFpYX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25DD510EA82;
	Mon,  7 Dec 2026 03:29:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE73D10E475;
 Mon,  7 Dec 2026 03:28:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5877461B2C;
 Mon,  7 Dec 2026 03:28:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796614126;
 b=hIziMX+z23963iAvzSbUvN3oOObkVg95Jc9HRYJAAWFf02BM/9SUQFiGV4/vGhnrHCIm
 JMPRo+IZP/KhMjYMq8cQnwSbHeCuUvmMlozSMNs0mzlD7Jnaeq73sVSJAXw9FwNLJaJiu
 M7Mh9uRC3zdCv4QAlrFrdT86nF/SICoo/V+lrfkYMloMqCD/NxqWFz4u9iLs4hUPcweks
 sV/gFb0E48sw4Vy0Io1S7N469cY7OH84tjhdNKVbct/FDHN0mIGI6Kpxc42KKcRJ3nrfk
 n2uV2aywlMlbcYt+7c3DRk+ltMIM5HYZiJTiZVDg8Wk/O12/rAA6kb19yRxF0PMfc8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796614126;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=T2TElJ4+MkgR3wlOC2dIe24pF9xPJwi+um7HTtGlZ1U=;
 b=F2sQZh5urH4N4k8QyNtpCiP1bIedYWdNP/xqqJLyfFeL++FE4lSwgFbbTrPaoJ/bx2qM
 reI3r/utWIDorPqpdWWTrDGokKRKy/sUG2VyPwabx6/w5z/SLeouzXkbqYmh485wOb3QY
 AGz0Wc1EqxzO6g74McdOrGvTtZL5q80nIK42lOCtZu5aN/4x8bZs6OsPbGFeOTNj7psKG
 yh5QmAs62ZRtQXtDD8IpbsMMdHlhd/d9xG+mvqkUfLlhjPcfAR80I1ox5wHXaOV1K520b
 I3dG9W157s8IXUOvGnpoFs5mJsTRSQGyEQXNliIWV14IJcZrzTW98NHKD5jvtHcrC+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E6AC81F00A18;
 Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796614126;
 bh=T2TElJ4+MkgR3wlOC2dIe24pF9xPJwi+um7HTtGlZ1U=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=XotcFpYXSGjXxAfbNAH4Vak02ihiTI1BUq58DOvGG7VuH/GMkMCx9Ne7edeIi2aPk
 WJLh4p06Xm9XxMghSoV0/Vs6Tfx0vwt3/AtZvL41ETw/O0w3margirMDrJfSy3zAlH
 wg+E2bJUqSoUBjGjaGa6dSXqIp1aPA8FPcy42aJ4DAUUfxkMJLkq/8BAykBb9d2JmM
 jH5hiqZ4jZRiEUxyfWWOxIbAEy+0H5Mdcx7RDCinPVyuzpKbEKVwTdVhPwdPLFIqx6
 Jiq610xIuqwKBhplfuH/7xxGKzV/KatQGyKyBegV5+1LD/xB2aNnByXwUkWwmTezNe
 gXxcwNhEP4mLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 47C3A50AC4;
 Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 07 Dec 2026 13:28:35 +1000
Subject: [PATCH 5/8] nouveau/gsp: fifo/gr: add memory targets to the fifo
 channel setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-nouveau-cleanups-v1-5-8f214108993f@redhat.com>
References: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
In-Reply-To: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6996; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=1/zJMM9jKjBEEmVIUXQQIydRI5Fk8B8r2LpvaUuLDIU=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFifmUPhmGJbbx0xEmPbjEm+3bYej5VDrvcR+5
 dTQwydWfHuJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYn5gAKCRAMdPNZecSG
 vpXUD/9lvzGn5inJ+1NPoMDwdinqXx1+cT+6v+Qd8wRlfFWXn3OY/kz+XPv0+GuA31EgDSN2xkw
 QYHGqOnD7eTHT6npNiiN8aKWkHwez97Vf7I3NS8BIZzxkdT4HW8/dsZQJU6gYARGhPnuJBFUda0
 MxtojbOMHjRaVGFtFnVx5J/LJHQeyE0AafbrHhYJFyesrnn8FaGYsrproWTQK16rFeZ2P/wpXBK
 NHitEdrJPHcAOLGkuHSkg0JZ2koXn8PC+s/dUAz3x+FNYiRkGOpZ6Dnl4dIJLYhuzBwzQOZlgrf
 aDhuEXwTyWvzOtDb9YxFyiK3b2kayBOq/n2XtSc8I6bo6UAwElxzX0mg25e49Q10XBy4b4r/e+c
 Y6YjkYG0Zgy+Vx6FY5ECWE2U29oa3m6ydyTBIWHADIFhyNkdQvfsuB+Puazxwo35so5SfBY6LTo
 n/aIsgrKrLzPkFgrFn0Qi2I7/elcL8OLBD1yYUNe4w4aXC+SCgFXfbIxoar0xEV5TVa4kFOJeJv
 yOGEGZUH1geIZf0RsSmgTdDuq+Toh8QFy+C4CmpKqER62n7eEt3OGcWmpQlbHClHGnvNVRKWFWe
 UOc7H6uMuaYPWriRgmxRVqNgLWsq7G59mvPHEa6cov3P5an8gdl3rv13Q/I9Ei+/a2mMXAtGUrr
 Npo7Q9HZncGR4/Q==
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

This will allow channels to point at other memory types, this
should have no effect on current systems.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/chan.c        | 12 ++++++++----
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/fifo.c | 16 +++++++++-------
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c   |  4 +++-
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/fifo.c | 12 ++++++------
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/gr.c   |  2 ++
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/rm.h        |  2 ++
 6 files changed, 30 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/chan.c b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/chan.c
index 418a8918bcb8..6ef84b862314 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/chan.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/chan.c
@@ -446,10 +446,14 @@ nvkm_chan_new_(const struct nvkm_chan_func *func, struct nvkm_runl *runl, int ru
 				return -EINVAL;
 			}
 
-			ret = nvkm_memory_kmap(userd, &chan->userd.mem);
-			if (ret) {
-				RUNL_DEBUG(runl, "userd %d", ret);
-				return ret;
+			if (nvkm_memory_target(userd) == NVKM_MEM_TARGET_VRAM) {
+				ret = nvkm_memory_kmap(userd, &chan->userd.mem);
+				if (ret) {
+					RUNL_DEBUG(runl, "userd %d", ret);
+					return ret;
+				}
+			} else {
+				chan->userd.mem = nvkm_memory_ref(userd);
 			}
 
 			chan->userd.base = ouserd;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/fifo.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/fifo.c
index 6603b1951772..76adb39deb0d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/fifo.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/fifo.c
@@ -121,18 +121,18 @@ r535_chan_alloc(struct nvkm_gsp_device *device, u32 handle,
 
 	args->instanceMem.base = chan_args->inst_addr;
 	args->instanceMem.size = fifo->func->chan.func->inst->size;
-	args->instanceMem.addressSpace = 2;
-	args->instanceMem.cacheAttrib = 1;
+	args->instanceMem.addressSpace = chan_args->inst_target == NVKM_MEM_TARGET_VRAM ? 2 : 1;
+	args->instanceMem.cacheAttrib = chan_args->inst_target == NVKM_MEM_TARGET_HOST ? 0 : 1;
 
 	args->userdMem.base = chan_args->userd_addr;
 	args->userdMem.size = fifo->func->chan.func->userd->size;
-	args->userdMem.addressSpace = 2;
-	args->userdMem.cacheAttrib = 1;
+	args->userdMem.addressSpace = chan_args->userd_target == NVKM_MEM_TARGET_VRAM ? 2 : 1;
+	args->userdMem.cacheAttrib = chan_args->userd_target == NVKM_MEM_TARGET_HOST ? 0 : 1;
 
 	args->ramfcMem.base = chan_args->inst_addr;
 	args->ramfcMem.size = 0x200;
-	args->ramfcMem.addressSpace = 2;
-	args->ramfcMem.cacheAttrib = 1;
+	args->ramfcMem.addressSpace = chan_args->inst_target == NVKM_MEM_TARGET_VRAM ? 2 : 1;
+	args->ramfcMem.cacheAttrib = chan_args->inst_target == NVKM_MEM_TARGET_HOST ? 0 : 1;
 
 	args->mthdbufMem.base = chan_args->mthdbuf_addr;
 	args->mthdbufMem.size = fifo->rm.mthdbuf_size;
@@ -189,7 +189,9 @@ r535_chan_ramfc_write(struct nvkm_chan *chan, u64 offset, u64 length, u32 devm,
 		.mthdbuf_addr = chan->rm.mthdbuf.addr,
 		.vmm = chan->vmm,
 		.gpfifo_offset = offset,
-		.gpfifo_length = length
+		.gpfifo_length = length,
+		.inst_target = nvkm_memory_target(chan->inst->memory),
+		.userd_target = nvkm_memory_target(chan->userd.mem),
 	};
 	ret = rmapi->fifo->chan.alloc(&chan->vmm->rm.device, NVKM_RM_CHAN(chan->id),
 				      &chan_args, &chan->rm.object);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c
index a36de4e5633b..d87ac73b42ab 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gr.c
@@ -315,7 +315,9 @@ r535_gr_oneinit(struct nvkm_gr *base)
 		.mthdbuf_addr = nvkm_memory_addr(golden.inst) + 0x2000,
 		.vmm = golden.vmm,
 		.gpfifo_offset = 0,
-		.gpfifo_length = 0x1000
+		.gpfifo_length = 0x1000,
+		.inst_target = nvkm_memory_target(golden.inst),
+		.userd_target = nvkm_memory_target(golden.inst),
 	};
 	ret = rm->api->fifo->chan.alloc(&golden.vmm->rm.device, NVKM_RM_CHAN(0),
 					&chan_args, &golden.chan);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/fifo.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/fifo.c
index e28c7251ea10..f6169390d4f1 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/fifo.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/fifo.c
@@ -66,18 +66,18 @@ r570_chan_alloc(struct nvkm_gsp_device *device, u32 handle,
 
 	args->instanceMem.base = chan_args->inst_addr;
 	args->instanceMem.size = fifo->func->chan.func->inst->size;
-	args->instanceMem.addressSpace = 2;
-	args->instanceMem.cacheAttrib = 1;
+	args->instanceMem.addressSpace = chan_args->inst_target == NVKM_MEM_TARGET_VRAM ? 2 : 1;
+	args->instanceMem.cacheAttrib = chan_args->inst_target == NVKM_MEM_TARGET_HOST ? 0 : 1;
 
 	args->userdMem.base = chan_args->userd_addr;
 	args->userdMem.size = fifo->func->chan.func->userd->size;
-	args->userdMem.addressSpace = 2;
-	args->userdMem.cacheAttrib = 1;
+	args->userdMem.addressSpace = chan_args->userd_target == NVKM_MEM_TARGET_VRAM ? 2 : 1;
+	args->userdMem.cacheAttrib = chan_args->userd_target == NVKM_MEM_TARGET_HOST ? 0 : 1;
 
 	args->ramfcMem.base = chan_args->inst_addr;
 	args->ramfcMem.size = 0x200;
-	args->ramfcMem.addressSpace = 2;
-	args->ramfcMem.cacheAttrib = 1;
+	args->ramfcMem.addressSpace = chan_args->inst_target == NVKM_MEM_TARGET_VRAM ? 2 : 1;
+	args->ramfcMem.cacheAttrib = chan_args->inst_target == NVKM_MEM_TARGET_HOST ? 0 : 1;
 
 	args->mthdbufMem.base = chan_args->mthdbuf_addr;
 	args->mthdbufMem.size = fifo->rm.mthdbuf_size;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/gr.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/gr.c
index 354562ba9d35..1a9616198d54 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/gr.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r570/gr.c
@@ -141,6 +141,8 @@ r570_gr_scrubber_init(struct r535_gr *gr)
 		.vmm = gr->scrubber.vmm,
 		.gpfifo_offset = 0,
 		.gpfifo_length = 0x1000,
+		.inst_target = nvkm_memory_target(gr->scrubber.inst),
+		.userd_target = nvkm_memory_target(gr->scrubber.inst),
 	};
 	ret = rm->api->fifo->chan.alloc(&gr->scrubber.vmm->rm.device, KGRAPHICS_SCRUBBER_HANDLE_CHANNEL,
 					&chan_args, &gr->scrubber.chan);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/rm.h b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/rm.h
index d902a3e12986..e4330ea2b1a7 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/rm.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/rm.h
@@ -42,6 +42,8 @@ struct nvkm_rm_chan_alloc_args {
 	struct nvkm_vmm *vmm;
 	u64 gpfifo_offset;
 	u32 gpfifo_length;
+	enum nvkm_memory_target inst_target;
+	enum nvkm_memory_target userd_target;
 };
 
 struct nvkm_rm_api {

-- 
2.56.1


