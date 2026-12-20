Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262CB606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 10:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=emx0KQdr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5930A10E149;
	Sun, 20 Dec 2026 10:50:33 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8BAF10E226
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 10:50:26 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38a4f95370bso390843eec.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 02:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797763826; x=1798368626; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xGrx5h01jPcszQrWqp4s2WTY1d4GXjmdw6cxG/C6K7E=;
 b=emx0KQdryRJzE1sFTr+ZfUqG28QR2vgb16GzqmsCQ3dL67+IGpcsSzFl+M46iRs4pw
 gJAIvxU9DGuMEpHbC8erNbU9YWUMXmJ2kvA5CRozi4lNAm7USm9GFmrcPmWw30wq2ktX
 IC6Hd432dI3CBuiIZUa8yBPYX1spONWQ5PZSFm5c6qKyXzUVuIJQAC7cBJi+ovmXrTtn
 AdOu68bJ24KjwJQD8qdc2N/F4NSeESH+YlR8J5loURIM9OgpQyd15BPvjx0i+BcC70B5
 1GRGB6fP5Gn7Woc5UZjdkbJKGF/53aQE8xCtQqCxE4UYaVRtWwwxqBmzb5QcfmeFYQTm
 fzdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797763826; x=1798368626;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xGrx5h01jPcszQrWqp4s2WTY1d4GXjmdw6cxG/C6K7E=;
 b=wG9b729lYjAwRBK3qpZISi/qvjtvPhELq4YC5Vu1MSvNYA0sLJTrsO9vBUAHjB5hDf
 beaMN2sUWMk8O+4wA+VQXLQV0n6cClYc/B5S8kqWbRz2W+IX9V0B0D3WUsMKaVvHBkJ5
 txYgP/pKBr9GUbJ1P7/8dbShYUjlnMlLJscAybeNNQYHN/XYkXotizJCggqYd0SvUzDM
 U8oYP8IqfcGRaUVoLIpsTNWcBstNp6xxdLlNN2Sh6jNbFal/2w0JxtUflf6XF208BuD+
 LVRRlh0NPvfC0+xa6ZAEC/4jbemJVQEvHo9xY8/ZpzEFp+9s9qTFdS4eUdji2ibHLU4B
 Xg7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE6espoftkdFscLu+yeoa0y4XTEADPRUPL1ytJI5A7e7h6vBm+QvKzPQn3T23+f0YDGUlreniaFrIU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGb4TGHz1bGYQhaJCwbjz6K7hgdPZ1IArL1RR2yWBHV8Kp6/ljL
 oEYs4mGUwpQ62sGD9X+vVSMQFeqLlAnq8kNbVjVZzMZ8g84jJ4ltB3kE
X-Gm-Gg: AZFdTZeb/nj6DvYgpI7asRLOeydDlJQ3NXe/ySpxNZtF5uixJs0YBKB7mXSo7oXh3N1
 ZwZG9dOVw3PufXni6buHAzjTYEQkvLnvwaxzncZz9JcK0ockdFCFLKv5IgkfnGLG3VJ6rFN0BEy
 K0dye+Y1IpuQTXWOGE0dx4CGquqJUyTN4pVI313tTVtpp6xjvVFUeOanFOg+y4aAp7QsA9beHqw
 biUMwVaJ6uDGD+2KIMm+EeyHGdmC9q6aYrwqlhd6b2w6LjmYoAblrCPL4zIvhJVVVbsmW2plB8F
 EteV57U0w8v4VWNAjbIJ8HTK2Eckyl4HZ4zeqlgFAhfl1cHs998BkCsU4CZeFgnRdGxzb3MElb2
 rKYFklOQCsJQu7ZgOyTRipxBh+6vhIZufQlrsPfh3jBSIYPuUv10tnAjBxpJP4FY6Tp8u39/LG3
 JKOpDRkOqOsHxSxXgLxhW4FcFB5w0EZedOkbqc6DR/Fldx6oPiXBDUoqUPJeraUok0Sv0WPwFpa
 RsjTj7XzHZh5t1X2M7O6NCQOyIcmfUijTR1cnsvJOM5nR1CH/C5UrVdgS78Nt1UzDPxbkIny1dR
 h1Eprg7PzgHI33kroLJeZYIHj9Q5XEmy6hY1UTuo9MeMxg==
X-Received: by 2002:a05:701a:6999:20b0:1b6:2f33:5324 with SMTP id
 a92af1059eb24-1c1444e4a6amr5329608c88.0.1797763825545; 
 Sun, 20 Dec 2026 02:50:25 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3c46ccsm13889149eec.28.2026.12.20.02.50.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 02:50:25 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/lima: serialize heap buffer expansion with bo->lock
Date: Sun, 20 Dec 2026 18:50:10 +0800
Message-ID: <20261220105010.1509884-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lima_heap_alloc() replaces bo->base.sgt and updates bo->heap_size
without holding bo->lock, while lima_vm_bo_add() and lima_vm_bo_del()
on another VM sharing the heap BO (e.g. via PRIME import) use them
under bo->lock. This can result in a scatterlist use-after-free, a NULL
pointer dereference, or stale GPU MMU mappings.

Hold bo->lock across the sgt replacement, the GPU VM mapping and the
heap_size update, and make lima_vm_map_bo() expect it to be held. Also
make lima_vm_bo_add() fail if a previous expansion left bo->base.sgt
NULL.

Fixes: 6aebc51d7aef ("drm/lima: support heap buffer creation")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v2:
- Resend after v1 was not received by the maintainer.
- Keep lima_vm_map_bo() name instead of renaming to lima_vm_map_bo_locked(),
  since it has a single caller and asserts bo->lock via lockdep.

Note: separately, if a shared heap BO grows across a block-table
boundary in one VM, lima_vm_bo_del() on another VM can dereference a
NULL vm->bts[pbe].cpu. I'll send a follow-up once you indicate a
preferred approach (guard bts[pbe].cpu, track per-VM mapped size, or
disallow sharing heap BOs).

 drivers/gpu/drm/lima/lima_gem.c |  3 +++
 drivers/gpu/drm/lima/lima_vm.c  | 17 ++++++++---------
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_gem.c
index 97e1dc541..7c075a773 100644
--- a/drivers/gpu/drm/lima/lima_gem.c
+++ b/drivers/gpu/drm/lima/lima_gem.c
@@ -69,6 +69,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	if (ret)
 		return ret;
 
+	mutex_lock(&bo->lock);
 	if (bo->base.sgt) {
 		dma_unmap_sgtable(dev, bo->base.sgt, DMA_BIDIRECTIONAL, 0);
 		sg_free_table(bo->base.sgt);
@@ -93,6 +94,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	}
 
 	bo->heap_size = new_size;
+	mutex_unlock(&bo->lock);
 	return 0;
 
 err_out2:
@@ -101,6 +103,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm *vm)
 	kfree(bo->base.sgt);
 	bo->base.sgt = NULL;
 err_out0:
+	mutex_unlock(&bo->lock);
 	sg_free_table(&sgt);
 	return ret;
 }
diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_vm.c
index c1b75b15c..fe904f9fd 100644
--- a/drivers/gpu/drm/lima/lima_vm.c
+++ b/drivers/gpu/drm/lima/lima_vm.c
@@ -109,6 +109,11 @@ int lima_vm_bo_add(struct lima_vm *vm, struct lima_bo *bo, bool create)
 		return -ENOENT;
 	}
 
+	if (!bo->base.sgt) {
+		err = -ENOMEM;
+		goto err_out0;
+	}
+
 	bo_va = kzalloc_obj(*bo_va);
 	if (!bo_va) {
 		err = -ENOMEM;
@@ -287,13 +292,11 @@ int lima_vm_map_bo(struct lima_vm *vm, struct lima_bo *bo, int pageoff)
 	int offset = 0, err;
 	u32 base;
 
-	mutex_lock(&bo->lock);
+	lockdep_assert_held(&bo->lock);
 
 	bo_va = lima_vm_bo_find(vm, bo);
-	if (!bo_va) {
-		err = -ENOENT;
-		goto err_out0;
-	}
+	if (!bo_va)
+		return -ENOENT;
 
 	mutex_lock(&vm->lock);
 
@@ -308,15 +311,11 @@ int lima_vm_map_bo(struct lima_vm *vm, struct lima_bo *bo, int pageoff)
 	}
 
 	mutex_unlock(&vm->lock);
-
-	mutex_unlock(&bo->lock);
 	return 0;
 
 err_out1:
 	if (offset)
 		lima_vm_unmap_range(vm, base, base + offset - 1);
 	mutex_unlock(&vm->lock);
-err_out0:
-	mutex_unlock(&bo->lock);
 	return err;
 }
-- 
2.56.1
