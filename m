Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F5E606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTkQsRbP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF97110E493;
	Mon,  7 Dec 2026 03:28:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C784710E096;
 Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4B75561B22;
 Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796614122;
 b=il5Vc4sG07bOTxEd/IXbG3mVeNR8DGHFJVf66V0y12DpC8vTBIP890K4klzTkCIO9/19
 Au4Rk2j3197J5727NLCsusDqqbmYxCMU58NCirwRu61l11HCBMVpXthBbxfYfE5va9VYb
 3o8HcsuUKs3RipYuNaIZwTcjFH5/M5bFcJ4lP41Pomck2LFSvV7qKkRsW7URDwHukMIgq
 AGGnxiPJBOjfv7qJwUPLKYohmaSGOZovMlZD+6VK3MzPOgCo95eJMJxoMGNSx+D7hwhpX
 ZpUwxpWdGpMsZKFQt+37ag7zTI3gKG4fF3gB8BnQCU7oo59fQ7X3C6Kd3EmNhEC0i4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796614122;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=SvV7hcAeoerPhwrGT+zhNk7K+iaH6G8PlTC7ODZSM3o=;
 b=lKWHSOk0odmXMe155Htp3mkWAFqfhHDw93WgemMtipwcdT9N3Iw6FpXyp6wz4xm5D/Dh
 cmV70neN5n9gR5H7FV9WC1baPGLja6JtVZWd2psrau65j1MQWvep564Izsknd4HJr8Rzz
 fjM8ECcz60evnq6RkDiF8o978ufeykyOp8Qbev+0oLNcvVXwG6bRYtwIE/aZ76FCzpQRx
 Pjaq/Vm2xstHz/9l0vjX41ycJiTEjYfGNaDQjSX4X3lAFb/JpCK1E+7GhI1APClR9PLtU
 XlzlFwOyCSD2JQpHMuEvSKHv0f5G1KgmitBauigQEb6dFkBeKd7xYslS40xFJetaMHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 61B771F00A10;
 Mon,  7 Dec 2026 03:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796614122;
 bh=SvV7hcAeoerPhwrGT+zhNk7K+iaH6G8PlTC7ODZSM3o=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=YTkQsRbPJ7AkpAlluCamVaV0E4HHoTaRsnbQGardEpNQNPEyR1bah+IOP5zJ37uNu
 tS5vcXFbxm4UZd+9HB5GUr/V7indamzY/Off1DztMpxcVcYc3O9VIWLGR/ZWU807Wu
 2ZNnq+EiQiT6iU6KoBvJ8l1tMpmi7rEeEe7+Cr/2/GFS/D6rZa8dY5d40Qw6SWjnJC
 4mGJK0x1td+jPwbl7UgwxxAAEguXnRwXB//k8oQFb22Ng/HK0XQ/Z74pOeXcWounL0
 e/pq8ZpcNnkXljvGhGJ3TYef9DtmLfnWAaP1NSAACDCzda1knyiuqDzNS+mTCvrbR4
 nRWmgg8f5751w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E292950AA5;
 Mon,  7 Dec 2026 03:28:40 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 07 Dec 2026 13:28:31 +1000
Subject: [PATCH 1/8] nouveau/gsp: refactor libos entry handling for r535.
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-nouveau-cleanups-v1-1-8f214108993f@redhat.com>
References: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
In-Reply-To: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3003; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=4ZxS35dLqEFDjO5OJZ4yntzJulG+4WMUA/tqFFY/l7w=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFiflREt8MH1+5zxdtyPMliYP3tSqAXgSC/A3j
 Q9qOpm9+g2JAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYn5QAKCRAMdPNZecSG
 vverD/4vsxxG6Uibguqg+XGyg7CgczmjRorJIbSCcTSwsjY1DUXKML+0qEbyIeLxNg+MpuZJg1H
 38lR6MwMMXLyuTu6k65vbEHJs0XUL5wntbXaBirwa21EltPrvpxU5KrC7QpPv9u5u2qin+Q64+E
 UNnH5CzQztKJ8P3pYoyWB8xakFMerBPBw3W8e+ZROcWUW7daZ1WLKvCRVYIy5Bg4U0dTe8FxZ0X
 hDI657+ZI5iKnwmmcb0sNFKYzD3WONV/BR7LVdG4nW/4dVP2/U8A/M6jEev+MMFnfkGYFxZB4qT
 15JehzInHwYjq/qkwquOL2kr0Fe8XJiXJ0q4LV5fG/DRNtRnRsdKvWs/DZ2nD/k8RIwEYmlMZ7C
 cNmgyhvHpeKCK7//Pg+N5vfNvOLTXMS1c/9YkTOvfq5Tdl6J9DfwqQnI+pqC0WUHmr3hcX4+NTY
 4fwrMRWLnR5zOuV7ErSAhPbPRupywuLH4w5g8ayfKQYBms078TKGkjv/TT/eURatvgPrNw13l3o
 LNrtiK68x71iGWs83EjctRRm0PgOpnrXxgav6l5WzN2HkodFTVuv7ss5xWJRDP9RlG+GEUhCdOq
 yidfEJDBr+ZABQheEYqTRorGv3gZrCeBmJplcQT8MiRzoiqCoZg+p+U2oWHxk2RjB1Qd6Y6Vrb5
 7HcdmAxbROKaBpQ==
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

This just refactors the libos entries that are the same pattern,
allocate + fill out entry.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 .../gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c  | 49 +++++++++++-----------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
index fe590a045d70..56f8e25dcaa5 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
@@ -1472,6 +1472,28 @@ static void create_pte_array(u64 *ptes, dma_addr_t addr, size_t size)
 		ptes[i] = (u64)addr + (i << GSP_PAGE_SHIFT);
 }
 
+static int
+gsp_fill_libos_entry(struct nvkm_gsp *gsp,
+		     LibosMemoryRegionInitArgument *arg,
+		     size_t size,
+		     struct nvkm_gsp_mem *mem,
+		     const char *name)
+{
+	int ret;
+
+	ret = nvkm_gsp_mem_ctor(gsp, size, mem);
+	if (ret)
+		return ret;
+
+	arg->id8  = r535_gsp_libos_id8(name);
+	arg->pa   = mem->addr;
+	arg->size = mem->size;
+	arg->kind = LIBOS_MEMORY_REGION_CONTIGUOUS;
+	arg->loc  = LIBOS_MEMORY_REGION_LOC_SYSMEM;
+	create_pte_array(mem->data + sizeof(u64), mem->addr, mem->size);
+	return 0;
+}
+
 /**
  * r535_gsp_libos_init() -- create the libos arguments structure
  * @gsp: gsp pointer
@@ -1518,39 +1540,18 @@ r535_gsp_libos_init(struct nvkm_gsp *gsp)
 
 	args = gsp->libos.data;
 
-	ret = nvkm_gsp_mem_ctor(gsp, 0x10000, &gsp->loginit);
+	ret = gsp_fill_libos_entry(gsp, &args[0], 0x10000, &gsp->loginit, "LOGINIT");
 	if (ret)
 		return ret;
 
-	args[0].id8  = r535_gsp_libos_id8("LOGINIT");
-	args[0].pa   = gsp->loginit.addr;
-	args[0].size = gsp->loginit.size;
-	args[0].kind = LIBOS_MEMORY_REGION_CONTIGUOUS;
-	args[0].loc  = LIBOS_MEMORY_REGION_LOC_SYSMEM;
-	create_pte_array(gsp->loginit.data + sizeof(u64), gsp->loginit.addr, gsp->loginit.size);
-
-	ret = nvkm_gsp_mem_ctor(gsp, 0x10000, &gsp->logintr);
+	ret = gsp_fill_libos_entry(gsp, &args[1], 0x10000, &gsp->logintr, "LOGINTR");
 	if (ret)
 		return ret;
 
-	args[1].id8  = r535_gsp_libos_id8("LOGINTR");
-	args[1].pa   = gsp->logintr.addr;
-	args[1].size = gsp->logintr.size;
-	args[1].kind = LIBOS_MEMORY_REGION_CONTIGUOUS;
-	args[1].loc  = LIBOS_MEMORY_REGION_LOC_SYSMEM;
-	create_pte_array(gsp->logintr.data + sizeof(u64), gsp->logintr.addr, gsp->logintr.size);
-
-	ret = nvkm_gsp_mem_ctor(gsp, 0x10000, &gsp->logrm);
+	ret = gsp_fill_libos_entry(gsp, &args[2], 0x10000, &gsp->logrm, "LOGRM");
 	if (ret)
 		return ret;
 
-	args[2].id8  = r535_gsp_libos_id8("LOGRM");
-	args[2].pa   = gsp->logrm.addr;
-	args[2].size = gsp->logrm.size;
-	args[2].kind = LIBOS_MEMORY_REGION_CONTIGUOUS;
-	args[2].loc  = LIBOS_MEMORY_REGION_LOC_SYSMEM;
-	create_pte_array(gsp->logrm.data + sizeof(u64), gsp->logrm.addr, gsp->logrm.size);
-
 	ret = r535_gsp_rmargs_init(gsp, false);
 	if (ret)
 		return ret;

-- 
2.56.1


