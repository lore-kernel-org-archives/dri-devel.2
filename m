Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35A5606A322
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 07:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoZLse7A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30EBA10E089;
	Sun,  6 Dec 2026 07:17:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69F7B10E1F7
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 07:17:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E269C44D84;
 Sun,  6 Dec 2026 07:17:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796541433;
 b=L/EXLwkY23udM5//vXballdL4UpJwedwtLRKsZlKbVsarMlI/0EukWQ/qWIGbbDo+I4g
 HHbdpy3jfB8sawWxh2Ox0hL4e5Eq2Eyts1vrN8HmGMgEnfE8tbCRzYjjmpORxSYegiR+f
 tM6bTQpFkLstEjfIiKHfovsV/gN10TiPJzTpXYMAC68xyyDVWB2y6U17Nv7tSMyWhoFTS
 PpwJNhBxmdWJWYYu8rjxyCEyPMbd1l6xPgKpIaGk9zZrtsE2CeD7+Pl6HbuEJzP/EtyMq
 3KC4zMRDbNDfAl3dHANWEAHAKWnSAkdsNo18AxD1+g+2ior0YbkQ2n+8DpQtBR6yLpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796541433;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=vCCHpTUlPxBMNzaG53eYGpzao6h9N5SM9zK7Jqea6yY=;
 b=jhKfjKoq4AAbS5Li2gID5dVeVzawTvr1tWQv+zGJM6iW9ynFf+hpYfjNDNHdnv8tG7BG
 uePpwyXjV7R3nAaOvcxYFHLUwBiPascUpr5le6p8h0OvdCcRs8y7uf55n5w0xzsBTC2oM
 ZKdfeVQ/eG/lu5Wre/Ao5snxnBrs7ZKqYRAsw6GTMPtKNR7da2tXoEjLL5+GPUBwSAAXz
 zxvorYFhLadyAV03e3CF5QfVLBq0xYw5I6rOxX/mqvrKNlTqexpg1eU7DC6G7OE0M2h1K
 tFsTQLiM5uPW5C8W9dvAfunUWy6JuQf1NxeHxxrqHHIW/1XZBSWYkh8DvmHpH84BBug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2F4001F0093B;
 Sun,  6 Dec 2026 07:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796541433;
 bh=vCCHpTUlPxBMNzaG53eYGpzao6h9N5SM9zK7Jqea6yY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=RoZLse7Axa3j0/Q/tgtJl+ewjghzXWRGrF50IwtYPsG8BYzTxmTPHrUxiQhpC1J92
 krTbmL9eTH/DM98Q1L1tDeO1kdo769LYT/LGNMgbN5cr1CYGI2CIcBfOmZFoUhKpHF
 EIrPUbxCwHMyQTc4DtS+3uBEqOGJA9On99I4Xg2HejbKatdgK3JHvL/rE4W5/PmTeo
 NAlDF0aiQngt/2DGRqWA7FMCipJbYK41g5CFGe2jT5roVuk4ksHQqpB+9peI+sRsq1
 hKhkqHCDomfzdxhOHi5/8fd42HT67xqsWuYiV36qxRTff1VA2Da9/aGWGjH7DzErBd
 JQKQfldZlZtPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AC2BC50673;
 Sun,  6 Dec 2026 07:17:12 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 07:17:12 +0000
Subject: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before
 releasing the file's BOs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
In-Reply-To: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541431; l=4350;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=07JXZ/cy+e+iRvAD+PE+JQTiNLquCoQA+XBKupZaLmk=;
 b=kWzmfjFgO7CNJ+LNPS85rTN6D97a7gMQI53dgDI/kFzYnLqTte1FspOkzDJcSd2c2rRdeatML
 LrBsesNOhDfD6FuhfNUGjmVZp2scrgJ3v9A6Qjhh1LntXcbc1E+leJ+
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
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
Reply-To: aiyengar1990@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

drm_release() drops the GEM handles before calling postclose, where the
scheduler entity is torn down. Jobs already on the NPU can use any BO of
the file by address, not only the ones they list, so a killed process
gets its BOs unmapped under a running job. The job then times out.

Tear the entity down from the release fop instead, and wait there for
the last job of the file that reached the NPU.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 24 ++++++++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h |  2 ++
 drivers/accel/rocket/rocket_job.c | 10 ++++++++++
 drivers/accel/rocket/rocket_job.h |  3 +++
 4 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..e45b3c22b31e 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -3,6 +3,7 @@
 
 #include <drm/drm_accel.h>
 #include <drm/drm_drv.h>
+#include <drm/drm_file.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_ioctl.h>
 #include <drm/rocket_accel.h>
@@ -122,7 +123,6 @@ rocket_postclose(struct drm_device *dev, struct drm_file *file)
 {
 	struct rocket_file_priv *rocket_priv = file->driver_priv;
 
-	rocket_job_close(rocket_priv);
 	rocket_vm_put(rocket_priv->vm);
 	kfree(rocket_priv);
 	module_put(THIS_MODULE);
@@ -138,7 +138,27 @@ static const struct drm_ioctl_desc rocket_drm_driver_ioctls[] = {
 	ROCKET_IOCTL(FINI_BO, fini_bo),
 };
 
-DEFINE_DRM_ACCEL_FOPS(rocket_accel_driver_fops);
+static int rocket_release(struct inode *inode, struct file *filp)
+{
+	struct drm_file *file = filp->private_data;
+
+	rocket_job_close(file->driver_priv);
+
+	return drm_release(inode, filp);
+}
+
+static const struct file_operations rocket_accel_driver_fops = {
+	.owner		= THIS_MODULE,
+	.open		= accel_open,
+	.release	= rocket_release,
+	.unlocked_ioctl	= drm_ioctl,
+	.compat_ioctl	= drm_compat_ioctl,
+	.poll		= drm_poll,
+	.read		= drm_read,
+	.llseek		= noop_llseek,
+	.mmap		= drm_gem_mmap,
+	.fop_flags	= FOP_UNSIGNED_OFFSET,
+};
 
 /*
  * Rocket driver version:
diff --git a/drivers/accel/rocket/rocket_drv.h b/drivers/accel/rocket/rocket_drv.h
index 7069ececffc4..f7a77ea98467 100644
--- a/drivers/accel/rocket/rocket_drv.h
+++ b/drivers/accel/rocket/rocket_drv.h
@@ -26,6 +26,8 @@ struct rocket_file_priv {
 
 	struct drm_gpu_scheduler **scheds;
 	struct drm_sched_entity sched_entity;
+
+	struct dma_fence *last_job_fence;
 };
 
 struct rocket_vm *rocket_vm_get(struct rocket_file_priv *rocket_priv);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a39e3..3fcf1d4ee85f 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -358,6 +358,9 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
 		rocket_job_hw_submit(core, job);
 	}
 
+	dma_fence_put(job->file_priv->last_job_fence);
+	job->file_priv->last_job_fence = dma_fence_get(job->inference_done_fence);
+
 	return fence;
 
 err_put_pm:
@@ -585,6 +588,12 @@ void rocket_job_close(struct rocket_file_priv *rocket_priv)
 	struct drm_sched_entity *entity = &rocket_priv->sched_entity;
 
 	drm_sched_entity_destroy(entity);
+
+	if (rocket_priv->last_job_fence) {
+		dma_fence_wait(rocket_priv->last_job_fence, false);
+		dma_fence_put(rocket_priv->last_job_fence);
+	}
+
 	kfree(rocket_priv->scheds);
 }
 
@@ -615,6 +624,7 @@ static int rocket_ioctl_submit_job(struct drm_device *dev, struct drm_file *file
 	kref_init(&rjob->refcount);
 
 	rjob->rdev = rdev;
+	rjob->file_priv = file_priv;
 	rjob->vm = rocket_vm_get(file_priv);
 
 	ret = drm_sched_job_init(&rjob->base,
diff --git a/drivers/accel/rocket/rocket_job.h b/drivers/accel/rocket/rocket_job.h
index 9373c3d0273b..27db6f861250 100644
--- a/drivers/accel/rocket/rocket_job.h
+++ b/drivers/accel/rocket/rocket_job.h
@@ -20,6 +20,9 @@ struct rocket_job {
 
 	struct rocket_device *rdev;
 
+	/* Not valid after rocket_job_close() */
+	struct rocket_file_priv *file_priv;
+
 	struct drm_gem_object **in_bos;
 	struct drm_gem_object **out_bos;
 

-- 
2.55.0


