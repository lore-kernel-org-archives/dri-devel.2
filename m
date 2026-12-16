Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98964606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HkXWeUiV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE6A0112CB4;
	Wed, 16 Dec 2026 22:49:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 228DB112C9E;
 Wed, 16 Dec 2026 22:48:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 96EFC61753;
 Wed, 16 Dec 2026 22:48:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797461326;
 b=XP33g6fgdPrTz8uMUB6WzDUtB6KWbdJI90brVspid3In5P0Z/nXRhFPN50CLRYe+E7S/
 V12t3i5Mj/LR4GtqwXnGSNNYAWQyeaW1MsdCgEpB+iP1yz4f+wGxyvERU0wXc8e32eg+Y
 t7+4e0yRckBEm2AaD2+HTkOZL0UGCgLa4isPX9rC/DYezawRN6E6PPJlw5ln21ldCShw7
 wlzPVgy4yAWO6ScdrJF47ws53W24Ahki7azVeYo031ODckxaoLF1jXZBbgHbG5zfIcJS+
 5paNtPVg90lvRPXuJt4WvWLb/wXm1SUIQd/poRQsn+dQqo9ePbz21Eze6wtSWucvGiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797461326;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=fntLRaq6pcmOKImQEsTkBn2S1jUIZJAA7SE0SoVIcpQ=;
 b=VvdIbErQCQsch0Ua21A3Kqa2TTC0lbvEnD1V6S1zBiD+J9wplbeRluUH9pS0DD7eGdV7
 bQRsVDCdWY3RtsWx0RZU8ksoDo72V6zvDwOGZifD96k6ykCIUpD7EM0/OeNBvFIiGzfh8
 XzPDRgwYrL3lSgo/e0GFMdkh4BTqtyeQfqphQTudMYQhwPxTxR+QgeZ/bAMBR/E3HkEDp
 NHrPyqFmu0uFLBcEcxJpckw3QBAI5jgNDB2SlnjD+9PoRnJe7WRffHA4q3TKe00fV9ASB
 b1kEKaKD93aPKMPimt/G7/Y/yp9M9I1b22+zKSWw23PU3DyfOqvQyabp1oYinxBD3xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 052E91F01562;
 Wed, 16 Dec 2026 22:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797461326;
 bh=fntLRaq6pcmOKImQEsTkBn2S1jUIZJAA7SE0SoVIcpQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=HkXWeUiV4y0Q+MGqmDfas+puBcCdw0fWzhGuOplG45DJZjLQo2uAmrQR/nbRIaiwH
 5/6ITiySO0KapQDjZtuy3PLOdPPhyxpUh7XyzkeiU2iEMKxGrLEcCUhPtbq5LoASsl
 J+2hoAZKlEDOrqYr155cPFDq0hC7vWpye0UBHuvPX0JU0gsk2ZcVXVJyuWL/wbptwT
 vqf32QSlgbgFRGbOYMnctjWRaVuHh6hnlwhU+HutdRaOT2J1fT8mo1vJxu1ri6Yrvy
 tL+ufsdhfw+C+VbgOdPDICyK00VeCLlihxoKM7UB0JDO/OEac+BM9aQbo8X4l3lVHU
 b5N87w+/H2wnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 81C365496B;
 Wed, 16 Dec 2026 22:48:44 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Thu, 17 Dec 2026 08:48:33 +1000
Subject: [PATCH v4 2/2] drm/nouveau: don't wait for buffer idle on every move
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-nouveau-bo-wait-v4-2-7674d52330ab@redhat.com>
References: <20261217-nouveau-bo-wait-v4-0-7674d52330ab@redhat.com>
In-Reply-To: <20261217-nouveau-bo-wait-v4-0-7674d52330ab@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 "Thomas H.P. Andersen" <phomes@gmail.com>, Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2498; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=gkAK1NRdDMqqm1blD6bAmntb+qaVphxYdPZnokG2NEU=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrIxVK0R8ImaVEpDhvTsT1L4CafB5XE/goOAExS
 Am7lmuHQEyJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCayMVSgAKCRAMdPNZecSG
 vqCcD/9PqxWJrPM5SLSHGIKzuCGT8UWQhQTOqsZFfPhrD6TyYovBBFTG+nR3VRQIpPzkZ14izaF
 Cavu002t4YV99P/kmDDwY4bSE/iATnaCSs4fwFmX98MqImY4hJOzbTmFSnQSRjXAabwiSfpMbGA
 OJ21lx8+oDMpKXRPKl7CqlRLpCupbcqHIWol896EJ+cxmOtepOjuRIkA2mkD5Gedbgmvan2Fd2Q
 PVsYtu+Mjy/IvkGfKrrvHNo8RH4Th4GiEs55jocsn6hSPve3MNOfzQIgu6KZl9tdT9OTGpFD1yJ
 rBlkz9+uAFk+nXmfr0tSlv+oEas9B9RbqnlhTZ42gAG9Szb3JwV5T/bnt3DxlcWLpafWBtOO5Cw
 u0mWkrpia8iUfTdeibaT44I9txrHH3LLyRRwYJ7UYucu2VYSIhXYdKrUH6sBl3EFoZWc7ymCJb0
 1XwOCWHtlTZwqKOGyiMe1pfjl1CCFwBSP2iowAqrHYN3mkh5gXqyS/jzSVr/ZfWhhovILjQNbBs
 3DT25kZhfHNk7xdlqXAZW4ocufeQ/RvjyKLRBywX/xNuFeThBF7SH213acQprlHKVQ4V+NJcOGB
 i5bwqGlKLgdwpHzL4WR8iGJTk/csHL/GJWghmnBmHoBDPs0MjkiK0DxHwDMc0xGd2LfxTojCwnV
 cBL98/FGEAKwEEg==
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

When bo waits were moved into drivers, nouveau took the big hammer
approach and waited on every move.

Null moves and moves from system placement need no wait: they don't
access the buffer contents, and can't race an async VM_BIND map job,
which validates the buffer out of system placement first.

This keeps waits in the software copy paths, and also other moves
still need them for bookkeeping reservations due to async VM_BIND.

Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/524
Reported-by: Thomas H.P. Andersen <phomes@gmail.com>
Tested-by: Thomas H.P. Andersen <phomes@gmail.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index 401e6b2ed376..196554298e75 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1170,6 +1170,17 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 	struct nouveau_drm_tile *new_tile = NULL;
 	int ret = 0;
 
+	/* Null moves and moves from system placement need no idle wait:
+	 * they don't access the buffer contents (the software copy fallback
+	 * waits for that) and can't race a VM_BIND map job, which always
+	 * validates the buffer out of system placement first.
+	 */
+	if (old_reg && old_reg->mem_type != TTM_PL_SYSTEM) {
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (ret)
+			return ret;
+	}
+
 	/* Request the bounce before changing mappings or claiming a tile. */
 	if (drm->ttm.move && old_reg &&
 	    ((old_reg->mem_type == TTM_PL_SYSTEM && bo->ttm &&
@@ -1188,9 +1199,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;
 
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
@@ -1227,7 +1235,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 		ret = -ENODEV;
 
 	if (ret) {
-		/* Fallback to software copy. */
+		/* Fallback to software copy, which requires the bo idle;
+		 * the wait above is skipped for moves from system memory.
+		 */
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (ret)
+			goto out;
 		ret = ttm_bo_move_memcpy(bo, ctx, new_reg);
 	}
 

-- 
2.56.1


