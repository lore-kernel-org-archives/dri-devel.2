Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DA1606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYNnZTNb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5ABB110E09B;
	Sat, 19 Dec 2026 05:27:12 +0000 (UTC)
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com
 [74.125.231.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AC9B10E09B
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:27:06 +0000 (UTC)
Received: by mail-oo2-f10.google.com with SMTP id
 46e09a7af769-8643e3f135bso551881a34.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797658025; x=1798262825; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tePvkPJ2zb+CccFl4abZwqhmqc/448TCY7QgH1nyPuI=;
 b=PYNnZTNb4A24teF4mRG5l6+jPNruZPcZ0Lxl3ikbHHi/HMg9sOEhkqIW40szSu114U
 oVbZP4t+bNSktfYRqwFTHgCAFpO3e8Kg1hLVW8P8QYLtmAS+3N9LZUxywKr56vKyNnat
 YpYoKKP6qPfiUXdIffYjknVleXjexVHsmxSLIvXUiTtVavx45rUvhtBJAwoj1/O/+UtX
 iEnPDANriK5uPr6DwKbknovh44cooQzXwKH4vRUAxHCop15g4sojIkQhwwF+qeQJ15t3
 ZT8KGuE5/hxnRGombKrN21dd1ZHPuGAEuVnsW7WqFC6JIhiW7yu5d/W1patqukYvvoB6
 bVmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797658025; x=1798262825;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=tePvkPJ2zb+CccFl4abZwqhmqc/448TCY7QgH1nyPuI=;
 b=dh8fize/W7vPESl+TBnD2fx5lU3T37LAFTXmfDyQ08oEZECiA15IkM3U7BqqiiGxeR
 7l22T9U1te04lXc1OdcFbSeBeaJ7dvZtzaAkkqMQCe++pKhJQj5oQiOlN/7VUmHonb6X
 tWOWY23azCcYIb9sVAbAfAKPqelypM8oaFad5hw7QeuqNIG/ZfsAUjJcioNaaZJ4rQ8A
 F6Y+vhF973u/tl6WD1GsXwymRlYSjRcB3PEEKsbrGKhUiI+IzhjiS0w/7dJuSTMpZqcR
 kfzeE7mAgfvaaYam9fhr+DZmsHFKjntM07e2He608sKnsuu7wIzz/wJ0MFOe1afGNZpA
 VgTw==
X-Forwarded-Encrypted: i=1;
 AL+hErH2sezam5bvGbXq7v+Y3ku29Y3QzkAs929RqwnFIsUE/Y2vJgEq92ICS7yr1Pazz2xTcSvHbHVuyRI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEv5MhkkbpWzhFp3uYwfWsH8E5NecqbUx262RJiP5IQHBvZde91
 tIp+Di9Y8YW2YgSHWxAmGXn+TXwAXu5+gfppEjkZWBf73KsPXV99ppiQ
X-Gm-Gg: AZFdTZdxx5SYAp9qCP7wcg7KuSlIa+JZrRz1fcAkI5crGRbzBzacS1wlosVLspfwoYJ
 Uln1VKvLu6L+eteubBZ4S+lL/srTXEvIJAOptWWkna31aIs7dzr4dGWqqcqkXjW4zcbNzsp0r+s
 M+jvtV7VsTTAbig+pKeSIvZOMagRBkaTqewejg5cJfMDY0FS4gLLH2sK5wImUQ8My5sbCDLYwup
 W86+6k8Q/UBwsyiBYeGUBNIILku/KPTJQ+MwEAxHBkvL4Omavu4ojU4tRohH+VWWk66yUxW3h+k
 Rg5eKa2ObOP0XZpf2I3e2hD5frpnn0nTJKoffS7eXsrMr/5MeHbIgUSbn8beWuV2sP+n+/js+Go
 blBtqQkx/0Wqm2Q53xnoF/tgoYSlTqMFUBIK6QGUH3vqTjsx2CqdLIuXCHv8znJDpuA30ygiRFA
 y+vOZlp4ZWR1ylh4aIGNw2c39YvjoQdUYzF4YWv5VMjppHmuDlG6MEJCE6HurGKU8VLywSUJbc9
 rh9E33pUw/8cA4uiZxCBmnOUKGVQ0bcUfS2sxpcsiH7Y0MKWa7SaJ/gMNiZFbn2gVXSndiX0OjL
 /cyVK0Z1pa1BpQXjfulIK0X0N+I5MBvSQuHNdVojIc4Mbg==
X-Received: by 2002:a05:6830:410d:b0:814:8259:781e with SMTP id
 46e09a7af769-8664e44015dmr274062a34.1.1797658025176; 
 Fri, 18 Dec 2026 21:27:05 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d203532sm761027a34.23.2026.12.18.21.27.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 21:27:04 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:26:59 -0600
Subject: [PATCH] drm/imagination: Let running jobs finish before unmapping
 on file close
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQqDMAwA0KuUfBtYCivaq4x9VJtpwLUlmTIQ7
 y74LvAOMFZhg+gOUN7FpBaIjjoH05LKzCgZogP/8IGIPOqoG6MtvOZacGv2U05fKTO2XXFaqzF
 mTVKw7wdKRGHw4Qmdg6b8kf99vd7neQF28SPkewAAAA==
X-Change-ID: 20261112-rbrue-sheldon-upstreaming-pvr-close-drain-8891a1169265
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Frank Binns <frank.binns@imgtec.com>, Matt Coster <opensource@mtcoster.net>, 
 Brendan King <brendan.king@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658022; l=3980;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=A/wXAQryzTaub8n1/G6EdtfPMB2l6jBowmcndv0PxA8=;
 b=iMXD8QCWCzQ67uyAfEU4WSqo+McthjOit4IcA0buHVkrR0E1FlqAyl9TuXbkKf4CQfAZamzmB
 AF4jjQtMPQZAh9oBqm/84IF8x4EXNQpA4PxTu7oewiljpbTL+RHU2Xb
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

When a process exits with jobs still running,
pvr_destroy_contexts_for_file() unmaps the memory they use. They fault,
and the GPU reset that follows also kills other clients' jobs. Give them
up to 500 ms to finish first.

Fixes: b04ce1e718bd ("drm/imagination: Break an object reference loop")
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
When an application exits while the GPU is still working for it, the
driver unmaps the memory of its running jobs. They fault, and the GPU
reset that follows disturbs every other client too. This lets the jobs
finish first, for at most 500 ms per closed file.

Tested with clients that exit or are killed while rendering. On an Amazon
Fire TV Stick (3rd generation, MT8695, GE8300) this caused 12 context
resets in 15 runs before and none in 20 runs after. On an Amazon Fire HD
10 (2017, MT8173, GX6250) it was 356 resets before and none after, in 15
runs each.

This patch was developed with the help of an LLM.
---
 drivers/gpu/drm/imagination/pvr_context.c | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_context.c b/drivers/gpu/drm/imagination/pvr_context.c
index 406e0758e860..bcea56104a2b 100644
--- a/drivers/gpu/drm/imagination/pvr_context.c
+++ b/drivers/gpu/drm/imagination/pvr_context.c
@@ -19,7 +19,9 @@
 #include <drm/drm_managed.h>
 
 #include <linux/bug.h>
+#include <linux/delay.h>
 #include <linux/errno.h>
+#include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
 #include <linux/sched.h>
@@ -433,6 +435,44 @@ pvr_context_destroy(struct pvr_file *pvr_file, u32 handle)
 	return 0;
 }
 
+#define PVR_CONTEXT_CLOSE_TIMEOUT_MS 500
+
+static bool pvr_context_has_running_jobs(struct pvr_context *ctx)
+{
+	/* A hard reset has stopped its jobs. */
+	if (atomic_read(&ctx->faulty))
+		return false;
+
+	switch (ctx->type) {
+	case DRM_PVR_CTX_TYPE_RENDER:
+		return atomic_read(&ctx->queues.geometry->in_flight_job_count) ||
+		       atomic_read(&ctx->queues.fragment->in_flight_job_count);
+	case DRM_PVR_CTX_TYPE_COMPUTE:
+		return atomic_read(&ctx->queues.compute->in_flight_job_count);
+	case DRM_PVR_CTX_TYPE_TRANSFER_FRAG:
+		return atomic_read(&ctx->queues.transfer->in_flight_job_count);
+	}
+
+	return false;
+}
+
+static bool pvr_file_has_running_jobs(struct pvr_file *pvr_file)
+{
+	struct pvr_device *pvr_dev = pvr_file->pvr_dev;
+	struct pvr_context *ctx;
+	bool running = false;
+
+	spin_lock(&pvr_dev->ctx_list_lock);
+	list_for_each_entry(ctx, &pvr_file->contexts, file_link) {
+		running = pvr_context_has_running_jobs(ctx);
+		if (running)
+			break;
+	}
+	spin_unlock(&pvr_dev->ctx_list_lock);
+
+	return running;
+}
+
 /**
  * pvr_destroy_contexts_for_file: Destroy any contexts associated with the given file
  * @pvr_file: Pointer to pvr_file structure.
@@ -442,6 +482,7 @@ pvr_context_destroy(struct pvr_file *pvr_file, u32 handle)
  */
 void pvr_destroy_contexts_for_file(struct pvr_file *pvr_file)
 {
+	unsigned long timeout;
 	struct pvr_device *pvr_dev = pvr_file->pvr_dev;
 	struct pvr_context *ctx;
 	unsigned long handle;
@@ -449,6 +490,11 @@ void pvr_destroy_contexts_for_file(struct pvr_file *pvr_file)
 	xa_for_each(&pvr_file->ctx_handles, handle, ctx)
 		pvr_context_destroy(pvr_file, handle);
 
+	/* Contexts can share a VM, so wait for all of them before unmapping. */
+	timeout = jiffies + msecs_to_jiffies(PVR_CONTEXT_CLOSE_TIMEOUT_MS);
+	while (pvr_file_has_running_jobs(pvr_file) && time_before(jiffies, timeout))
+		fsleep(USEC_PER_MSEC);
+
 	spin_lock(&pvr_dev->ctx_list_lock);
 	ctx = list_first_entry(&pvr_file->contexts, struct pvr_context, file_link);
 

---
base-commit: 91c6675cf1b62b61fcdf3f9c245857e1dbb7a135
change-id: 20261112-rbrue-sheldon-upstreaming-pvr-close-drain-8891a1169265

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

