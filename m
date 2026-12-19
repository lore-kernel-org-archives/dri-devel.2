Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46938606A680
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rmlet1sY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A493210E227;
	Sun, 20 Dec 2026 11:04:05 +0000 (UTC)
X-Greylist: delayed 59564 seconds by postgrey-1.36 at gabe;
 Sat, 19 Dec 2026 04:17:34 UTC
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9F5010E165
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 04:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Cj
 ANRk4YzKINTbQKV0ZFZB0U46dStMBwJdJ6uD82mB4=; b=Rmlet1sYIhAlz1isZy
 1RAl/Y1q46HMQUXkT5rXblBERgvDb9xndyw0UaW8Bza1MAtzFjzb/YU6rTd8FAcl
 y0Bpp3o8B3HR0sX7+tZ0+WFRb96UrZyNNqPWeVL98MCKGq9ZoSSsycmhdGYLDyQr
 h362xb0jVpc6GN2oJm3STEERs=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
 by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id
 _____wD33wRMBSZrQqw0Qw--.21548S2; 
 Sat, 19 Dec 2026 12:17:19 +0800 (CST)
From: Ziyue Luo <yyymoon3@163.com>
To: mamin506@gmail.com, lizhi.hou@amd.com, ogabbay@kernel.org, kees@kernel.org
Cc: gustavoars@kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
 Ziyue Luo <yyymoon3@163.com>, stable@vger.kernel.org
Subject: [PATCH v2] accel/amdxdna: Fix GEM lookup use-after-free in
 aie2_config_cu()
Date: Sat, 19 Dec 2026 12:16:44 +0800
Message-ID: <20261219041644.2148-1-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD33wRMBSZrQqw0Qw--.21548S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3XFW7Jryrtw4UJrW5urWfXwb_yoW3XrWrpF
 srAry3GrZ8Xa47WF4jqw1kuF4ayFyfK345WwnxXw4a9FyUuFyUury5JryfJFWUKas7ArnF
 yrZ5KFy5WFyqyFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRijjhUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC9Q+42msmBU+EWgAA3B
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aie2_hwctx_cu_config() saves the raw userspace CU configuration
(containing GEM handles cu->cu_bo) in hwctx->cus. Later, aie2_config_cu()
resolves each handle via drm_gem_object_lookup(hwctx->client->filp,
cu->cu_bo).

While the initial call from aie2_hwctx_cu_config() runs synchronously
inside DRM_IOCTL_AMDXDNA_CONFIG_HWCTX, aie2_config_cu() is also invoked
asynchronously via aie2_hwctx_restart() from the DRM scheduler timeout
worker (aie2_sched_job_timedout()) and from device resume
(aie2_hw_resume() -> aie2_hwctx_resume()), both while holding
xdna->dev_lock.

When userspace closes the DRM file concurrently, drm_file_free() calls
drm_gem_release() before dev->driver->postclose (amdxdna_drm_close()).
drm_gem_release() walks file->object_idr, drops GEM references, and
calls idr_destroy(&file->object_idr) without holding file->table_lock,
and amdxdna_drm_close() then blocks waiting for xdna->dev_lock. As a
result, aie2_config_cu() can call drm_gem_object_lookup() on a
client->filp whose object_idr is concurrently being destroyed or has
already been destroyed, causing a use-after-free.

Validate the CU configuration and resolve each CU BO's device address
synchronously in aie2_hwctx_cu_config() using amdxdna_gem_get_obj(),
store only the resolved device addresses and CU functions in an internal
struct amdxdna_hwctx_cus, and use them directly in aie2_config_cu()
without accessing client->filp.

Fixes: aac243092b70 ("accel/amdxdna: Add command execution")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
v2:
- Move the MAX_NUM_CUS check before struct_size() in aie2_hwctx_cu_config()
  and remove the now-redundant MAX_NUM_CUS check in aie2_config_cu().
  (Lizhi Hou)

Note: This issue was identified during an AI-assisted static code audit.
The full call chains and preconditions (including drm_file_free() calling
drm_gem_release() without file->table_lock before postclose,
amdxdna_drm_close() blocking on xdna->dev_lock held by
aie2_sched_job_timedout() and aie2_hw_resume(), and AMDXDNA_BO_DEV
backing heaps remaining held by client->dev_heap_xa until after
amdxdna_hwctx_remove_all()) were manually traced and verified against
drm-misc-fixes and drm-misc-next. Compile-tested on x86_64 with W=1 and
checked with Sparse (C=2); no hardware runtime testing was performed.

 drivers/accel/amdxdna/aie2_ctx.c     | 42 ++++++++++++++++++++++++----
 drivers/accel/amdxdna/aie2_message.c | 34 ++++------------------
 drivers/accel/amdxdna/amdxdna_ctx.h  | 12 +++++++-
 3 files changed, 52 insertions(+), 36 deletions(-)

diff --git a/drivers/accel/amdxdna/aie2_ctx.c b/drivers/accel/amdxdna/aie2_ctx.c
index 9c6b7353c..84bf9bff9 100644
--- a/drivers/accel/amdxdna/aie2_ctx.c
+++ b/drivers/accel/amdxdna/aie2_ctx.c
@@ -931,7 +931,8 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx *hwctx, void *buf, u32 size
 {
 	struct amdxdna_hwctx_param_config_cu *config = buf;
 	struct amdxdna_dev *xdna = hwctx->client->xdna;
-	u32 total_size;
+	struct amdxdna_hwctx_cus *cus;
+	u32 total_size, i;
 	int ret;
 
 	XDNA_DBG(xdna, "Config %d CU to %s", config->num_cus, hwctx->name);
@@ -948,19 +949,47 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx *hwctx, void *buf, u32 size
 		return -EINVAL;
 	}
 
+	if (config->num_cus > MAX_NUM_CUS) {
+		XDNA_DBG(xdna, "Exceed maximum CU %d", MAX_NUM_CUS);
+		return -EINVAL;
+	}
+
 	total_size = struct_size(config, cu_configs, config->num_cus);
 	if (total_size > size) {
 		XDNA_ERR(xdna, "CU config larger than size");
 		return -EINVAL;
 	}
 
-	hwctx->cus = kmemdup(config, total_size, GFP_KERNEL);
-	if (!hwctx->cus)
+	cus = kzalloc_flex(*cus, cfgs, config->num_cus);
+	if (!cus)
 		return -ENOMEM;
 
+	cus->num_cus = config->num_cus;
+	for (i = 0; i < config->num_cus; i++) {
+		struct amdxdna_cu_config *cu = &config->cu_configs[i];
+		struct amdxdna_gem_obj *abo;
+
+		if (XDNA_MBZ_DBG(xdna, cu->pad, sizeof(cu->pad))) {
+			ret = -EINVAL;
+			goto free_cus;
+		}
+
+		abo = amdxdna_gem_get_obj(hwctx->client, cu->cu_bo, AMDXDNA_BO_DEV);
+		if (!abo) {
+			XDNA_DBG(xdna, "Invalid CU BO handle %d", cu->cu_bo);
+			ret = -EINVAL;
+			goto free_cus;
+		}
+
+		cus->cfgs[i].dev_addr = amdxdna_gem_dev_addr(abo);
+		cus->cfgs[i].func = cu->cu_func;
+		amdxdna_gem_put_obj(abo);
+	}
+
+	hwctx->cus = cus;
 	ret = amdxdna_pm_resume_get(xdna);
 	if (ret)
-		goto free_cus;
+		goto clear_cus;
 
 	ret = aie2_config_cu(hwctx, aie2_config_cu_resp_handler);
 	if (ret) {
@@ -974,9 +1003,10 @@ static int aie2_hwctx_cu_config(struct amdxdna_hwctx *hwctx, void *buf, u32 size
 
 pm_suspend_put:
 	amdxdna_pm_suspend_put(xdna);
-free_cus:
-	kfree(hwctx->cus);
+clear_cus:
 	hwctx->cus = NULL;
+free_cus:
+	kfree(cus);
 	return ret;
 }
 
diff --git a/drivers/accel/amdxdna/aie2_message.c b/drivers/accel/amdxdna/aie2_message.c
index 56b919b35..5dc2140d6 100644
--- a/drivers/accel/amdxdna/aie2_message.c
+++ b/drivers/accel/amdxdna/aie2_message.c
@@ -498,9 +498,7 @@ int aie2_config_cu(struct amdxdna_hwctx *hwctx,
 	u32 shift = xdna->dev_info->dev_mem_buf_shift;
 	struct config_cu_req req = { 0 };
 	struct xdna_mailbox_msg msg;
-	struct drm_gem_object *gobj;
-	struct amdxdna_gem_obj *abo;
-	int i;
+	u32 i;
 
 	if (!chann)
 		return -ENODEV;
@@ -508,36 +506,14 @@ int aie2_config_cu(struct amdxdna_hwctx *hwctx,
 	if (!hwctx->cus)
 		return 0;
 
-	if (hwctx->cus->num_cus > MAX_NUM_CUS) {
-		XDNA_DBG(xdna, "Exceed maximum CU %d", MAX_NUM_CUS);
-		return -EINVAL;
-	}
-
 	for (i = 0; i < hwctx->cus->num_cus; i++) {
-		struct amdxdna_cu_config *cu = &hwctx->cus->cu_configs[i];
-
-		if (XDNA_MBZ_DBG(xdna, cu->pad, sizeof(cu->pad)))
-			return -EINVAL;
-
-		gobj = drm_gem_object_lookup(hwctx->client->filp, cu->cu_bo);
-		if (!gobj) {
-			XDNA_ERR(xdna, "Lookup GEM object failed");
-			return -EINVAL;
-		}
-		abo = to_xdna_obj(gobj);
-
-		if (abo->type != AMDXDNA_BO_DEV) {
-			drm_gem_object_put(gobj);
-			XDNA_ERR(xdna, "Invalid BO type");
-			return -EINVAL;
-		}
+		struct amdxdna_cu_cfg *cu = &hwctx->cus->cfgs[i];
 
 		req.cfgs[i] = FIELD_PREP(AIE2_MSG_CFG_CU_PDI_ADDR,
-					 amdxdna_gem_dev_addr(abo) >> shift);
-		req.cfgs[i] |= FIELD_PREP(AIE2_MSG_CFG_CU_FUNC, cu->cu_func);
+					 cu->dev_addr >> shift);
+		req.cfgs[i] |= FIELD_PREP(AIE2_MSG_CFG_CU_FUNC, cu->func);
 		XDNA_DBG(xdna, "CU %d full addr 0x%llx, cfg 0x%x", i,
-			 amdxdna_gem_dev_addr(abo), req.cfgs[i]);
-		drm_gem_object_put(gobj);
+			 cu->dev_addr, req.cfgs[i]);
 	}
 	req.num_cus = hwctx->cus->num_cus;
 
diff --git a/drivers/accel/amdxdna/amdxdna_ctx.h b/drivers/accel/amdxdna/amdxdna_ctx.h
index 6e78bab8a..0ae1d9693 100644
--- a/drivers/accel/amdxdna/amdxdna_ctx.h
+++ b/drivers/accel/amdxdna/amdxdna_ctx.h
@@ -92,6 +92,16 @@ struct amdxdna_cmd {
 
 #define INVALID_CU_IDX		(~0U)
 
+struct amdxdna_cu_cfg {
+	u64				dev_addr;
+	u8				func;
+};
+
+struct amdxdna_hwctx_cus {
+	u32				num_cus;
+	struct amdxdna_cu_cfg		cfgs[] __counted_by(num_cus);
+};
+
 struct amdxdna_hwctx {
 	struct amdxdna_client		*client;
 	struct amdxdna_hwctx_priv	*priv;
@@ -112,7 +122,7 @@ struct amdxdna_hwctx {
 	u32				last_attached_heap;
 
 	struct amdxdna_qos_info		     qos;
-	struct amdxdna_hwctx_param_config_cu *cus;
+	struct amdxdna_hwctx_cus	*cus;
 	u32				syncobj_hdl;
 
 	atomic64_t			job_submit_cnt;
-- 
2.53.0

