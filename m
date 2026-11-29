Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02ABC606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dR2eeYgb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B9EA10F183;
	Mon, 30 Nov 2026 15:15:25 +0000 (UTC)
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49E8310E0DE
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 06:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3V
 TyMidG014vLqLTPtNcUI8jPsRvjG7CxeA2ATnUqbk=; b=dR2eeYgb3rHCPy3ubj
 OfcfufqqcBFQCVkhJnZ2aDOfd1Y9qaQ1uiVk88Pznnfk6JNRdIHttnl15gaKgCl4
 W3G9nzPU9fkDIFoWnCv3i58+sh0Amtol0jFt77VYQhlqEpIFZBXMaa9F+PzFBdkt
 JBceLClid1HIVkEOOOPUYvzI8=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDnj3z_zAtrpqXmEA--.25743S3; 
 Sun, 29 Nov 2026 14:58:14 +0800 (CST)
From: Bilal Hashim <AeeSec@126.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Bilal Hashim <AeeSec@126.com>
Subject: [PATCH] accel/qaic: Hold bo->lock when checking bo->sliced and
 bo->dbc in qaic_wait_bo_ioctl()
Date: Sun, 29 Nov 2026 14:57:39 +0800
Message-ID: <20261129065740.864-2-AeeSec@126.com>
X-Mailer: git-send-email 2.47.0.windows.2
In-Reply-To: <20261129065740.864-1-AeeSec@126.com>
References: <20261129065740.864-1-AeeSec@126.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnj3z_zAtrpqXmEA--.25743S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw1DAw1rKFWUXF18Ww1fCrg_yoW5Gw1kpF
 ZagFWqqr45Xw4vgrW8Aa1DZw18K340ka13JF93CryYkwnIvrn8Wry5tF90yFy3CrW7AFZ0
 qF1FvFs3Ja47AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRY2NNUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrQcSrGsLzQcYzgAA3o
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In `qaic_wait_bo_ioctl()`, `bo->sliced` and `bo->dbc->id` are read
without holding `bo->lock`.

Concurrently, `qaic_detach_slice_bo_ioctl()` calls `detach_slice_bo()`,
which invokes `qaic_unprepare_bo()` (setting `bo->dbc = NULL`) before
`qaic_init_bo(bo, true)` clears `bo->sliced = false`. A thread in
`qaic_wait_bo_ioctl()` can observe `bo->sliced == true` and then
dereference `bo->dbc->id` after `bo->dbc` has been cleared to `NULL`,
triggering a NULL pointer dereference.

Look up the GEM object and validate `bo->sliced` and `bo->dbc->id` under
`bo->lock` before acquiring `dbc->ch_lock` (preserving lock ordering
with `qaic_attach_slice_bo_ioctl()` and `qaic_detach_slice_bo_ioctl()`),
then release `bo->lock` before sleeping in
`wait_for_completion_interruptible_timeout()`.

Found by manual code inspection.

Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
--- a/drivers/accel/qaic/qaic_data.c	2026-11-29 14:54:02.057387256 +0800
+++ b/drivers/accel/qaic/qaic_data.c	2026-11-29 14:54:02.347387185 +0800
@@ -1754,6 +1754,23 @@ int qaic_wait_bo_ioctl(struct drm_device
 		goto unlock_dev_srcu;
 	}
 
+	obj = drm_gem_object_lookup(file_priv, args->handle);
+	if (!obj) {
+		ret = -ENOENT;
+		goto unlock_dev_srcu;
+	}
+
+	bo = to_qaic_bo(obj);
+	ret = mutex_lock_interruptible(&bo->lock);
+	if (ret)
+		goto put_obj;
+	if (!bo->sliced || bo->dbc->id != args->dbc_id) {
+		mutex_unlock(&bo->lock);
+		ret = -EINVAL;
+		goto put_obj;
+	}
+	mutex_unlock(&bo->lock);
+
 	dbc = &qdev->dbc[args->dbc_id];
 
 	rcu_id = srcu_read_lock(&dbc->ch_lock);
@@ -1767,30 +1784,12 @@ int qaic_wait_bo_ioctl(struct drm_device
 		goto unlock_ch_srcu;
 	}
 
-	obj = drm_gem_object_lookup(file_priv, args->handle);
-	if (!obj) {
-		ret = -ENOENT;
-		goto unlock_ch_srcu;
-	}
-
-	bo = to_qaic_bo(obj);
-
-	if (!bo->sliced) {
-		ret = -EINVAL;
-		goto put_obj;
-	}
-
-	if (bo->dbc->id != dbc->id) {
-		ret = -EINVAL;
-		goto put_obj;
-	}
-
 	timeout = args->timeout ? args->timeout : wait_exec_default_timeout_ms;
 	timeout = msecs_to_jiffies(timeout);
 	ret = wait_for_completion_interruptible_timeout(&bo->xfer_done, timeout);
 	if (!ret) {
 		ret = -ETIMEDOUT;
-		goto put_obj;
+		goto unlock_ch_srcu;
 	}
 	if (ret > 0)
 		ret = 0;
@@ -1801,10 +1800,10 @@ int qaic_wait_bo_ioctl(struct drm_device
 	if (dbc->id == qdev->ssr_dbc)
 		ret = -EPIPE;
 
-put_obj:
-	drm_gem_object_put(obj);
 unlock_ch_srcu:
 	srcu_read_unlock(&dbc->ch_lock, rcu_id);
+put_obj:
+	drm_gem_object_put(obj);
 unlock_dev_srcu:
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:

