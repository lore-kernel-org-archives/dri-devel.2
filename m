Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CEB60A2604
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 06:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNVtA7yg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CB9110E76A;
	Sat,  5 Dec 2026 06:51:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C994F10E733
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 06:51:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0673A61C60;
 Sat,  5 Dec 2026 06:51:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796453468;
 b=Svv3Sx0XSqrxQwhimiuWIL/GgXg43UOxgjEbRAK+tijdel5iPasqXIbFpSaNm3cquxRi
 WqgxnRER69eAyIYeuu4Mlth9HusPWbYhgkgAi/i48W+Ei7Fwe0KVE1ULjYOf50tSR9O9N
 INa1OhPsU7r3LMBU7pPFa095DCSs/5XYelTWansBULq6x8hSxJYWNbdzanvmDWI+FCxj7
 BZHKPm/jXSBjt6uP8i1DaVjgRadUL0aYcTDUoI4lVyScJqBAuh7CIefPmNZysQ3hDBO4s
 C2/X5ndXkJ1x/XrGd/RU3y7fk08BRc5wJ6sWiRKtr85+0Snld7xp1cbcEcNHioy1nGw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796453468;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=vCCHpTUlPxBMNzaG53eYGpzao6h9N5SM9zK7Jqea6yY=;
 b=Ljs7MSrqUXSXCmA24qnWER+8wFVLnDUQrlqO27iTiGm9Zqa27nij3+NMRQ1nNawLD+we
 w3mwPhmrYhEp0YMvew4uFxo5LWPNFJokBM2QEYvrMQY15+Akh0Yu/yfbEdAO72WbeDAqi
 1IcbN2bDuvCIVdFw1NmJPGM04rTy+VSAmXa+PQ6dqyyVUf8UUfZq10z4PdTfKDEMvGqwf
 nAzYLzmbBWJrPaR6hiw4/Bl7JBzjIr67R3b/1utt21zn4iXYY6WQ+o0r2G2xCsusjUnOz
 sxBhVRAY8bKJi/nY8xy94fUZeJH8vxV1pK1k6evIG5kKVooPiVrrhkL6vrrbuX3uNSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6DFA11F00936;
 Sat,  5 Dec 2026 06:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796453468;
 bh=vCCHpTUlPxBMNzaG53eYGpzao6h9N5SM9zK7Jqea6yY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=CNVtA7ygemgaC9IIqxL3WKg+Lnuuuc82dWfg8qUmdHGv1ladEFoJzox4XXLsgQhpb
 Qg7A8LuhxRxyv6BTWqFf/cL61KQ10TkT7cZuyQeI8NzkQ65mQ6jF6vx/v6I085kP04
 8szyIQvXDv5SCSGV7Cgn+CFAALJNx8GdHRlLx30g11v7Mad0/PxgRXVgDjiw9Vte2v
 BurhcDY3PjIBPKsPGuASfEkYzS3C3Fuescj0bW4bvMpcMlv73SL49630E2Qf3tHFdt
 97nEibN8XU/LsNlkGw9iAeiDO5mNzqreXWRx+IKkk80ysGCp9bXaue3m3MZ2uLjocf
 MqWQKvfRUisaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id F0B39501C1;
 Sat,  5 Dec 2026 06:51:05 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 06:51:05 +0000
Subject: [PATCH v3 1/7] accel/rocket: Wait for in-flight jobs before
 releasing the file's BOs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-rocket-fixes-v3-1-e5032fa408a3@gmail.com>
References: <20261205-rocket-fixes-v3-0-e5032fa408a3@gmail.com>
In-Reply-To: <20261205-rocket-fixes-v3-0-e5032fa408a3@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796453465; l=4350;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=07JXZ/cy+e+iRvAD+PE+JQTiNLquCoQA+XBKupZaLmk=;
 b=55Ruij7jBwh0OmjHUsvSwqeenMvLuFLVcWzN7iXBN8z92oHcJahpKsw4Ug9H8hNMvkO7wcV+6
 zSCr+ph9OsLBropu7nFPOdz9lgKOU3zOJ5CJs2Af/3eWOfAj4mGYFKU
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


