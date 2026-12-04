Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD40606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BzrBPyUU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F125210E556;
	Fri,  4 Dec 2026 03:40:25 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19DD010E09B
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 03:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=oc
 Nr7uUpGQhd6nl9lvrbNX88MxZUTSQwtYI91sgE7As=; b=BzrBPyUUaG19d6NwDH
 xFyF124cPdSdbtPZpEsovrLazenhNEOkgzt4XQz/0+9Bk2naTGsX8vqaCP9k1Ssk
 go/WjALvTkceTSEB4uDIce73cgkXJq/hBD1Ae5jo1wjiRPfnHUasg9YlqgrB63Hh
 eHWdSO3m+hdFpyrRqNz5JgvoU=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wD3_5YFNhJroFvJMQ--.18982S2; 
 Fri, 04 Dec 2026 11:39:51 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: zack.rusin@broadcom.com, bcm-kernel-feedback-list@broadcom.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, airlied@gmail.com,
 tzimmermann@suse.de, simona@ffwll.ch, syeh@vmware.com,
 thellstrom@vmware.com, charmainel@vmware.com
Cc: dri-devel@lists.freedesktop.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] drm/vmwgfx: Fix error handling in vmw_gb_context_init()
Date: Fri,  4 Dec 2026 11:39:48 +0800
Message-Id: <20261204033948.1404082-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3_5YFNhJroFvJMQ--.18982S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF43AF4UWF43Wr1xXF43KFg_yoW8Wr4rpr
 W3Ga40y34rXF47tF92ya1qq3W3Ga1kWFySkF97Awnruw1ak34qgay5JrWY9FnruFZ7JF45
 Jr4Dtw47Aw40yrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEXo2UUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gftXGsSNgcuywAA31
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The memory allocated by vmw_cmdbuf_res_man_create() is not
released on error path, causing a potential leak. Furthermore,
the failed allocations leave error pointers, which the cleanup
functions may treat as valid pointers.

Call vmw_cmdbuf_res_man_destroy() on error paths and clear the
error pointers.

Fixes: d80efd5cb3de ("drm/vmwgfx: Initial DX support")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_context.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_context.c b/drivers/gpu/drm/vmwgfx/vmwgfx_context.c
index bd96f4d5e090..525bba8bcc5d 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_context.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_context.c
@@ -207,7 +207,8 @@ static int vmw_gb_context_init(struct vmw_private *dev_priv,
 	uctx->cbs = vmw_binding_state_alloc(dev_priv);
 	if (IS_ERR(uctx->cbs)) {
 		ret = PTR_ERR(uctx->cbs);
-		goto out_err;
+		uctx->cbs = NULL;
+		goto out_man;
 	}
 
 	spin_lock_init(&uctx->cotable_lock);
@@ -220,6 +221,7 @@ static int vmw_gb_context_init(struct vmw_private *dev_priv,
 							      &uctx->res, i);
 			if (IS_ERR(uctx->cotables[i])) {
 				ret = PTR_ERR(uctx->cotables[i]);
+				uctx->cotables[i] = NULL;
 				goto out_cotables;
 			}
 		}
@@ -230,6 +232,8 @@ static int vmw_gb_context_init(struct vmw_private *dev_priv,
 
 out_cotables:
 	vmw_context_cotables_unref(dev_priv, uctx);
+out_man:
+	vmw_cmdbuf_res_man_destroy(uctx->man);
 out_err:
 	if (res_free)
 		res_free(res);
-- 
2.25.1

