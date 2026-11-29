Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD854606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=EJFoVarg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2E9B10F18B;
	Mon, 30 Nov 2026 15:15:25 +0000 (UTC)
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A712B10E110
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 06:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Jz
 CD17d1vugSuqD8IPHgvOb6KGk4nTQDUvwbeDCk9mw=; b=EJFoVargbCzE5WI32P
 CvOxFYnsa7V2+VE3jH9skHkX/E8oyJrn4OjH6AXD6+cLPc8hAKPCrgWh4pwgOpmh
 Rr2xQyuxlNCAuUG9embhQJ/4GdXtUqbSTZZu/svpkyAtIRezW9JLYudmk8frDbEo
 In5KB04ugjsgq1ZsgvK63d4u0=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDnj3z_zAtrpqXmEA--.25743S2; 
 Sun, 29 Nov 2026 14:58:13 +0800 (CST)
From: Bilal Hashim <AeeSec@126.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Bilal Hashim <AeeSec@126.com>
Subject: [PATCH] accel/qaic: Synchronize access to dbc->bo_lists
Date: Sun, 29 Nov 2026 14:57:38 +0800
Message-ID: <20261129065740.864-1-AeeSec@126.com>
X-Mailer: git-send-email 2.47.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnj3z_zAtrpqXmEA--.25743S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGr1fZr47tr45WFWrGr4fAFb_yoW5Kryxpr
 WfZF98Ar45Z3s2gFWDKw18u3WrKanI9347K345C3yavF1YgFW5Z345JFy3ArnxJFy7CFsF
 9r1jv3Z5ur47JF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziXAw3UUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrAUSrGsLzQUW6AAA3B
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

Each `struct dma_bridge_chan` maintains a `bo_lists` linked list of all
sliced BOs attached to that DBC, which is modified in
`qaic_attach_slice_bo_ioctl()` via `list_add_tail()` and in
`detach_slice_bo()` (called from `qaic_detach_slice_bo_ioctl()` and
`release_dbc()`) via `list_del()`.

However, `dbc->bo_lists` is not protected by any lock. Both
`qaic_attach_slice_bo_ioctl()` and `qaic_detach_slice_bo_ioctl()` only
hold the per-BO `bo->lock` mutex and shared SRCU read locks
(`usr->qddev_lock`, `qdev->dev_lock`, and `dbc->ch_lock`). Two threads
from the same user concurrently attaching or detaching different BOs on
the same DBC can race on `dbc->bo_lists`, causing linked-list corruption
and potential use-after-free when `release_dbc()` later iterates
`dbc->bo_lists`.

Add a dedicated `spinlock_t bo_lists_lock` to `struct dma_bridge_chan`,
initialize it in `create_qdev()`, and hold it around `list_add_tail()`
in `qaic_attach_slice_bo_ioctl()` and `list_del()` in
`detach_slice_bo()`.

Found by manual code inspection.

Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 drivers/accel/qaic/qaic.h      | 2 ++
 drivers/accel/qaic/qaic_data.c | 9 +++++++++
 drivers/accel/qaic/qaic_drv.c  | 1 +
 3 files changed, 12 insertions(+)

diff --git a/drivers/accel/qaic/qaic.h b/drivers/accel/qaic/qaic.h
index 111111111111..222222222222 100644
--- a/drivers/accel/qaic/qaic.h
+++ b/drivers/accel/qaic/qaic.h
@@ -125,6 +125,8 @@ struct dma_bridge_chan {
 	 * woken up
 	 */
 	wait_queue_head_t	dbc_release;
+	/* Synchronizes access to bo_lists */
+	spinlock_t		bo_lists_lock;
 	/* Head of list where each node is a bo associated with this DBC */
 	struct list_head	bo_lists;
 	/* The irq line for this DBC. Used for polling */
diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index 333333333333..444444444444 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -1089,7 +1089,9 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 		dma_sync_sgtable_for_cpu(&qdev->pdev->dev, bo->sgt, args->hdr.dir);
 
 	bo->sliced = true;
+	spin_lock(&dbc->bo_lists_lock);
 	list_add_tail(&bo->bo_list, &bo->dbc->bo_lists);
+	spin_unlock(&dbc->bo_lists_lock);
 	srcu_read_unlock(&dbc->ch_lock, rcu_id);
 	mutex_unlock(&bo->lock);
 	kfree(slice_ent);
@@ -1903,10 +1905,16 @@ int qaic_perf_stats_bo_ioctl(struct drm_device *dev, void *data, struct drm_file
 
 static void detach_slice_bo(struct qaic_device *qdev, struct qaic_bo *bo)
 {
+	struct dma_bridge_chan *dbc = bo->dbc;
+
 	qaic_free_slices_bo(bo);
 	qaic_unprepare_bo(qdev, bo);
 	qaic_init_bo(bo, true);
-	list_del(&bo->bo_list);
+	if (dbc) {
+		spin_lock(&dbc->bo_lists_lock);
+		list_del(&bo->bo_list);
+		spin_unlock(&dbc->bo_lists_lock);
+	}
 	drm_gem_object_put(&bo->base);
 }
 
diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
index 555555555555..666666666666 100644
--- a/drivers/accel/qaic/qaic_drv.c
+++ b/drivers/accel/qaic/qaic_drv.c
@@ -477,6 +477,7 @@ static struct qaic_device *create_qdev(struct pci_dev *pdev,
 		if (ret)
 			return NULL;
 		init_waitqueue_head(&qdev->dbc[i].dbc_release);
+		spin_lock_init(&qdev->dbc[i].bo_lists_lock);
 		INIT_LIST_HEAD(&qdev->dbc[i].bo_lists);
 		ret = drmm_mutex_init(drm, &qdev->dbc[i].req_lock);
 		if (ret)
-- 
2.43.0

