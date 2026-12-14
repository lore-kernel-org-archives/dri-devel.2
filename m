Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D88606A321
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HYtaTjyj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 422CE10E140;
	Mon, 14 Dec 2026 22:18:18 +0000 (UTC)
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com
 [209.85.210.227])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2DE910EC0F
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:18:11 +0000 (UTC)
Received: by mail-pf1-f227.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so61077b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:18:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797286691; x=1797891491;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pPjoZ6srjKwslqjwCUnf+MOjabXXX12yqLN6a1mUSLA=;
 b=KrUZOC5oaWTrUTaeUnlECmxVXaaTfYx59ODAxmCS3/tnTQwdW9oFrQUtlmLjtGtZM5
 q1Aez81Y5IER9XxxLR2r6G2b8z7QQkkPWTpk/LJJRuYBGYZZTIPHBjXOaf0six2tlf/L
 BuPyxELA0HScyXQ6954Q7Ec75cX9IAB7ZVD9LStaDfJbXvLQfKBsbMNNjPrJXF8N0I83
 Qlvt4FcFe62tVfgJBal05u4H0cLbl1E9UVcbJT53QZBp/oL0w7KHxEpTVnAb/x0Yqdfw
 W53FlNnvgOP4wrBDberVLziyVVNv3+no4slSQX0luGzj7/T396BQrO663nV5S2YA0tCO
 x8Sw==
X-Gm-Message-State: AB4q+uEF061hMEdZ458XqWCNcJ35e+W2taFbGpc76VxP2ig9MSDADfn1
 36J4HYqs3xwUcKoxL5tYDN2u5Lv53SXipVnkbx6CrnzbpU0KjTDsXCLjNWwwZVEXXnVqQNJ29K8
 wEwt7fZzn1+LSxZ1puqwalaUI8+uKBpcVsR22QlLhFYBo/vHRtp4DWS/+i/YxOBv7L7aE/cxC7l
 ZMHqJcSBd2ypn67UAYPPe1L9b1lVguz+dtVOt1+gL0x6cBSRRnE+v17EgQStM+HWwqnPLuWSL1g
 DGX/5uLFZRR3UEiaQhV
X-Gm-Gg: AZFdTZeoUwUXmjlhAUARnvCpuvYr1cQMHeQPCzIEXNge0dxVrC/Je8PwxAHIXXaTfhX
 wp2xGjmcfdPghpSOidEBaHlaHFsKDDu9Y+INQSSSdPSSidpO7VOMvaccSz75Xcw0HfO4tPSNysg
 HiAkuLsK7SLxjmpahFwKG/GvN3axnI7LyXeu2uAL8znYFfHGSw0Hg0xqnPdrMoklwJV+O4AhDnJ
 M64NncOXoaKHfFl8cNMU6AYtiIss0JbzGIxwEVrE4S2MaGD93id9eD8N1hFy0YrkAwqU+Qra8ua
 u4SzR7cEirUIPx0ozbBwEsyEfW5YUTlJZ/wr5AWOKDv9Zr2n5/q/ROSp+sQ+30EQ6cdXT7KkbZ8
 v6io+ViSfA/W89MUUqZN51BkAEZwnuobHeaCK5+6zJiSri0r/3HI9gFMZU0sf99Ao9oVEK85q/H
 ylQAkcuBszeqbPqZm4h9QRKCe92FGXDQ==
X-Received: by 2002:a17:90b:5547:b0:3b5:c654:bd84 with SMTP id
 98e67ed59e1d1-3b8ea02603bmr5903860a91.60.1797286691242; 
 Mon, 14 Dec 2026 14:18:11 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b92b4de545sm472420a91.0.2026.12.14.14.18.10
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
 Mon, 14 Dec 2026 14:18:11 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-53639e47be2so431001cf.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1797286690; x=1797891490;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pPjoZ6srjKwslqjwCUnf+MOjabXXX12yqLN6a1mUSLA=;
 b=HYtaTjyjkwO6L+zSY+9Z/0a/N6r/juQAtVVs5uCtRLemj428MV5XESgOu70IsKJSKn
 YMuBxiDtB01yxjtccNZ3sd761HoiLaLRmb1qOinQgmRagoqRtGk1HMrbGvzdV4kMumAr
 GXM0qge5XZJ36a+RFfg/h11BhT/+8dEcKnACE=
X-Received: by 2002:a05:622a:34e:b0:55c:7769:9a0a with SMTP id
 d75a77b69052e-55eab4cd40cmr142944521cf.5.1797286689841; 
 Mon, 14 Dec 2026 14:18:09 -0800 (PST)
X-Received: by 2002:a05:622a:34e:b0:55c:7769:9a0a with SMTP id
 d75a77b69052e-55eab4cd40cmr142944151cf.5.1797286689248; 
 Mon, 14 Dec 2026 14:18:09 -0800 (PST)
Received: from vertex.localdomain
 (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92423476b89sm2281406d6.3.2026.12.14.14.18.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 14:18:08 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: ian.forbes@broadcom.com, maaz.mombasawala@broadcom.com,
 Zack Rusin <zack.rusin@broadcom.com>,
 Zero Day Initiative <zdi-disclosures@trendmicro.com>, stable@kernel.org
Subject: [PATCH] drm/vmwgfx: Fix use-after-free of the DX query context
Date: Mon, 14 Dec 2026 17:18:01 -0500
Message-ID: <20261214221801.2890169-1-zack.rusin@broadcom.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

