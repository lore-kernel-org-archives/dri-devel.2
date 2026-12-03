Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC48E606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=f+c1q7k4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49978112581;
	Thu,  3 Dec 2026 10:16:44 +0000 (UTC)
Received: from bg1.exmail.qq.com (bg1.exmail.qq.com [114.132.67.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E06A8112581;
 Thu,  3 Dec 2026 10:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1796292920;
 bh=EvmntQIb6IkNABysl2OPLpQr1ju5EXMkLPn/ukwHBzw=;
 h=From:Date:Subject:MIME-Version:Message-Id:To;
 b=f+c1q7k41bZO5Zme2kMiB4BkcE4WEP/nc1ucTknAzSZ5WgTVPPWBXIJRp+ss8tGFa
 tv1HFd5yl19BDw7DzMNvJPXfAP9gNWyP2UigVCVcudcM3+OiZHKA0BBnViZUjgaBBp
 X60j5lxkU0xv/oQzE06Iqf61EO0lXrklUxTcmOAY=
X-QQ-mid: esmtpsz18t1796292919t01c76206
X-QQ-Originating-IP: ILLK/+Vpmo7iBD7BSc/T7LLRF/hlX7QUMv0nD5AdyKc=
Received: from LT-LIANGBAIHUI.dc.com ( [120.237.158.181])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 03 Dec 2026 18:15:16 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14687031345031812472
EX-QQ-RecipientCnt: 14
From: Baihui Liang <liangbaihui@linux.spacemit.com>
Date: Thu, 03 Dec 2026 18:15:15 +0800
Subject: [PATCH v4] drm/imagination: re-check firmware idle state before
 runtime suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com>
X-B4-Tracking: v=1; b=H4sIADJBEWsC/33NTQ6CMBAF4KuQri2h09qCK+9hXFSYwhj5CQWCM
 dzdogtdoLN7yZvvPZjHntCzQ/RgPU7kqW1CULuI5ZVtSuRUhMwgAS0SyDjVJe9qbseh9aPvsCm
 4MQaKVCqhnWHhsevR0fxCT+d39uPlivmwSmujIj+0/f21Oom193dgElxw0OlepCqxUuHxRs04x
 76zOdY0xHlbs3Vpgo8VbtOCYCkwOs2cduCyn5b8ssBsWjJY0uo9IkCRXWDTWpblCc1rkldnAQA
 A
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796292917; l=8397;
 i=liangbaihui@linux.spacemit.com; s=20261015; h=from:subject:message-id;
 bh=TVAicS4knf6w3DcgcoNd1ANXuAW/vW+pfoRq3Kfjj3U=;
 b=jo1r6hda/gbHQFIwWACIDVM6yVnmVR6wx9r4V5sh8EwZYRc35AL2b+5+kftGczLGJ+MUzMQY0
 nCEsREOfLeiA9p6yJDj82Oc55/3tKhcqUW8eApVT10qWmB6NMkz9oLO
X-Developer-Key: i=liangbaihui@linux.spacemit.com; a=ed25519;
 pk=L9Pa1YBHFuJrRPNu/FfSW/likBvv9j2dUrR3r+YyJ5M=
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MorwW1vbY5CiVN+OCdxkObDV4ap+gC2UUtCD+5L1b6WMM9gOvARONGm2
 PBxjBX03VH5jc91yQBF4H3CI3H7Zlu8hJv/qqaCf3Kf3ekyKu3nMD0ileK9xyCHywoG2WrS
 WZP2sRPk6UDb8NFu/S+7YHvjUoShzXr8Tl45ozI4Q0UuhXwV+s66SyX+HR9K28XDRo8NGJn
 Sma9zn2DSDmF6j/m852XLxWr+5TMrquIKFBwygPJPgU7xANkc2rYco7bAadhPDalgffuAkq
 ppPSXiyV3pNGsRK6DdckWkUR9quO/zrpuSY3BL3G59QGWySD34PaseV4GWjVMibDSL1EELU
 gXo3mAidCdSFn67/twDDSCEV0ie05j3xCd9Jq/LWMx7u/Hzk7aEAiALhH6CgmqEQYYYaUan
 IpfOs3u+f0AEgJW8PeqNuG7f7zCGrUOQF/LFDFZ+sWM/kqXiXY402KHvq3XIa1up/PGxQRN
 Zu3PlF6SWYNSaXY+UdEmHnJFhxjLVYroFrPPG69+abIIwUdZTYC6Wr0NaTSlmb8YJq9YzRv
 vxOrGFov21F3w8q9rCTnKV+GKGy6bLtHjh5wZiU7AQg+gyDzDX23qJ9nrWff6o0ms5L4Hl6
 t4/R2G9ivM/orWQoQ9cWXKs9ioSPGQCGheFyaE8stS5Gdia9SIYJuWuEGmjTK0aVa9dFfL2
 UnJVaFY4mlO1+vXTxKhCuFPIXe14XQIZzNMCJTTfw3FjDEz6nc9Xga6H0h4SFPfdq8zCCdZ
 6kP5dp5R435SXDajHbehDZy2cAnEiMrrift61w6s1LczKmYhJmfymkxwjdwptJWJDN0xf42
 WTzphIS1dY2QV7WYYpVcNJ/YX/afS6/d2en+Aqwo7D8gRARRNV3hy59p0BM9AKdI/PF41Ij
 g2LGZXqf14cKFS5M2BqSFp8sHwoQaerpm2fPXNS/BkamtV/8Ha42zr3hu6ABbnESXThtjvT
 z2X9f3IFwt8afMnPUsTfWw7uer6cJdWeZhZodB9fbK1J4qHL7ZEzw+NfnMk4YTJBM/lM6oH
 1B28BOcDwb6Rhfpobmox/LogZ8n7RY8mtNOyfxFgkgGeRLnr6AwNuMEsZDmqOTJVa/+5abe
 A5me2ZQocX/hJw6trLxFTPBsh6r4a9OuEk3jGDnSwuT
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Factor the power-off sequence into a helper and call it from the
removal path with runtime PM disabled, bypassing the idle check.
Power off before destroying the job and free-list ID arrays, since
the IRQ handler can still process firmware commands during shutdown
and look up free-list IDs.

Fixes: 727538a4bbff ("drm/imagination: Implement power management")
Signed-off-by: Baihui Liang <liangbaihui@linux.spacemit.com>
---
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
 drivers/gpu/drm/imagination/pvr_drv.c   | 28 +++++++++++++++++---
 drivers/gpu/drm/imagination/pvr_power.c | 47 +++++++++++++++++++++------------
 drivers/gpu/drm/imagination/pvr_power.h |  2 +-
 3 files changed, 55 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
index 5c965ef0274..36ba30f859b 100644
--- a/drivers/gpu/drm/imagination/pvr_drv.c
+++ b/drivers/gpu/drm/imagination/pvr_drv.c
@@ -24,6 +24,7 @@
 #include <drm/drm_file.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_ioctl.h>
+#include <drm/drm_print.h>
 
 #include <linux/err.h>
 #include <linux/export.h>
@@ -1469,19 +1470,38 @@ static void pvr_remove(struct platform_device *plat_dev)
 	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
 	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
 
+	pm_runtime_disable(drm_dev->dev);
+
 	WARN_ON(!xa_empty(&pvr_dev->job_ids));
 	WARN_ON(!xa_empty(&pvr_dev->free_list_ids));
 
-	xa_destroy(&pvr_dev->job_ids);
-	xa_destroy(&pvr_dev->free_list_ids);
+	/*
+	 * Power the device off before teardown. If this fails the IRQ may remain
+	 * enabled and its handler can still process firmware commands and look
+	 * up free-list IDs, so the ID arrays must outlive pvr_device_fini(),
+	 * which releases the IRQ.
+	 */
+	if (!pm_runtime_status_suspended(drm_dev->dev)) {
+		int err = pvr_power_device_off(pvr_dev);
+
+		if (!err)
+			pm_runtime_set_suspended(drm_dev->dev);
+		else
+			drm_err(drm_dev, "Failed to power the device off (%d)\n", err);
+	}
 
-	pm_runtime_suspend(drm_dev->dev);
 	pvr_device_fini(pvr_dev);
 	drm_dev_unplug(drm_dev);
 	pvr_watchdog_fini(pvr_dev);
 	pvr_queue_device_fini(pvr_dev);
 	pvr_context_device_fini(pvr_dev);
 	pvr_power_domains_fini(pvr_dev);
+
+	/* The IRQ is gone now, so the handlers can no longer look these up. */
+	xa_destroy(&pvr_dev->job_ids);
+	xa_destroy(&pvr_dev->free_list_ids);
+
+	pm_runtime_enable(drm_dev->dev);
 }
 
 static const struct pvr_device_data pvr_device_data_manual = {
@@ -1516,7 +1536,7 @@ static const struct of_device_id dt_match[] = {
 MODULE_DEVICE_TABLE(of, dt_match);
 
 static const struct dev_pm_ops pvr_pm_ops = {
-	RUNTIME_PM_OPS(pvr_power_device_suspend, pvr_power_device_resume, pvr_power_device_idle)
+	RUNTIME_PM_OPS(pvr_power_device_suspend, pvr_power_device_resume, NULL)
 };
 
 static struct platform_driver pvr_driver = {
diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index eb4b6ecdf4f..857e0c5cc0e 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -152,6 +152,10 @@ pvr_power_fw_enable(struct pvr_device *pvr_dev, bool rpm_resume)
 bool
 pvr_power_is_idle(struct pvr_device *pvr_dev)
 {
+	/* Nothing to drain before the firmware is up, or after it is gone. */
+	if (!READ_ONCE(pvr_dev->fw_dev.initialised))
+		return true;
+
 	/*
 	 * FW power state can be out of date if a KCCB command has been submitted but the FW hasn't
 	 * started processing it yet. So also check the KCCB status.
@@ -367,12 +371,10 @@ const struct pvr_power_sequence_ops pvr_power_sequence_ops_pwrseq = {
 };
 
 int
-pvr_power_device_suspend(struct device *dev)
+pvr_power_device_off(struct pvr_device *pvr_dev)
 {
-	struct platform_device *plat_dev = to_platform_device(dev);
-	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
-	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
-	int err = 0;
+	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
+	int err;
 	int idx;
 
 	if (!drm_dev_enter(drm_dev, &idx))
@@ -381,17 +383,38 @@ pvr_power_device_suspend(struct device *dev)
 	if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
 		err = pvr_power_fw_disable(pvr_dev, false, true);
 		if (err)
-			goto err_drm_dev_exit;
+			goto out;
 	}
 
 	err = pvr_dev->device_data->pwr_ops->power_off(pvr_dev);
 
-err_drm_dev_exit:
+out:
 	drm_dev_exit(idx);
 
 	return err;
 }
 
+int
+pvr_power_device_suspend(struct device *dev)
+{
+	struct platform_device *plat_dev = to_platform_device(dev);
+	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
+	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
+
+	if (!pvr_power_is_idle(pvr_dev)) {
+		/*
+		 * The firmware has not drained the GPU yet. Refresh last_busy so
+		 * the PM core reschedules the autosuspend and retries this callback
+		 * until the firmware becomes idle.
+		 */
+		pm_runtime_mark_last_busy(dev);
+
+		return -EBUSY;
+	}
+
+	return pvr_power_device_off(pvr_dev);
+}
+
 int
 pvr_power_device_resume(struct device *dev)
 {
@@ -427,16 +450,6 @@ pvr_power_device_resume(struct device *dev)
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
index c34252bda07..54c3ebd7fcd 100644
--- a/drivers/gpu/drm/imagination/pvr_power.h
+++ b/drivers/gpu/drm/imagination/pvr_power.h
@@ -16,9 +16,9 @@ void pvr_device_lost(struct pvr_device *pvr_dev);
 
 bool pvr_power_is_idle(struct pvr_device *pvr_dev);
 
+int pvr_power_device_off(struct pvr_device *pvr_dev);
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

