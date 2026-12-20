Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AA6606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xYPSd1as
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3171E10E881;
	Mon, 21 Dec 2026 08:36:11 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B5B510E6E0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 16:26:55 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso184091f8f.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 08:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797784013; x=1798388813; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DkKJULpToepAvMZkR26Uxvc5vjNDlTg52YLy5vz48ek=;
 b=xYPSd1as27lEQovG5r+q2JztH9zXoGhzDjuCZHFdDbOnbJ/TNb7jXcxuEua/5Gbsfv
 5w2gjzhbTRk7zmAaqBuWwqmdQnsAgnBmM/wDVEalyOHdYEPsRGaKHfWGiEKS+ehu2S1B
 ypOiIFeonVTGBMkA9OFN9FRZ5pwCYVMJdqESGcqFS3aOrm1fjYklH+V/x5BI1dYCZHdx
 +bxYDxjp8jnmVXWoX1UurBRNd1ibPTC63kT4CqsrypAWTNMs17Ikce3UtNO64iP3x2Vg
 V8mWkD+8+bhYgxhtTGsDiUEsez6z+NB9SrKLUYU38jzOmxp0GCYHFuIE0Be5HqIZDESg
 olVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797784013; x=1798388813;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DkKJULpToepAvMZkR26Uxvc5vjNDlTg52YLy5vz48ek=;
 b=sPwkNbf3ly6lhISMNMMLRLM9Gady8GIbSumf8VUxlOXVHpoHUQkEcf3bpZ9i/I/XJ3
 FOKX3MJrChoKoAkHL9bvK6u/pRPyiTKxqX9e2ZbE5tiX4bxS90/RkpHQI2ksCO79NO4A
 tVmC2IFvCdSLWrGLYRcKrNaB5qbSHsTwnRgxeDXE5c+Eal+r3kobbiegg4sSFlbeXErz
 dkTzX4lygvLa5QqF4T1mepJrL8b8WU1AKTepHJnSX5duRlcI+BpE9zDoArY/W5jJYoFc
 k4f79EVehHkDREyQXxikXfAoMdA4Kqgb7WASyt2nvzZktkDalqfLukUGCwPFFbDtCq5B
 tDYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE31u1AZyTpgjyuticpMOmf5I3HwPUAnhk9VjcLbFIbCN4TBrM56v0aWZRiw5jVitjYjAQQsMkWGV8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFKtGV4kKBHZFSlj799oqHXN7VMT61j2Gy3/Aufcr5YXhM04jW3
 5P48G1WPYgPTTMBMOTRl3HjlwcgTCKopPo5tXCFpX07MQjxOMghVFkDV
X-Gm-Gg: AZFdTZftvaHuCozg07zMQeHiNsHWp2XIv2JQLFta2HdPtfCUttbS7cwngbFSpmfBQfa
 3FnuMPzP3Vjr/g1SdJRHh/oAHwWiZ7KLB3FZ3Cp+llIQBwCmWrVtVE3D5+hUVbXHIg3TZwBT3iz
 Lau4knzgdybR72drZ/gauo1dWXRj5+po9m49rE9eBImb3fi/WidMOt3xXvNX7vZIEo8Mh3bZX1X
 uJJy8SRTbB8DNCqw3n2nNTdZcQ5r2XbyUt4RwjDpQ6MbDfRSX+mHXKAmiDiWlbe/87GbraGx0sy
 eHgo2dp4aZhx7NXyOmIk3453tmqYzgQgpjQhnaxukWXtUELh8gR04fxc7gqTtJ7UX4Un2pTJMyq
 S9FU3bz3yVselSOMhWE31b8AcYuNbzxDx4egubeTCDBlYItBhU3HrNvTI4gPLtTsnOQxli6HPax
 Wvd+NmIy52IEd5r7BlzEAlRFgOry4kchqknk9JJw3sXoUl0rVUMrixTjBYdA3MvZLDn27pF+m2n
 1oc16pOb0Bs36HWtndOYIkP5rjWZCEnU2D4a3mrYDh6qzlcnGIkWIMAsv37N1IinYlnN0GhNbFi
 zxa+UHpH+S5ByMJoeSXafYSzUipFpBOuZKEtGZ7jaIzYDHPZ71vDJYi43A+pn1V1zarspVdKCMc
 Zb+J3YANfR5CJlTQctzxlXZRfiC9qp50NVaGmWBQMN/qSnpT4tXGPuacVgJOVi/AQtNIkarbT74
 CEZSLqvfo=
X-Received: by 2002:a05:6000:4516:b0:491:f150:caa7 with SMTP id
 ffacd0b85a97d-4eee4aff738mr5278025f8f.54.1797784013294; 
 Sun, 20 Dec 2026 08:26:53 -0800 (PST)
Received: from fre3dom.speedport.ip
 (p200300e37f19a929575d499d96d557f0.dip0.t-ipconnect.de.
 [2003:e3:7f19:a929:575d:499d:96d5:57f0])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1ccee78sm11138035f8f.48.2026.12.20.08.26.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 08:26:51 -0800 (PST)
From: Javid Rzayev <javid.rzyv@gmail.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 dawid.osuchowski@linux.intel.com
Cc: ogabbay@kernel.org, jacek.lawrynowicz@linux.intel.com,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Javid Rzayev <javid.rzyv@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v2] accel/ivpu: Add PCI shutdown callback
Date: Sun, 20 Dec 2026 17:26:44 +0100
Message-ID: <20261220162644.6857-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver has no shutdown callback so when system shuts down or reboots
NPU stays running and PCI core even wakes it first. So when NPU attached
in to VM, after virsh shutdown or a clean poweroff inside the VM, the
host's FLR on the NPU freezes the whole host.

Add a new PCI shutdown in ivpu_pm.c, same way like
ivpu_pm_reset_prepare_cb. First disabling PM recovery, setting
reset_pending, disabling runtime PM and taking reset_lock, which stays
held so no new jobs can be submitted after shutdown. Then if NPU is not
suspended, preparing for reset and doing shutdown. Current jobs are
aborted at the end, when NPU is already stopped.

Fixes: 35b137630f08 ("accel/ivpu: Introduce a new DRM driver for Intel VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Javid Rzayev <javid.rzyv@gmail.com>
---
Changes in v2:
- Moved shutdown to ivpu_pm.c, based on ivpu_pm_reset_prepare_cb,
  after Sashiko AI review
- Take reset_lock and keep it held, so no new jobs after shutdown
- Disable recovery and runtime PM before stopping NPU
- Skip HW access if NPU is already suspended
- Abort jobs after NPU is stopped, same order as in recovery
- v1: https://lore.kernel.org/all/20261219011055.6522-1-javid.rzyv@gmail.com/

Tested on Arrow Lake NPU 8086:ad1d, host kernel 7.4-rc7, NPU passed
to a KVM guest. Guest kernel without this patch (base bc1673beace7)
hangs the host. With v2: alive 3 out of 3 (2 poweroff, 1 virsh
shutdown), with v1: alive 6 out of 6.

How to reproduce: in the guest run npuload (a small program that
opens /dev/accel/accel0 and creates buffers in a loop) followed by
poweroff right away.

 drivers/accel/ivpu/ivpu_drv.c |  1 +
 drivers/accel/ivpu/ivpu_pm.c  | 20 ++++++++++++++++++++
 drivers/accel/ivpu/ivpu_pm.h  |  1 +
 3 files changed, 22 insertions(+)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..456d52b06944 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -959,6 +959,7 @@ static struct pci_driver ivpu_pci_driver = {
 	.id_table = ivpu_pci_ids,
 	.probe = ivpu_probe,
 	.remove = ivpu_remove,
+	.shutdown = ivpu_pm_shutdown_cb,
 	.driver = {
 		.pm = &ivpu_drv_pci_pm,
 	},
diff --git a/drivers/accel/ivpu/ivpu_pm.c b/drivers/accel/ivpu/ivpu_pm.c
index 9daecee4046e..51a0db5682c7 100644
--- a/drivers/accel/ivpu/ivpu_pm.c
+++ b/drivers/accel/ivpu/ivpu_pm.c
@@ -401,6 +401,26 @@ void ivpu_pm_reset_done_cb(struct pci_dev *pdev)
 	ivpu_dbg(vdev, PM, "Post-reset done.\n");
 }
 
+void ivpu_pm_shutdown_cb(struct pci_dev *pdev)
+{
+	struct ivpu_device *vdev = pci_get_drvdata(pdev);
+
+	disable_work_sync(&vdev->pm->recovery_work);
+	atomic_set(&vdev->pm->reset_pending, 1);
+	pm_runtime_disable(vdev->drm.dev);
+
+	down_write(&vdev->pm->reset_lock);
+	ivpu_stop_job_timeout_detection(vdev);
+
+	if (!pm_runtime_status_suspended(vdev->drm.dev)) {
+		ivpu_prepare_for_reset(vdev);
+		ivpu_shutdown(vdev);
+		pm_runtime_set_suspended(vdev->drm.dev);
+	}
+
+	ivpu_jobs_abort_all(vdev);
+}
+
 void ivpu_pm_init(struct ivpu_device *vdev)
 {
 	struct device *dev = vdev->drm.dev;
diff --git a/drivers/accel/ivpu/ivpu_pm.h b/drivers/accel/ivpu/ivpu_pm.h
index 2f07bb0b43be..32f437a4c13a 100644
--- a/drivers/accel/ivpu/ivpu_pm.h
+++ b/drivers/accel/ivpu/ivpu_pm.h
@@ -34,6 +34,7 @@ int ivpu_pm_runtime_resume_cb(struct device *dev);
 
 void ivpu_pm_reset_prepare_cb(struct pci_dev *pdev);
 void ivpu_pm_reset_done_cb(struct pci_dev *pdev);
+void ivpu_pm_shutdown_cb(struct pci_dev *pdev);
 
 int __must_check ivpu_rpm_get(struct ivpu_device *vdev);
 void ivpu_rpm_put(struct ivpu_device *vdev);

base-commit: bc1673beace7c40712458c6811c2a44363e57333
-- 
2.47.3

