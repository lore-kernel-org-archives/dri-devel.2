Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BE7606A6A9
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 09:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=RaQUKgBG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B10610E1AB;
	Thu, 31 Dec 2026 09:13:36 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3D4F10E1AB;
 Thu, 31 Dec 2026 09:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1798708357;
 bh=gH9xLaNwOQB/2hRvTPAlOUFGJeDGeAxqtAq5yFF1J8c=;
 h=From:Date:Subject:MIME-Version:Message-Id:To;
 b=RaQUKgBG7pj4+BeQqHS3YjCP2ED6fuOOXQvesb5SGzXqgFMZCWzvdt22h82QKAFHY
 iZl4JzRoCfGBgvpe8RSwaP3V3dlqz4WkC0viJ3+GHrg67/KaokwlvNoU74MCx9CIDf
 9wpwf/ARTxr+zUMg/vSx6+TGT71mp8qc0A4/aaMQ=
X-QQ-mid: zesmtpgz7t1798708355t4474f3b6
X-QQ-Originating-IP: Hvfs2c9Iy0hmoJo7AHOEs44pzCAQaMyX3daXY189mUI=
Received: from LT-LIANGBAIHUI.dc.com ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 31 Dec 2026 17:12:33 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13183565530235466
EX-QQ-RecipientCnt: 14
From: Baihui Liang <liangbaihui@linux.spacemit.com>
Date: Thu, 31 Dec 2026 17:12:28 +0800
Subject: [PATCH v5] drm/imagination: re-check firmware idle state before
 runtime suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-img-pm-autosuspend-v5-1-6220bba7b48f@linux.spacemit.com>
X-B4-Tracking: v=1; b=H4sIAHscNmsC/33Ny27DIBAF0F+JWJcIBsyjq/5H1QWBIZmqfsjYV
 qrI/16cLtKF09ld6c65N1ZwJCzs9XBjIy5UqO9qaF4OLF5Cd0ZOqWYGAowU4Dm1Zz60PMxTX+Y
 yYJe4tRaSU1qabFl9HEbMdL2j7x+/ucynT4zTJm2NC5WpH7/vq4vcev8OLJJLDsY10mkRlMa3L
 +rm67EMIWJL0zH2LduWFnhY9XYtqJYGa5zPJkP2Ty31xwK7a6lqqWAaRIDkT/DU0g8LhNq1dLV
 SjsJZLb3DZtda1/UHzMwWILMBAAA=
X-Change-ID: 20261029-img-pm-autosuspend-7772d83416f7
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, gye976@gmail.com, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, Brajesh.Gupta@imgtec.com, 
 Baihui Liang <liangbaihui@linux.spacemit.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798708354; l=6409;
 i=liangbaihui@linux.spacemit.com; s=20261015; h=from:subject:message-id;
 bh=dSn2JL3LwBd52AVCK+86JPwlFxSo2NTpMlvfPJ0/V7I=;
 b=k41fN1SjxzdugUBPNJdbbUGQ0ctb2+lNHWURKPfIP1UARgvmpWG17j62p62pVPbhd2oQA126f
 5MWsZggeOqrB7b6M4IFd2WZd3JC7+gyQQaajTGVY1OxIAicsWsgc9SZ
X-Developer-Key: i=liangbaihui@linux.spacemit.com; a=ed25519;
 pk=L9Pa1YBHFuJrRPNu/FfSW/likBvv9j2dUrR3r+YyJ5M=
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NZVLzTnYZEWkmORLQZHu6acJWq6nCMqyIl7CBn84NwYf0KZlopDNw34w
 7vyutFCosH2fMHvIVoM1H8Evu0d46YaDg6mTKfbOVweyfQZk5FLsMVCrRB/HB1JEaGPIoGl
 pOiMck10EDMa0e38F4XD6zpWb45sbPQ4cTZ/R61hPSm6AcwGkCAhaJTpZUh1tDeAl0BlJst
 FCSLvZTtrrTX0noGKz1n6ZLlwt06aj2StGynio8SofQQG4ga0kZHoHHe6aVj67zioYnvwxf
 L/kTb8Te70LfB4Bstc5LrdlZ8xSsnjfTDICCAUNXYu5n6i+pA/FU/NdoY0vfNleXqrClCcC
 rktIRmyvVs5EzOUCU/Kfooyh68XZI71es1IdN4BXSi5jQOv+JSZEpJnSkz5sXsSuMLGICal
 WflT5qkwkXdfceWwRnYdoyWKoU7XABjlRPFWxOCwso+bnWqlnD0c/QdHElw+TIBuAN8QfJP
 8ARpl3K4lxQ7LEMGHAbPSp+7NVb117aVXEzH6VjgnTFcxnqJ5Ug1BWFTF4T0WVkfY4NtkHl
 f84Lp2YOU/FhPtK/mWAIbCSPvO5f8n22aFq2adzbVGcKwl7TFTVmBbF3De6j06+SOkyRrbV
 p2Z5uhSjfxIJNEeNbMLLNqCL2pwrmyw64iIn9fbZjH5ibNvfa3OnJSlFDUCwrlpdPj08iwe
 XefW/biVjYbIl6HaooUKOzAPujo8ennTGIK+d+khLzblbzcJ3FmQdRb3PhOuHXf9W7b2r4Y
 G5gaaz0eeRrR+BFihZl24VourGU37sIfj1pDSu2S31YRbDUsoNbQt73IiKAKDR25RzxBBWV
 fK7f9jP1B4k5WKHwOPaMtA/mFqPACtNccga6apTWdQ2tJdODdkqiu08DqxV+uCMvAkpL/In
 f1wVIXKBk9ZPp3XsiiFh1IInzzzoREloNg1+HQtkxjSogRAK2+4wKAMQ5etlKBA479z78of
 OE27VV2hPViC2E2my3W2tVrwXsmGFUwOSqQNvpSQQX9VFECFwhkxX8whvr6oz0xqSY5SQ+R
 3U3wXJpBDapi/rJCB7cUs9LiCecls3tjaNnht0gW2NpE1FGcoAsGu5e51uUAMb12gXVolF9
 pMT4jBp5VgZIgBKOH50KqTJVYadkEN0Qg==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pvr_power_device_idle() rejects runtime suspend while the firmware
hasn't reached ROGUE_FWIF_POW_IDLE. The PM core doesn't reschedule
idle notification after rejection, so no further pm_runtime_put()
arrives on an idle GPU and the device stays powered indefinitely.

Move the idle check into pvr_power_device_suspend() and return -EBUSY
after pm_runtime_mark_last_busy() so the PM core reschedules the
autosuspend timer and retries until the firmware is idle.

Skip the firmware-idle check during removal so the existing synchronous
pm_runtime_suspend() can still request forced firmware idle. This
preserves the runtime PM usage-count check and the DRM unplug guard.

Fixes: 727538a4bbff ("drm/imagination: Implement power management")
Signed-off-by: Baihui Liang <liangbaihui@linux.spacemit.com>
---
Changes in v5:
- Keep pvr_remove() on the runtime-PM path; skip only the firmware idle
  check during removal.
- Check drm_dev_enter() before the firmware idle state to avoid retrying
  autosuspend after the device has been unplugged.
- Link to v4: https://patch.msgid.link/20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com

Tested on SpacemiT K3 (PowerVR Rogue BXM-4-64) by running vulkaninfo
repeatedly in a loop. Without this change the device intermittently
stayed runtime-active after the last user went away, because the
firmware had not yet reached ROGUE_FWIF_POW_IDLE when the idle check
ran. With the change the device reliably suspends.

Changes in v4:
- Inline pvr_power_device_shutdown() into pvr_remove() and drop the
  interface; move drm_dev_enter() into pvr_power_device_off().
- Destroy the job and free-list ID arrays after pvr_device_fini(), so
  they outlive the IRQ handler when power-off fails.
- Guard the fwif_sysdata access in pvr_power_is_idle() with initialised.
- Add the missing Fixes tag and the K3 reproduction steps.
- Link to v3: https://patch.msgid.link/20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com

Changes in v3:
- Factor the shared power-off sequence out of the runtime suspend callback.
- On driver removal, disable runtime PM and bypass the firmware idle check.
  Power off the GPU before destroying the job and free-list ID arrays.
- Link to v2: https://patch.msgid.link/20261111-img-pm-autosuspend-v2-1-427689f6f2f9@linux.spacemit.com

Changes in v2:
- Move the pvr_power_is_idle() check into pvr_power_device_suspend()
  and return -EBUSY after pm_runtime_mark_last_busy().
- Drop pvr_power_device_idle() and pass NULL in RUNTIME_PM_OPS().
- Link to v1: https://patch.msgid.link/20261029-img-pm-autosuspend-v1-1-26851840a34e@linux.spacemit.com
---
 drivers/gpu/drm/imagination/pvr_device.h |  3 +++
 drivers/gpu/drm/imagination/pvr_drv.c    |  3 ++-
 drivers/gpu/drm/imagination/pvr_power.c  | 24 ++++++++++++++----------
 drivers/gpu/drm/imagination/pvr_power.h  |  1 -
 4 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index d51c57cf933..f0a1a197174 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -315,6 +315,9 @@ struct pvr_device {
 	 */
 	bool lost;
 
+	/** @removing: Skip the firmware idle check during device removal. */
+	bool removing;
+
 	/**
 	 * @reset_sem: Reset semaphore.
 	 *
diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
index 5c965ef0274..a8204923a73 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.c
+++ b/drivers/gpu/drm/imagination/pvr_drv.c
@@ -1475,6 +1475,7 @@ static void pvr_remove(struct platform_device *plat_dev)
 	xa_destroy(&pvr_dev->job_ids);
 	xa_destroy(&pvr_dev->free_list_ids);
 
+	WRITE_ONCE(pvr_dev->removing, true);
 	pm_runtime_suspend(drm_dev->dev);
 	pvr_device_fini(pvr_dev);
 	drm_dev_unplug(drm_dev);
@@ -1516,7 +1517,7 @@ static const struct of_device_id dt_match[] = {
 MODULE_DEVICE_TABLE(of, dt_match);
 
 static const struct dev_pm_ops pvr_pm_ops = {
-	RUNTIME_PM_OPS(pvr_power_device_suspend, pvr_power_device_resume, pvr_power_device_idle)
+	RUNTIME_PM_OPS(pvr_power_device_suspend, pvr_power_device_resume, NULL)
 };
 
 static struct platform_driver pvr_driver = {
diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index eb4b6ecdf4f..51f5a40fccd 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -378,6 +378,20 @@ pvr_power_device_suspend(struct device *dev)
 	if (!drm_dev_enter(drm_dev, &idx))
 		return -EIO;
 
+	/* Removal must still be able to request a forced firmware idle. */
+	if (!READ_ONCE(pvr_dev->removing) && READ_ONCE(pvr_dev->fw_dev.initialised) &&
+	    !pvr_power_is_idle(pvr_dev)) {
+		/*
+		 * The firmware has not drained the GPU yet. Refresh last_busy so
+		 * the PM core reschedules the autosuspend and retries this callback
+		 * until the firmware becomes idle.
+		 */
+		pm_runtime_mark_last_busy(dev);
+		drm_dev_exit(idx);
+
+		return -EBUSY;
+	}
+
 	if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
 		err = pvr_power_fw_disable(pvr_dev, false, true);
 		if (err)
@@ -427,16 +441,6 @@ pvr_power_device_resume(struct device *dev)
 	return err;
 }
 
-int
-pvr_power_device_idle(struct device *dev)
-{
-	struct platform_device *plat_dev = to_platform_device(dev);
-	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
-	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
-
-	return pvr_power_is_idle(pvr_dev) ? 0 : -EBUSY;
-}
-
 static int
 pvr_power_clear_error(struct pvr_device *pvr_dev)
 {
diff --git a/drivers/gpu/drm/imagination/pvr_power.h b/drivers/gpu/drm/imagination/pvr_power.h
index c34252bda07..7d8df45c7b1 100644
--- a/drivers/gpu/drm/imagination/pvr_power.h
+++ b/drivers/gpu/drm/imagination/pvr_power.h
@@ -18,7 +18,6 @@ bool pvr_power_is_idle(struct pvr_device *pvr_dev);
 
 int pvr_power_device_suspend(struct device *dev);
 int pvr_power_device_resume(struct device *dev);
-int pvr_power_device_idle(struct device *dev);
 
 int pvr_power_reset(struct pvr_device *pvr_dev, bool hard_reset);
 

---
base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
change-id: 20261029-img-pm-autosuspend-7772d83416f7

Best regards,
--  
Baihui Liang <liangbaihui@linux.spacemit.com>

