Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D58606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 07:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BVRENs9L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37EEE10E348;
	Sat, 12 Dec 2026 07:42:03 +0000 (UTC)
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com
 [101.71.155.101])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D2AC10E348
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 07:41:57 +0000 (UTC)
Received: from AAStation.lan (unknown [58.206.232.49])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70ac4e5a5;
 Sat, 12 Dec 2026 15:41:53 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/arm/komeda: Guard sysfs show handlers against unbound
 device
Date: Sat, 12 Dec 2026 15:41:51 +0800
Message-ID: <20261212074151.3139471-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2693381bb03a1kunm6671621410be93
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCS04dVksdH05OHR1OSRgaHlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
 NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=BVRENs9LIK6onfwb+zIoF9e+YSrcBL4+ynZboCJ44qGveCd/Lnz0Wyi8J+19wI4GTMZIfJgoiYt432uRp/4gFg71evWbR5Rbf6A3HH8KmCdVJpZacqm1CpE+UFEMkN+GNIEAusAQyE11HpKdjeh/8RZWipqLG/TiSaLc4TyrLjc=;
 s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1; 
 bh=aOt+JAN5b6SWheuIXCCH5qLG5SwvdMH1N03opXcWWsU=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

komeda_platform_probe() publishes the core_id, config_id and aclk_hz
sysfs attributes from inside komeda_dev_create(), but only assigns the
device driver data after komeda_kms_attach() succeeds.  The show
handlers resolve the komeda_dev with dev_to_mdev(), which returns NULL
while dev->driver_data is unset or while mdrv->mdev is still NULL
(the attributes become visible inside komeda_dev_create(), before the
assignment that follows its return).

A user reading one of these attributes during probe therefore makes
the show handler dereference NULL: core_id_show() reads
mdev->chip.core_id at NULL+offsetof(struct komeda_dev, chip)+4 and the
kernel oopses.  config_id_show() and aclk_hz_show() have the same
problem.  Observed on a fabricated Mali-D71 platform device during
module probe:

  BUG: KASAN: null-ptr-deref in core_id_show+0x1f/0x40 [komeda]
  Read of size 4 at addr 0000000000000014 by task cat/96

  Call Trace:
   <TASK>
   core_id_show+0x1f/0x40 [komeda]
   dev_attr_show+0x3b/0x90
   sysfs_kf_seq_show+0x129/0x1b0
   seq_read_iter+0x2a3/0x7d0
   do_syscall_64+0x11a/0x610
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

  RIP: 0010:core_id_show+0x1f/0x40 [komeda]
  CR2: ...

Return -ENODATA from the three handlers when the device is not yet
bound, and set the driver data before komeda_dev_create() so that the
wide window between attribute creation and dev_set_drvdata() is closed
as well; clear it again on the probe failure path.

Fixes: 26bd43a759963981ad685b3ed917abd9c41c65f8 ("drm/komeda: Build komeda to be a platform module")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on Linux 7.4-rc6 (KASAN + LOCKDEP debug kernel, komeda built
out-of-tree, driver unmodified, QEMU): probe is triggered by a stub
module that fabricates an "arm,mali-d71" device tree node (fixed
clocks, pre-written pseudo-MMIO registers) and creates the platform
device; the race window is widened with a kretprobe module that
busy-waits 1500 ms at the return of komeda_dev_create(), where the
attributes are already published but the driver data is not set.  With
the unmodified driver, reading core_id in that window hits KASAN
null-ptr-deref in core_id_show with CR2=0x14, 3/3 runs; without the
widening module the same read also faulted during probe in several
runs (the natural window is short and other runs missed it).  With
this patch the same read in the same harness returns -ENODATA and
probe completes without any warning.  The patch was also git-am'd onto
torvalds/master b83b037f934ea2bca81cc159e11e6814bb435ac7; a
reproducer is available privately on request.

 drivers/gpu/drm/arm/display/komeda/komeda_dev.c | 13 ++++++++++++-
 drivers/gpu/drm/arm/display/komeda/komeda_drv.c |  3 +++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_dev.c b/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
index 1732f4574638..f5e33be46d69 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_dev.c
@@ -58,6 +58,9 @@ core_id_show(struct device *dev, struct device_attribute *attr, char *buf)
 {
 	struct komeda_dev *mdev = dev_to_mdev(dev);
 
+	if (!mdev)
+		return -ENODATA;
+
 	return sysfs_emit(buf, "0x%08x\n", mdev->chip.core_id);
 }
 static DEVICE_ATTR_RO(core_id);
@@ -66,10 +69,15 @@ static ssize_t
 config_id_show(struct device *dev, struct device_attribute *attr, char *buf)
 {
 	struct komeda_dev *mdev = dev_to_mdev(dev);
-	struct komeda_pipeline *pipe = mdev->pipelines[0];
+	struct komeda_pipeline *pipe;
 	union komeda_config_id config_id;
 	int i;
 
+	if (!mdev)
+		return -ENODATA;
+
+	pipe = mdev->pipelines[0];
+
 	memset(&config_id, 0, sizeof(config_id));
 
 	config_id.max_line_sz = pipe->layers[0]->hsize_in.end;
@@ -90,6 +98,9 @@ aclk_hz_show(struct device *dev, struct device_attribute *attr, char *buf)
 {
 	struct komeda_dev *mdev = dev_to_mdev(dev);
 
+	if (!mdev)
+		return -ENODATA;
+
 	return sysfs_emit(buf, "%lu\n", clk_get_rate(mdev->aclk));
 }
 static DEVICE_ATTR_RO(aclk_hz);
diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_drv.c b/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
index 703ff7827835..e6231aefe412 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_drv.c
@@ -67,6 +67,8 @@ static int komeda_platform_probe(struct platform_device *pdev)
 	if (!mdrv)
 		return -ENOMEM;
 
+	dev_set_drvdata(dev, mdrv);
+
 	mdrv->mdev = komeda_dev_create(dev);
 	if (IS_ERR(mdrv->mdev)) {
 		err = PTR_ERR(mdrv->mdev);
@@ -100,6 +102,7 @@ err_destroy_mdev:
 	komeda_dev_destroy(mdrv->mdev);
 
 free_mdrv:
+	dev_set_drvdata(dev, NULL);
 	devm_kfree(dev, mdrv);
 	return err;
 }
