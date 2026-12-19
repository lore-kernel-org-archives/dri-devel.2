Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74556606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXkCIsza
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC4D610E31C;
	Sat, 19 Dec 2026 05:33:04 +0000 (UTC)
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCC0910E04F
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:32:52 +0000 (UTC)
Received: by mail-oi2-f6.google.com with SMTP id
 5614622812f47-545a4fb8d5dso701157b6e.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797658372; x=1798263172; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vg/iPz02gVgYQUFvMW8nRXjUWE6uEaSLMOHH0OCbmk8=;
 b=YXkCIszaRWfD0UGe02YPga5yDuqxJHXC60jUSPhmN5IJCkpNKrAtyxFR2K6ep4TKi/
 7t0j7zCDphkZbnPDm/1FMo5rGk5v/8oa8K6qrf6ed0eqHYaNZXwByHnquFLN/5qsU7li
 LFQZ8fW4WBNyHpK98lHo5MNpLwl9UHvFS8funJBAqLG/wYhRVQhGy3OOqosNbs75pizu
 pLN9C68MfqVyAqF7xkVyeDWC8d0gpH7KCoPtH5FExyixYu7FgSV9zS0L82C+cVYNLMNN
 aFiygDFhJPJjxUNKo1ri0OjbDMmgzkXc4mFpjt8MImnju6cc4jlaGXIAe16SV+/FuD8u
 v7Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797658372; x=1798263172;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vg/iPz02gVgYQUFvMW8nRXjUWE6uEaSLMOHH0OCbmk8=;
 b=VCTz/uMGpC4FbZk9Cl2mzZCuUrKVOZKewcmFnLW/UkOEhjW093ZigKN3alNa49JhIs
 oCHZl29r7b9jd/MxSzJaArhwpvKel4hIjAMQxTXNqLXRyxqzXVponHSUGpcDiTH0+5dN
 J9zt4YrzL6HogZPuPk9wQCKRTsgN/aYPl65GXASM9vSA5wi/n8cnrplFpoD5Q+z0myG2
 wHSMTd+c0rfOOyAqZ9uQlfjceHe2TgyrwiWMidwDEnXGxfMH6oo4DXerdrH+nqDWzd8n
 Nctz6B6SpIH/5Iqw81rNFVutmflz1FEpPipU36Em72kydyXYLIrBrLRSpIjvVjOfjVLP
 Vi8w==
X-Forwarded-Encrypted: i=1;
 AL+hErGtZhLDGvJNTrXZM/ammde+6tcvjE4OwaSm3Vhz63moFMWOF0RsEZim7zB+fBCHZhqjBqrtymsXiV0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHb3O4Shh0L9Q8BWaSH3n+B8guF7d6v/H9Ef/eb+Ydy2j+dX2lI
 Qenv5HHJlUfAPcOwWuCnP60cGT52zgyar1n097H0Cgnz4AjtUSzCR9BO
X-Gm-Gg: AZFdTZc0N+u9C1AM0owDJNwLilGlSPlfbuCtjCvK8Qj7QNxh0dD8p8IUjE2XlsNENrF
 AkKhshchM/g++d6CnE1sk6l8+wzZxGfFa1dtyMtAxhfTQJzs+A+bRRlyAnj647xLYSzJsoCTKvn
 EXJMfRg6ckHSHmWZMPbfVZUPwRlD9D70snOOIj3PAXsJ5EhgPMRfC1/dja5qfQSe8h/EO9U0800
 DiUjhJQTsxnn4JvWABr5yavebvnFnhxT/SLkXTOpEooYosrcMZT4pg74/CtsEzTqfqEQS97VTOE
 S3vfOtuZBqk7ZLzFdUIcT/W5kARN/kcMi/2OZ7OAQKhyU4o0HF04Rgx9Cti9HMRPy0aGYUBn66z
 FfTHnpiWGEDA8NU9MJvwB1Q0avBbU2i/WAdfGUTmEcWvibOUZx7+vstxaWrcuMoW4LDUIOoTjSo
 03cc2kG/sSv9XR3JKwIj24rtj72VwGsPQpXr0Xo33qysK09u7hsCWIls+nBSXjthhTRQG5Q4uVs
 ka+A7eEAP6LjNIJNoPPXqAclyKYN0AmJERNF2pwMn93M06g+rVyLmlIWyxvhdPylqc8AZsAVOsy
 tx4sjozBSo8IOmkO8VfscL4LjevxEFZOw4ubwRO98yfo0Dg=
X-Received: by 2002:a05:6808:1b90:b0:4d6:9283:1dec with SMTP id
 5614622812f47-5856de4c21amr389839b6e.58.1797658371840; 
 Fri, 18 Dec 2026 21:32:51 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 21:32:51 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:32:40 -0600
Subject: [PATCH v2 4/4] drm/imagination: Do the FW-requested soft reset
 outside the IRQ thread
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-4-eb74ddfaa7a7@gmail.com>
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=4080;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=f0s/glbJmjN+feuKhb9AY+C9jNIXEV2NQe7F3xHPH5M=;
 b=cq+2wy81MJfhEkQZnTT1H77kfAg6ztGCXX0B5bQ5niamJj+ej5CNQDbrR04mt2ssMDUtO8CSN
 9go5fd+jFY1DqV56Nx5l36+gouaX5LnVdkFwQ/0Mn+KchBiIyA0Ligj
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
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

The threaded IRQ handler runs the soft reset the firmware asks for, which
takes reset_sem. A hard reset holds reset_sem while disable_irq() waits
for that handler, so the two can deadlock. Run the soft reset from a work
item, where it can wait for the handler.

Fixes: cc1aeedb98ad ("drm/imagination: Implement firmware infrastructure and META FW support")
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_ccb.c    |  3 ++-
 drivers/gpu/drm/imagination/pvr_device.c | 12 ++++++++++++
 drivers/gpu/drm/imagination/pvr_device.h |  3 +++
 drivers/gpu/drm/imagination/pvr_power.c  | 11 +----------
 4 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_ccb.c b/drivers/gpu/drm/imagination/pvr_ccb.c
index e408df74853d..67b6e39645cc 100644
--- a/drivers/gpu/drm/imagination/pvr_ccb.c
+++ b/drivers/gpu/drm/imagination/pvr_ccb.c
@@ -143,7 +143,8 @@ process_fwccb_command(struct pvr_device *pvr_dev, struct rogue_fwif_fwccb_cmd *c
 
 	switch (cmd->cmd_type) {
 	case ROGUE_FWIF_FWCCB_CMD_REQUEST_GPU_RESTART:
-		pvr_power_reset(pvr_dev, false);
+		/* A hard reset waits for this handler with reset_sem held. */
+		queue_work(pvr_dev->sched_wq, &pvr_dev->fw_restart_work);
 		break;
 
 	case ROGUE_FWIF_FWCCB_CMD_FREELISTS_RECONSTRUCTION:
diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/imagination/pvr_device.c
index 35eaa54f75ed..d54189e357bb 100644
--- a/drivers/gpu/drm/imagination/pvr_device.c
+++ b/drivers/gpu/drm/imagination/pvr_device.c
@@ -272,6 +272,14 @@ static void pvr_device_safety_irq_init(struct pvr_device *pvr_dev)
 		num_ecc_rams > 0 || PVR_HAS_FEATURE(pvr_dev, watchdog_timer);
 }
 
+static void
+pvr_fw_restart_worker(struct work_struct *work)
+{
+	struct pvr_device *pvr_dev = container_of(work, struct pvr_device, fw_restart_work);
+
+	pvr_power_reset(pvr_dev, false);
+}
+
 /**
  * pvr_device_irq_init() - Initialise IRQ required by a PowerVR device
  * @pvr_dev: Target PowerVR device.
@@ -288,6 +296,7 @@ pvr_device_irq_init(struct pvr_device *pvr_dev)
 	struct platform_device *plat_dev = to_platform_device(drm_dev->dev);
 
 	init_waitqueue_head(&pvr_dev->kccb.rtn_q);
+	INIT_WORK(&pvr_dev->fw_restart_work, pvr_fw_restart_worker);
 
 	pvr_device_safety_irq_init(pvr_dev);
 
@@ -317,6 +326,9 @@ pvr_device_irq_init(struct pvr_device *pvr_dev)
 static void
 pvr_device_irq_fini(struct pvr_device *pvr_dev)
 {
+	/* The IRQ handler queues fw_restart_work, so stop it first. */
+	disable_irq(pvr_dev->irq);
+	cancel_work_sync(&pvr_dev->fw_restart_work);
 	free_irq(pvr_dev->irq, pvr_dev);
 }
 
diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index 80a112944028..c117a9936bb0 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -337,6 +337,9 @@ struct pvr_device {
 	/** @sched_wq: Workqueue for schedulers. */
 	struct workqueue_struct *sched_wq;
 
+	/** @fw_restart_work: Work item for the soft reset requested by the FW. */
+	struct work_struct fw_restart_work;
+
 	/**
 	 * @ctx_list_lock: Lock to be held when accessing the context list in
 	 *  struct pvr_file.
diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
index c7c160913d7c..594302bfcef7 100644
--- a/drivers/gpu/drm/imagination/pvr_power.c
+++ b/drivers/gpu/drm/imagination/pvr_power.c
@@ -529,16 +529,7 @@ pvr_power_reset(struct pvr_device *pvr_dev, bool hard_reset)
 	}
 
 	/* Disable IRQs for the duration of the reset. */
-	if (hard_reset) {
-		disable_irq(pvr_dev->irq);
-	} else {
-		/*
-		 * Soft reset is triggered as a response to a FW command to the Host and is
-		 * processed from the threaded IRQ handler. This code cannot (nor needs to)
-		 * wait for any IRQ processing to complete.
-		 */
-		disable_irq_nosync(pvr_dev->irq);
-	}
+	disable_irq(pvr_dev->irq);
 
 	do {
 		if (hard_reset) {

-- 
2.56.1

