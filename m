Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFB8606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tx7Y49Nr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65AE910FD7C;
	Tue, 15 Dec 2026 10:44:39 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBB3410E2BB
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:38 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso299044f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331417; x=1797936217; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eOS1Sue4DxESdUxz/5j+ogCQMIWCM2nu8hRyJJxw9FE=;
 b=Tx7Y49NrKqWwYGc/pur+9uxVo+k7TeLWx2K/peEGkiYm/1EcYx+PAY67qlGEDL2Vl7
 d01pAj/jWuJcU+ITPH3En8/K8n4J0QuljebPzEkSDl/DyvVNQyukt83DNs45cGXsvk0Z
 dv6JnMEaRQAa/FrQ6hc12g0DyPJRV+H5/T0fyECPwibRrFwLDsl1ClbCs8+HaxyrLyQg
 79EtIsz6PGegjbRK2syfpnm3e8mURHf2kile74gpQU8fHNxf7p64riVwkPGyNpqAkZ9t
 QAAHECKD8RyO366ddfAMVqrbVn978jRLCLk3wqcjOGUfVNR0R3OUzCS0D4PO2qzLb53u
 VHzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331417; x=1797936217;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eOS1Sue4DxESdUxz/5j+ogCQMIWCM2nu8hRyJJxw9FE=;
 b=L/2pxwzvz2KDjLhSSjj75ZrFhI+KQxDw9VY68DoaJLJB7CJYJah8DtNJI/pttX6EA5
 ak1T1/Cb8AK+6drfszzCXEv4n/y7wfuiUC1GXILZSJyQHyk0mtfJ4jeEAl9UFsxBfhL+
 b/74PD/PL100bmnNl4FXu1NJVAIfeMWIqFICLS9TFEloZ5t6BGemW9/uGjtvHsEi+tyL
 9hgbRezg+xZ63UlgV05G5YbIznqXwQSj/BRGaAg5ENZnkIS9T5i7l1d3ZIxSRpm7aMKi
 /FP7cJCaNmTfy7KeGcRH10/r1W/aiIimiIl5ypT6nWRNcPm9Mmqh8ZbVfZt77x4oJfuX
 /STg==
X-Forwarded-Encrypted: i=1;
 AL+hErGodE8X+Iq307dypBE8gX3jykUsstAmqvHSbAEQrEF3SxUdgjtCazbHk9TBlTElIT0i3YMg/vUJLZs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEdlh9ntY0oVwMbglPqwd13FKWrr6mXaVoOnRoAzssRiBOg+pHV
 TEjzk8uhSUZqMSsflivfbmcPKrS3fSp9fiSgvqcbO0px4x50tdWFT1vL
X-Gm-Gg: AZFdTZcdxoa1WlgvwDBaAw/g583QbIgCnGpyPf1Xpuuf8f8iBnsRaHALCEzWvft/UN/
 jJu8upNXlrnBTJAak2X7lDv91kGoLT7S3cxXkqRaPCENmjISHlGdMIW1W9OtzyK5lp4iYkYdtnI
 uJE+3xN19Uf3ozsZcV0RVJyhUkQ5UDojx6On66NpWxXgFdzGiTJSXokniF6kGKnlr1iRMAR8sI4
 jmtm0ZsjxH5gwo47VT0QDgONju+w/Cegvj6OSxXzIGAU1+C3VHjGrFQYINhTJGIXwudnz9vTMg0
 N9bHltZVreGwkV9zbLR8hi+XM/UksGKZUdNNLJFZe6N9hmnY3PMyw+iAGocyWuGpGkp7LGYbIeW
 mM1lALBXQjsrVROwQr/N57VAlRd0bpCh5ulOLAUPRzCryLR+Q+3gjt4dV+RCCLRenVJyARxtO07
 6YLUrQY3BTyil1HpDOvDEfu0Bxo/4PviaRjzEAFHgOVk6LsQ3IhffBkJqLiIRl0IFoLlz40HBS8
 3UUA0b1IZixVtLLvCAvjRMQajhyikiglhqZpTXnkRnBlC+yXfWxT9SUGLxmjwhX5mp67BnEAF3o
 KE4RQmxN8e+3R4YIhiv/LO/zNCNzNNLsst6L6FbrPrRT+C4A99IAKRjbkFPsFJXu0eIXW25vUgw
 =
X-Received: by 2002:a05:6000:27c5:10b0:4e2:a600:c3f9 with SMTP id
 ffacd0b85a97d-4e92530baa1mr2271308f8f.27.1797331417120; 
 Tue, 15 Dec 2026 02:43:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:36 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 05/15] accel: rocket: Keep the IOMMU domain attached across
 jobs
Date: Tue, 15 Dec 2026 11:43:22 +0100
Message-Id: <20261215104332.1959585-6-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

From: Midgy BALON <midgy971@gmail.com>

Attach the job's IOMMU domain only when it differs from the one already
attached. Re-attaching per job toggles the rk_iommu stall/reset
handshake on an idle NPU MMU, which is slow and noisy; keep the domain
attached across jobs instead. On reset, drop the attached domain to
force the next job to re-attach and reprogram the page-table base.

Adapted to v7.4-rc4's job->vm->domain (struct iommu_domain *) instead
of v4's rocket_iommu_domain wrapper.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 13 ++++++++++++-
 drivers/accel/rocket/rocket_core.h |  1 +
 drivers/accel/rocket/rocket_job.c  | 30 +++++++++++++++++++++++++-----
 3 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index 336354524..c8cbb96e0 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -13,6 +13,7 @@
 #include <linux/reset.h>
 
 #include "rocket_core.h"
+#include "rocket_drv.h"
 #include "rocket_job.h"
 
 int rocket_core_init(struct rocket_core *core)
@@ -116,9 +117,19 @@ void rocket_core_fini(struct rocket_core *core)
 {
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
+
+	/*
+	 * Stop the scheduler before tearing down the IOMMU so an in-flight
+	 * job can no longer touch the (about to be detached) domain.
+	 */
+	rocket_job_fini(core);
+
+	if (core->attached_domain) {
+		iommu_detach_group(NULL, core->iommu_group);
+		core->attached_domain = NULL;
+	}
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index db5f9a8a0..5a600bec2 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -68,6 +68,7 @@ struct rocket_core {
 	struct reset_control_bulk_data resets[2];
 
 	struct iommu_group *iommu_group;
+	struct iommu_domain *attached_domain;
 
 	struct mutex job_lock;
 	struct rocket_job *in_flight_job;
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 10ed89725..ccd46ad59 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -11,6 +11,7 @@
 #include <linux/interrupt.h>
 #include <linux/overflow.h>
 #include <linux/iommu.h>
+#include <linux/kref.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -349,9 +350,22 @@ static struct dma_fence *rocket_job_run(struct drm_sched_job *sched_job)
 	if (ret < 0)
 		goto err_put_fences;
 
-	ret = iommu_attach_group(job->vm->domain, core->iommu_group);
-	if (ret < 0)
-		goto err_put_pm;
+	/*
+	 * Attach the job's IOMMU domain only when it differs from the one
+	 * already attached. Re-attaching per job toggles the rk_iommu
+	 * stall/reset handshake on an idle NPU MMU, which is slow and
+	 * noisy; keep the domain attached across jobs instead.
+	 */
+	if (core->attached_domain != job->vm->domain) {
+		if (core->attached_domain)
+			iommu_detach_group(NULL, core->iommu_group);
+
+		ret = iommu_attach_group(job->vm->domain, core->iommu_group);
+		if (ret < 0)
+			goto err_put_pm;
+
+		core->attached_domain = job->vm->domain;
+	}
 
 	scoped_guard(mutex, &core->job_lock) {
 		core->in_flight_job = job;
@@ -388,7 +402,6 @@ static void rocket_job_handle_irq(struct rocket_core *core)
 				return;
 			}
 
-			iommu_detach_group(NULL, core->iommu_group);
 			dma_fence_signal(core->in_flight_job->done_fence);
 			pm_runtime_put_autosuspend(core->dev);
 			core->in_flight_job = NULL;
@@ -436,7 +449,14 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	 */
 	rocket_core_reset(core);
 
-	iommu_detach_group(NULL, core->iommu_group);
+	/*
+	 * The reset wipes the IOMMU page-table base, so drop the attached
+	 * domain to force the next job to re-attach and reprogram it.
+	 */
+	if (core->attached_domain) {
+		iommu_detach_group(NULL, core->iommu_group);
+		core->attached_domain = NULL;
+	}
 
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
-- 
2.39.5

