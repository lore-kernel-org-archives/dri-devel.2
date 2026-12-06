Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE4D606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 07:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCTlYRBP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3019D10E4CE;
	Sun,  6 Dec 2026 07:17:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E666B10E5AC
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 07:17:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E290360D53;
 Sun,  6 Dec 2026 07:17:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796541434;
 b=cykbZfm3DPcvsgoFHDbXHtX3ghwJaFnnJ5vcEvbojxi+n+SdCIRB8znPk8gA9Q6Bnn4u
 5VKx/DdoAKW5LF/mqsFr2b1x52pWQA9H32SPwq/zAXys4nwzJzjtDOLkA/98vE84toSZx
 enOHJlurnl7ljeeW84TEhCKbMEzxRIwLI24y3FPSvM7u/qrMVln/SKmLBejXjtr2eyNy1
 kNj++SJTs5aYH2Ybnk2BzUPRPcUo/pEyCNkY0NlMHJFnJHXsZ3hnCkect5xcl9/byEPOq
 hiBkjBbYklWELPkz1uGVryC0mMw7tWuiCoHHLCLxSW2/EUNEipNX0lOYOjlWMZ0NzAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796541434;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Ac1fJY9RbR+BYUyvgbnoAXcDkwt2rjcwNkpWwezjj2M=;
 b=Y/yGpBlIVoHprlp0qB01WyLKYR6TxRLpGhh+vjAWoygoAGC8nxClvcQFBgMz2e3vU+f9
 90IMHL4gQj9vZPX6WkDPG8NS4Cr+NV5SIaIm97ms67e2Qq5mpgIIl101UXRSc/Whb8Qnb
 MaDEyDyt0Prv8FljEB7+UWZFAK6quWB/ACufShWtrifYcxE/T3F/d5DJ999tkLjiwSCMx
 wA9ho0BJmjn5isvBfNht47l4LUJUesAufx7lQ7BUF7Xpo86dwKtbfO8oc0RcfeLndC0RE
 Rxe2mxZHMZQmkvy5P2+MnxzeURXmiCRIWuOi78bEzdNzXAi8VxM9frH/eDZI0ezp+UQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B4F611F00A12;
 Sun,  6 Dec 2026 07:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796541434;
 bh=Ac1fJY9RbR+BYUyvgbnoAXcDkwt2rjcwNkpWwezjj2M=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=cCTlYRBPizR5n2uZcsU4OT0F4vgPdVDUIkOZQHPccj7Cw1sDS7x+0/zoXIBoGNTOv
 JXi7DDyHyluz2AxnRKQkWAxF7SAj7796GJ77ch6t/nGgmoQRU3yk+SY92nErTiojsb
 2Fqm5LlEyDFb8uzc2004uL3M0ERXTZaP3uBvP+AZ6sCWh3N98jOkMBHKdNOo2O41tw
 F2IsO+HaJnz19taAi7FobvZpAJI7L5ZGQYPkWipNTXLO72Vn7oUl/WCInC3mRO61oE
 z6GulPCJ3uLnA3b+vZNRv0LdI9YSw3np8EQkqaMhF9SKrNTCZfRrGjwWbNbiigGFgm
 ihN2bOsPEi9iA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3A9C250681;
 Sun,  6 Dec 2026 07:17:13 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 07:17:15 +0000
Subject: [PATCH v4 4/7] accel/rocket: Serialise core probe and removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541431; l=5088;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=vUHeBL2FjxTf2Sr4BKGY7wyPetgaSdlPQeR0CRhnadM=;
 b=8kpnBCugrg1GXNNjy2TtC2RqcWPgoibv6xLE/x3wpUs0SDSkFAucEfcGIXQuX1mFYu9df0/cv
 +rNOCGrxk6UAmyn+BXNgXbhUh0LDD8EQFcyXHXcNivfqUu9bt7Mld/X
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

Igor Paunovic posted the slot part in "accel/rocket: keep core slots
stable across unbind and rebind" [1].

rocket_probe() takes slot num_cores, and rocket_remove() leaves the
slot's .dev set. Rebinding any core but the last probed one overwrites
a bound core's slot, and find_core_for_dev() then matches the stale
slot. rocket_open() uses cores[0].dev, which may be unbound, and can
put a core whose probe is still running in the file's entity:
drm_sched_init() marks it ready before runtime PM is enabled. Two
unbinds through sysfs can run at once and race on num_cores.

Take the first free slot, clear it at removal, open on a bound core,
and serialise probe, removal and open under a mutex.

Link: https://lore.kernel.org/all/20260922080114.44662-5-royalnet026@gmail.com/ [1]
Fixes: ed98261b4168 ("accel/rocket: Add a new driver for Rockchip's NPU")
Cc: stable@vger.kernel.org
Cc: Igor Paunovic <royalnet026@gmail.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 55 ++++++++++++++++++++++++++++++---------
 1 file changed, 42 insertions(+), 13 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e45b3c22b31e..ccaedb004d19 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -10,6 +10,7 @@
 #include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -26,6 +27,8 @@
 static struct platform_device *drm_dev;
 static struct rocket_device *rdev;
 static void *rdev_group;
+/* Serialises core probe, removal and open */
+static DEFINE_MUTEX(rocket_cores_lock);
 
 static void
 rocket_vm_destroy(struct kref *kref)
@@ -83,6 +86,7 @@ rocket_open(struct drm_device *dev, struct drm_file *file)
 {
 	struct rocket_device *rdev = to_rocket_device(dev);
 	struct rocket_file_priv *rocket_priv;
+	unsigned int core;
 	int ret;
 
 	if (!try_module_get(THIS_MODULE))
@@ -95,17 +99,28 @@ rocket_open(struct drm_device *dev, struct drm_file *file)
 	}
 
 	rocket_priv->rdev = rdev;
-	rocket_priv->vm = rocket_vm_create(rdev->cores[0].dev);
-	if (IS_ERR(rocket_priv->vm)) {
-		ret = PTR_ERR(rocket_priv->vm);
-		goto err_free;
-	}
+	rocket_priv->vm = ERR_PTR(-ENODEV);
+
+	scoped_guard(mutex, &rocket_cores_lock) {
+		for (core = 0; core < rdev->max_cores; core++) {
+			if (rdev->cores[core].dev) {
+				rocket_priv->vm = rocket_vm_create(rdev->cores[core].dev);
+				break;
+			}
+		}
 
-	file->driver_priv = rocket_priv;
+		if (IS_ERR(rocket_priv->vm)) {
+			ret = PTR_ERR(rocket_priv->vm);
+			goto err_free;
+		}
 
-	ret = rocket_job_open(rocket_priv);
-	if (ret)
-		goto err_vm_put;
+		file->driver_priv = rocket_priv;
+
+		/* Not on a core whose probe is still running */
+		ret = rocket_job_open(rocket_priv);
+		if (ret)
+			goto err_vm_put;
+	}
 
 	return 0;
 
@@ -195,11 +210,14 @@ static int rocket_core_hw_index(struct device *dev)
 static int rocket_probe(struct platform_device *pdev)
 {
 	int index = rocket_core_hw_index(&pdev->dev);
+	unsigned int core;
 	int ret;
 
 	if (index < 0)
 		return index;
 
+	guard(mutex)(&rocket_cores_lock);
+
 	if (rdev == NULL) {
 		/* First core probing, initialize DRM device. */
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
@@ -217,18 +235,25 @@ static int rocket_probe(struct platform_device *pdev)
 		devres_close_group(&drm_dev->dev, rdev_group);
 	}
 
-	unsigned int core = rdev->num_cores;
+	/* Cores can unbind and rebind in any order */
+	for (core = 0; core < rdev->max_cores; core++)
+		if (!rdev->cores[core].dev)
+			break;
+	if (WARN_ON(core == rdev->max_cores))
+		return -EBUSY;
 
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
-	rdev->cores[core].dev = &pdev->dev;
+	/* Runtime PM looks the core up without the lock */
+	WRITE_ONCE(rdev->cores[core].dev, &pdev->dev);
 	rdev->cores[core].index = index;
 
 	rdev->num_cores++;
 
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
+		WRITE_ONCE(rdev->cores[core].dev, NULL);
 		rdev->num_cores--;
 
 		if (rdev->num_cores == 0) {
@@ -246,12 +271,16 @@ static int find_core_for_dev(struct device *dev);
 static void rocket_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	int core = find_core_for_dev(dev);
+	int core;
+
+	guard(mutex)(&rocket_cores_lock);
 
+	core = find_core_for_dev(dev);
 	if (core < 0)
 		return;
 
 	rocket_core_fini(&rdev->cores[core]);
+	WRITE_ONCE(rdev->cores[core].dev, NULL);
 	rdev->num_cores--;
 
 	if (rdev->num_cores == 0) {
@@ -273,7 +302,7 @@ static int find_core_for_dev(struct device *dev)
 	struct rocket_device *rdev = dev_get_drvdata(dev);
 
 	for (unsigned int core = 0; core < rdev->max_cores; core++) {
-		if (dev == rdev->cores[core].dev)
+		if (dev == READ_ONCE(rdev->cores[core].dev))
 			return core;
 	}
 

-- 
2.55.0


