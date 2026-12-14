Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85C4606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FRajC8Qq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1778A10E0EC;
	Mon, 14 Dec 2026 22:38:14 +0000 (UTC)
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com
 [209.85.214.225])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2465C10E0EC
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:38:08 +0000 (UTC)
Received: by mail-pl1-f225.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so1230925ad.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797287888; x=1797892688;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uLxkOshCPXPcyaAbBZF+QXOsaqBu0HPT1dFxYOG9Zr8=;
 b=zbHYSN9viyOT8THzKzGaIFEiPS0RmnzQC3Q4dsJU0+LDNMGxcwCA6e3HKdUmL650BT
 4Z6v+o4H09OahE3fulyOSYHZcV7fUOc8oR5OQ1oNC64Ee2FUhev5EsPQCU+hxsM/Cvc0
 AzUSI4OoM/n2zzYhhY/xM8Ys+2BMjZH4bI1ofPpf3PXMdFONHK+cAp1AvvhkdH9L7at/
 m6HkzUNB4FrhW/x3ZkcUC2Z6Dj4OZWXk8AiSC3eyZowudOyCCJQZmJwfx1rSRNz78b88
 rqeBJLouWmdhUKB6/diHVfjIRzWkHLpvSUftMKdFP8DPfwD/t2Xw3zngN4sJUbwi+esC
 9HcQ==
X-Gm-Message-State: AB4q+uERrntdP1exNWqMdS/Rz6axFBPrtAMV0oNnTcgoh2DezLkKd6ak
 srj4zWdJm9vmXHWcd6qKcucbuJc5wfhuTKBO1k8C31Syyvuv7stA8QhYEi+ZpNIZ0nwRnkpnGod
 tT5wdhWa4NsBbyWyroxKLpf7DnFsTpTPU32/ZESXiZ7A4gtTUowDBVQNaDB42Dy2HpBPgjbPdOh
 Kq4qR1huPyhmPU2jrq2nNnKrXTiIoFAtsJElInRv2ye/qcHeGp6XdPkj3OSSx4HLKgv0xgQT2kd
 +1mBffE1CxF3xt5B+Id
X-Gm-Gg: AZFdTZeZceb2D/gX0nxV3tjDzyit7lNcJLUGB5AJ7JQz+645YYkLDtmdWtEsO0jxtZQ
 IBMeAv3YTvjRjIm6YB9Q7G/XHlOSvrD4ELAy9Rf2oRVm5Njx5anRJPcJHVFlXOpHv/ll2ZOjWOB
 vOjvK6K+fRIVwjNutro3x8njiasTpIAX2TQ0dRwRXDo//OEHVcmp2m7ulzUl+fcU6Zjc4JEnLIT
 WE1+PL8xuk0k0ELE7akIEOyqzTU+/0Rh76EdBjI8UgCerjlNSqoGuAopF5eq2T8Ubs078Mz5R5K
 rvfi7EFzKHDNVMfo3KbOMTsSnrQrEFz7OucCCfCH459qqIGT7jUOmGCzJIuWl3oMU9Z7D8XgfFQ
 Pvo02aoEUQhTcS0d7IdBPh4pqWfTvkpu9YK57BiURUvX+MpGdTl1UsBliGPT2Rj6t9gN/jNHgIQ
 kDB/I4fPAahhylbyCxHDF/0LD9ObbCXQ==
X-Received: by 2002:a17:902:da85:b0:2f5:843:b4 with SMTP id
 d9443c01a7336-2f5084303d5mr911635ad.41.1797287887645; 
 Mon, 14 Dec 2026 14:38:07 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
 by smtp-relay.gmail.com with ESMTPS id
 d9443c01a7336-2f50853f4fesm26155ad.12.2026.12.14.14.38.07
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 14 Dec 2026 14:38:07 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-389f9f0bdaaso133441eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1797287886; x=1797892686;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uLxkOshCPXPcyaAbBZF+QXOsaqBu0HPT1dFxYOG9Zr8=;
 b=FRajC8QqIMBYzsqgrKG8IjB+KhGCYJq3xfZX0A16/CwIwH0Jp8hdx44EstlD41H1EF
 wZlCrmVAezuXxjGyZJBexzkVr2BxFqVFSFTOLc0Ho4RyMuggdRjaJFjbaVBZGvAywrY2
 v3Exy7grZMmm1ZeJq1HnUUilRFYCIYjgcnEa4=
X-Received: by 2002:a05:7300:be14:b0:386:8bd2:da2c with SMTP id
 5a478bee46e88-389fc7ffa3cmr8765969eec.2.1797287885620; 
 Mon, 14 Dec 2026 14:38:05 -0800 (PST)
X-Received: by 2002:a05:7300:be14:b0:386:8bd2:da2c with SMTP id
 5a478bee46e88-389fc7ffa3cmr8765932eec.2.1797287884842; 
 Mon, 14 Dec 2026 14:38:04 -0800 (PST)
Received: from vertex.localdomain ([192.19.144.250])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76d763csm35738882eec.16.2026.12.14.14.38.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 14:38:04 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: ian.forbes@broadcom.com, maaz.mombasawala@broadcom.com,
 Zack Rusin <zack.rusin@broadcom.com>,
 Zero Day Initiative <zdi-disclosures@trendmicro.com>, stable@kernel.org
Subject: [PATCH] drm/vmwgfx: Fix use-after-free of the DX query context
Date: Mon, 14 Dec 2026 17:37:58 -0500
Message-ID: <20261214223758.3104349-1-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a DX query MOB is moved to system memory, the driver uses its
context to read back the queries. Since context destruction doesn't
take the binding_mutex, the context can be freed while the driver
is still using it.

Take the binding_mutex when setting and clearing the query MOB's
context pointer, just as we already do when reading it. Make sure
we don't clear the pointer if another context has since bound the
same MOB.

Fixes: fd11a3c0bd39 ("drm/vmwgfx: Add DX query support. Various fixes.")
Reported-by: Zero Day Initiative <zdi-disclosures@trendmicro.com> # ZDI-CAN-33336
Cc: stable@kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_context.c | 45 +++++++++++++++----------
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c |  3 +-
 2 files changed, 29 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_context.c b/drivers/gpu/drm/vmwgfx/vmwgfx_context.c
index bd96f4d5e090..ed894c5c72b9 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_context.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_context.c
@@ -688,11 +688,27 @@ static void vmw_user_context_free(struct vmw_resource *res)
 {
 	struct vmw_user_context *ctx =
 	    container_of(res, struct vmw_user_context, res);
+	struct vmw_private *dev_priv = res->dev_priv;
+	struct vmw_bo *dx_query_mob;
 
 	if (ctx->cbs)
 		vmw_binding_state_free(ctx->cbs);
 
-	(void) vmw_context_bind_dx_query(res, NULL);
+	/*
+	 * vmw_query_move_notify() dereferences the query MOB's context
+	 * pointer under the binding_mutex, so clear it under that lock
+	 * before the context is freed. Another context may have bound the
+	 * same MOB since, so only clear it if it still points at this one.
+	 * Drop the MOB reference only after unlocking, because the final
+	 * put may take the cmdbuf_mutex.
+	 */
+	mutex_lock(&dev_priv->binding_mutex);
+	dx_query_mob = ctx->dx_query_mob;
+	ctx->dx_query_mob = NULL;
+	if (dx_query_mob && dx_query_mob->dx_query_ctx == res)
+		dx_query_mob->dx_query_ctx = NULL;
+	mutex_unlock(&dev_priv->binding_mutex);
+	vmw_bo_unreference(&dx_query_mob);
 
 	ttm_base_object_kfree(ctx, base);
 }
@@ -845,16 +861,19 @@ vmw_context_binding_state(struct vmw_resource *ctx)
 }
 
 /**
- * vmw_context_bind_dx_query -
- * Sets query MOB for the context.  If @mob is NULL, then this function will
- * remove the association between the MOB and the context.  This function
- * assumes the binding_mutex is held.
+ * vmw_context_bind_dx_query - Set the query MOB of a DX context
  *
  * @ctx_res: The context resource
- * @mob: a reference to the query MOB
+ * @mob: The query MOB
  *
- * Returns -EINVAL if a MOB has already been set and does not match the one
- * specified in the parameter.  0 otherwise.
+ * Makes @mob the query MOB of the context and points the MOB's dx_query_ctx
+ * at the context. The context holds a reference to its query MOB until the
+ * context is freed. The MOB's dx_query_ctx is not reference counted; it is
+ * cleared when the queries are read back or the context is freed. The caller
+ * must hold the binding_mutex.
+ *
+ * Return: -EINVAL if the context already has a different query MOB,
+ * 0 otherwise.
  */
 int vmw_context_bind_dx_query(struct vmw_resource *ctx_res,
 			      struct vmw_bo *mob)
@@ -862,16 +881,6 @@ int vmw_context_bind_dx_query(struct vmw_resource *ctx_res,
 	struct vmw_user_context *uctx =
 		container_of(ctx_res, struct vmw_user_context, res);
 
-	if (mob == NULL) {
-		if (uctx->dx_query_mob) {
-			uctx->dx_query_mob->dx_query_ctx = NULL;
-			vmw_bo_unreference(&uctx->dx_query_mob);
-			uctx->dx_query_mob = NULL;
-		}
-
-		return 0;
-	}
-
 	/* Can only have one MOB per context for queries */
 	if (uctx->dx_query_mob && uctx->dx_query_mob != mob)
 		return -EINVAL;
diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
index 435425f1adfa..40ce2d6d1a71 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
@@ -4430,6 +4430,8 @@ int vmw_execbuf_process(struct drm_file *file_priv,
 						sw_context);
 		header = NULL;
 	}
+	if (!ret)
+		vmw_bind_dx_query_mob(sw_context);
 	mutex_unlock(&dev_priv->binding_mutex);
 	if (ret)
 		goto out_err;
@@ -4446,7 +4448,6 @@ int vmw_execbuf_process(struct drm_file *file_priv,
 		VMW_DEBUG_USER("Fence submission error. Syncing.\n");
 
 	vmw_execbuf_bindings_commit(sw_context, false);
-	vmw_bind_dx_query_mob(sw_context);
 	vmw_validation_res_unreserve(&val_ctx, false);
 
 	vmw_validation_bo_fence(sw_context->ctx, fence);
-- 
2.53.0

