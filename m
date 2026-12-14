Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E219A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThW1+itQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DBD210E63A;
	Mon, 14 Dec 2026 03:34:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C74F10E711;
 Mon, 14 Dec 2026 03:34:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AAE8461256;
 Mon, 14 Dec 2026 03:34:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797219278;
 b=m34itL5XVlB27FRYvqHcilQFLP1tK/mdDK7MWMh8cyx+8XfY5/hkvwA7tZ81TEAk6LJc
 oRFmsQ0Skd+rppE3kb7DKuNvcINKQCnt9u5lGF++fyNZaKC/qyYFCa1Z7s2I4lVRAxk+P
 iSQ/SbWJNkxwfMV8/Vek7JQvt7y9ITS5N6/20Ko/I+Iri/UV2L1Yxlg/hqdisEYQSBumL
 mqemT5xaLBQ4pJjx1DgzBPnU24VlAXOa456tqR9bJPg2DQFWiKQH/X3oHiHkCc58K4es2
 HKEuTpPeFWRVN+wTl33KciB3jntfYXg1aTkBxfznH2l1h+rxBiMWsioeCKaOzW7Q0tg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797219278;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=EBN1faYgNZbkFrskXVkgdcZbbLoPdWDLC/HXloEXVD4=;
 b=vn2vZKJ8JkJstnVsNBlMHcj322s8jTc5o9PBRjek78rX3Uji2NVcr3/TKQDl8NetJaWB
 mKCiWtVk13hMLjRbsXvHJwO+DW9AIu234Zb0BmkTIn+Y5fxFGkT2PRSyGqLxztcQpg4sT
 BKAu7S1r/1V+tX8n57wY45vrBR3q2HHwe5wb+Bf1gwVQ2vkTePzELtkFuFeO11/9M9MGI
 p75EfOFLLUiv0rN1r6Doo0mrzM4vLwnd+0qGlv+pXu7iU7LZLXLkI56sOP16Tf9nuSLFP
 EX71mgPREu2xRrw/NMWFPODgx+ldLzc67lFTDXNXHcOgYAYYO8YTKHNbG2+oKl60Fhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 02A521F01568;
 Mon, 14 Dec 2026 03:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797219278;
 bh=EBN1faYgNZbkFrskXVkgdcZbbLoPdWDLC/HXloEXVD4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ThW1+itQNN5cAOM4mEWrVy6aJ9hMSfPKJ2NufhDKwroMYQNkWavvAEHpUkgKWxUuU
 WAfHiXXpzA1XtDJxTgus4RKzc1ypiPZroWSn9itJV2L8KJNYfIX+r3iZuWDCQMVT2G
 c5SHOr8lkAU1YlESEemT/vEP/aaeK7Ez70mSMSrbakAOIfrs1tUmsiVD4TkHtxRKWt
 F+Ns7otq+HHjGut/0HDlZ6COCcjtpjwABta1d29x0JPrncOBk+zN/q4QvukxV1J8+Q
 6TBwx2XMFD/h/6+1fpsY4JPUgjkE94uXtQACcHpg0P26YjNHxALqKzng8q4VS5y23U
 GQKOpbSgOq4+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 83434538F1;
 Mon, 14 Dec 2026 03:34:36 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 14 Dec 2026 13:34:28 +1000
Subject: [PATCH v3 2/2] drm/nouveau: don't wait for buffer idle on every move
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-nouveau-bo-wait-v3-2-39e8b98f0272@redhat.com>
References: <20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com>
In-Reply-To: <20261214-nouveau-bo-wait-v3-0-39e8b98f0272@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2272; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=n44+svs7lMpFJJWzLtCo8smvgYMjz8QVGs0RW+dl7lE=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrH2PLJPz3nWKc2A8saGx/G0lHp2sB7wi2WDqnT
 8MXbOQ7lGGJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCax9jywAKCRAMdPNZecSG
 vmc4D/4iFcN4VXsSVOXxVzcv3chq5s1BUMfNZw6bL4ovGUtrjbqh2QIkF7mRZegPhk/+pk54+i4
 SBwxakK/Dj9B4Gvx5M3ZORne9Tup7GTc2cE+4k9nU7IyPfRJhtq+q0+UrhTPvOKsbuGezPpCfxq
 /rUh7SOATU4Fa20QytJKpN69apaOGrBqLSaIjI8brmtYxbUPQ9wjuCGGt41TBUax0J2hLgxa54O
 Z17aXkWttiTeHdVjkAMQIxNFdVQgIpB/4ZoZFnUJbM0u6bso5qoMHlDpB/sPPXONQHVixCzbMdA
 AhKaXpRlrgT5+/EfSbbaz9gbqYAwIrVZur5VJcfEKHLTJg3u3yy/l+ACVcH5/cRy95dIhiC6U2O
 Y2igTSyNHXNfA8DJqAt9VQ5LQOg+zvX/SN+NwAZGFJ1TJRCjM+xrCWbv9fi8ewxOtLYDmcMn6Ml
 HO29lsgflsNn+v4OwrAII4LaBArXjbDPPipXi7SVO62ooVANYFX4CAkWrjNBAWgKMOFMkIeQurg
 VpE4B/tSoq8CSZMKIMBOJblucyitKp2lGTaF6JwVRnnMFtYR/Unus16+EUVtYxLZ/s4Jbj1+t5M
 BUdWDoxNP3pRKYQEpUHgxdXF4sLltgXWlcSHXUVGNIKpmuQtkAv4OdYZYPoEra33q6lUPwOylzk
 woagSjB2u1CGNKA==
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_bo.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
index e34c7ad1d629..11f197c655ed 100644
--- a/drivers/gpu/drm/nouveau/nouveau_bo.c
+++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
@@ -1161,6 +1161,17 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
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
 	if (new_reg->mem_type == TTM_PL_TT) {
 		ret = nouveau_ttm_tt_bind(bo->bdev, bo->ttm, new_reg);
 		if (ret)
@@ -1169,9 +1180,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
 
 	drm_gpuvm_bo_gem_evict(obj, evict);
 	nouveau_bo_move_ntfy(bo, new_reg);
-	ret = ttm_bo_wait_ctx(bo, ctx);
-	if (ret)
-		goto out_ntfy;
 
 	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
 		ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
@@ -1218,7 +1226,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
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


