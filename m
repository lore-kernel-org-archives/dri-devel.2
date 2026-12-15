Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1688606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uYqVLY2Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CCF410E55D;
	Tue, 15 Dec 2026 06:25:00 +0000 (UTC)
Received: from mta0.migadu.com (out-50.mta0.migadu.com [91.218.175.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C090B10E55D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:24:53 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=mFfaxsZIyWUvdmDKBZLU8P7r28qyBh54c8lAyhDtqTY=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797315890; v=1; x=1797920690;
 b=uYqVLY2QO2pVrLoIcQ/FN3pcPO08U+HXxIy6F/K7bTx8Fbek1fLsU+xPAc4GYSegU0bueDnB
 nDqcXfWhfrSK4juziiktApQNCtyONEhl0Hxz3qbmQZhyvwlPnXFRm4cofwzYDhfvW+1LxcT8Qqd
 0NrVkmuATYxYgnQzICIt1ZrU=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 20b5f06b0ea6d306;
 Tue, 15 Dec 2026 06:24:50 +0000
X-Mizu-Trace-ID: 20b5f06b0ea6d306
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 01:24:39 -0500
Subject: [PATCH] drm: Release the previous file owner from an RCU callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-feat-drm-file-pid-rcu-v1-1-16ab249a68ef@linux.dev>
X-B4-Tracking: v=1; b=H4sIACbdIGsC/x3MQQqDMBBG4avIrB1IAhHaq5QugvnHDmgqk1YE8
 e4Gl9/ivYMqTFHp2R1k2LTqtzT4vqPxk8oE1txMwYXBBx9ZkH6cbWHRGbxqZhv/HOMjShKXAE+
 tXQ2i+/19vc/zApBeS71nAAAA
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Emil Velikov <emil.l.velikov@gmail.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_file_update_pid() makes the process issuing an ioctl the owner of a
DRM file when another process used it last, which happens with fds
handed over by a display server or inherited across fork(). Lockless
readers dereference the owner under RCU, so the previous pid may only
be dropped after a grace period.

The update waits for that grace period with synchronize_rcu() inside
the ioctl. When processes take turns on a shared fd, every ioctl that
changes the owner blocks for milliseconds instead of taking about a
microsecond.

Drop the previous owner from an RCU callback instead, and keep it as
the owner if the callback cannot be allocated. Wait for the pending
callbacks when the drm module is unloaded.

A parent and a forked child taking turns issuing DRM_IOCTL_GET_CAP on a
shared virtio-gpu render node on a 32 vCPU VM, 100 round trips per run,
median of the per-boot medians of 10 runs over 3 boots of each module,
range of the per-boot medians in parentheses:

  operation             before (us)             after (us)      change
  parent + child ioctl  7906.5 (7905.4-7906.6)  3.7 (3.5-3.9)  -99.95%

Fixes: 1c7a387ffef8 ("drm: Update file owner during use")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/gpu/drm/drm_drv.c  |  2 ++
 drivers/gpu/drm/drm_file.c | 26 ++++++++++++++++++++++----
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
index 0cdc606af8d18..2e2fc088c8261 100644
--- a/drivers/gpu/drm/drm_drv.c
+++ b/drivers/gpu/drm/drm_drv.c
@@ -1261,6 +1261,8 @@ static void drm_core_exit(void)
 	drm_sysfs_destroy();
 	WARN_ON(!xa_empty(&drm_minors_xa));
 	drm_connector_ida_destroy();
+	/* Wait for the old file owners queued by drm_file_update_pid() */
+	rcu_barrier();
 }
 
 static int __init drm_core_init(void)
diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
index ec820686b3021..9158ef0829e9f 100644
--- a/drivers/gpu/drm/drm_file.c
+++ b/drivers/gpu/drm/drm_file.c
@@ -449,10 +449,24 @@ int drm_release(struct inode *inode, struct file *filp)
 }
 EXPORT_SYMBOL(drm_release);
 
+struct drm_file_old_pid {
+	struct rcu_head rcu;
+	struct pid *pid;
+};
+
+static void drm_file_put_old_pid(struct rcu_head *rcu)
+{
+	struct drm_file_old_pid *old = container_of(rcu, struct drm_file_old_pid, rcu);
+
+	put_pid(old->pid);
+	kfree(old);
+}
+
 void drm_file_update_pid(struct drm_file *filp)
 {
+	struct drm_file_old_pid *old;
 	struct drm_device *dev;
-	struct pid *pid, *old;
+	struct pid *pid;
 
 	/*
 	 * Master nodes need to keep the original ownership in order for
@@ -471,14 +485,18 @@ void drm_file_update_pid(struct drm_file *filp)
 	if (pid == rcu_access_pointer(filp->pid))
 		return;
 
+	/* The owner only feeds accounting, so keep the old one on failure */
+	old = kmalloc_obj(*old);
+	if (!old)
+		return;
+
 	dev = filp->minor->dev;
 	mutex_lock(&dev->filelist_mutex);
 	get_pid(pid);
-	old = rcu_replace_pointer(filp->pid, pid, 1);
+	old->pid = rcu_replace_pointer(filp->pid, pid, 1);
 	mutex_unlock(&dev->filelist_mutex);
 
-	synchronize_rcu();
-	put_pid(old);
+	call_rcu(&old->rcu, drm_file_put_old_pid);
 }
 
 /**

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-feat-drm-file-pid-rcu-5595faf0aee1

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

