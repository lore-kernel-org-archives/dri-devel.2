Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE75B606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZW+pRv8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2437510E9DE;
	Tue,  1 Dec 2026 19:42:37 +0000 (UTC)
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com
 [209.85.217.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75CCD10E9F8
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 19:42:31 +0000 (UTC)
Received: by mail-vs1-f42.google.com with SMTP id
 ada2fe7eead31-7d2dc1ac787so3906246137.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 11:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796154150; x=1796758950; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Qf6i0cZqfwrP13Rm/xTkMwnOAiCqhXtxKnE9Ph3h52M=;
 b=NZW+pRv82aA2ZBnYltqbMf0qb5UIjRjVHbajGUzd7bFzbQhYXeux1krGdwk5orwmcs
 Td9qgeHYaKg5mIKvtbWWKAE559T1KxrPHeaZ1cG0notZnl5gP5hXvUpGkRsjHuH9Q2Q9
 JJdl56mjkzYyM9USAMJOpaDbBYv0HaNwSEL4FyjIrCYqPCOjvzWVmlX66jrU5VZiXZwQ
 p7lJ3jklqwzZPVyCvwEF8Sna0epaN6V3JFOhBcs063pKvI3Tta2Wr5RKWmUaI0Qv2Bbb
 Y+bW1CRIlu8wf31p+4wg6kC0GoIeR4wysWFmhwF5vJBNzj878iv/t5NMcbzIFlEAuElo
 xakg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796154150; x=1796758950;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qf6i0cZqfwrP13Rm/xTkMwnOAiCqhXtxKnE9Ph3h52M=;
 b=RddwrHQDD4cyTxoe172bwku39MYCr1W97Leqgu7WdubqD7ftd7P6i9UgIUGJZt4j6p
 /f2yXJuAvxg62LEExnulwOUdWfxSuYEBqYOOsqaKDmmXmQr7zbqcvZNsZF2tS2PisIke
 Qpq1TCekVbpDefOPrJyJy2/FVDC9/hFAShvm0xnde+NZaornjqaqfjTcttmKdT1AdHDl
 KvloyfzAMoaoE0nKfiK0bcy2aAKx22A6HGbJWIY5b/9xEpkp2yJ+3KXIsL9Y+1cUbVIR
 XwfF4NINRF1fDNvcAVvGUYBo2RCs+pSzB8+8AAnw9X37TDP9TOoFMU1HiCFYiJJJv5ow
 o4lg==
X-Forwarded-Encrypted: i=1;
 AL+hErEU5iNYzoA4gUCO57F4MrezsiG6ajHqaeglTbyofQzZkn7LFE5EDJ+Mu7Ff5qrNZiRgthocLlLONqk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/JH/Gs6MqY/hfh/GXMePj7LaRmfC1PAAcYmqfZrbuN6z8Z4wYa
 aoKJV99NsiymNBPvJiyvgfQnUZi+ySEoOhpBbHFvTIDFjMiFS8LbtLMd
X-Gm-Gg: AZFdTZfRzobhVp435J/e/2Bvdm8rE4LdTxT/vMD2H7ZmDP/uHz/iAe044og3aoru/Zj
 TFM3RzCB/9QZSW0e6Ssm6d9O0onJZnyWEUjOjnM/NhGFGSQqo1Rek1OXPnw6GaFRNRYng8UiK+1
 lvrmEzKOq9JEMP2Oef7OqNVzhMlKYbvOVjo0xyWJtNxZQY739FYP0mX7CRnWJrPom3Sq3/hU3Xa
 nP3Nm+VAJL+g1zvabH5KBfY3JSUO2HGqTVEzWnMLuFe4w1GQYhrBIvsqRD0hNp9uzatsULC0AV0
 pyluRWNI9E6hFSsx53Fn18Z8+P2dnujAFLkBtL9cgLE+WLcy9CEh+OdQydbaemTzEAuJc+S+tiR
 dnxWnZES8m9a35s3y6kC5maofk+6lEfHQWSw7DsEczydla/00qL6WBIbRQJ7s9ZwVTcQBEkEGF5
 pNMxgJdS89wSyBYN8EXp+/R3Rbh58u6ypun8i5PpjUUhnW8jMWeM16KTxJTW/IEFv/R21d30VwV
 9dHoymKcYnpWI+L897K+m7yPEmEkakd2iGiKTJt9S8Kfa2yNPW8V6fby6KP3uBxlcLNS85BM9AG
 JxbJS/ghNDav0DTbXSoK7JmKRrchRMofRLRiOEMzm6+8zLZXyQGLDbnof4c=
X-Received: by 2002:a05:6102:4b06:b0:7d2:8dd0:301 with SMTP id
 ada2fe7eead31-7d7395cf0e3mr25746857137.29.1796154149975; 
 Tue, 01 Dec 2026 11:42:29 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7d6e81cee49sm40432237137.8.2026.12.01.11.42.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:42:29 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH] drm/nouveau/dispnv50: use exponential backoff when polling
 display notifiers
Date: Tue,  1 Dec 2026 16:42:23 -0300
Message-ID: <20261201194223.3802-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dispnv50 notifier wait helpers (base507c_ntfy_wait_begun(),
core507d_ntfy_wait_done(), corec37d_ntfy_wait_done(),
ovly827e_ntfy_wait_begun(), and the core507d/core907d caps_init waits)
poll in a nvif_msec(..., 2000ULL, ...) loop using a fixed
usleep_range(1, 2).

Because display flip/update notifiers can take milliseconds (up to a full
vblank interval), waking every 1-2 us causes excessive hrtimer churn,
context switches, and repeated nvif_device_time() -> nvkm_udevice_mthd()
-> nv04_timer_read() PCIe MMIO reads on pre-Volta GPUs.

Introduce nv50_disp_ntfy_wait() in disp.h using exponential backoff
starting at 10 us and doubling up to 500 us. The fast path (notifier
already signaled on the first check) remains unchanged with zero sleeps.

Measured on an AMD Ryzen 5 5500 + NVIDIA GeForce GT 730 (GF108) running
v7.4.0-rc1 with clocksource=tsc during 10s of 'vblank_mode=0 glmark2'
(perf record -F 999 -a -g; perf stat -e cycles,context-switches,timer:hrtimer_start):

  Metric                         Before          After
  nv50_disp_atomic_commit_tail   35.02%          1.50%
  base507c_ntfy_wait_begun       31.62%          0.66%
  nvkm_udevice_mthd               2.46%          0.04%
  Total CPU cycles (10s)         27,233,642,404  13,252,205,119 (-51.3%)
  context-switches (10s)         895,686         138,650        (-84.5%)
  timer:hrtimer_start (10s)      504,206         129,581        (-74.3%)

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/base507c.c |  7 ++-----
 drivers/gpu/drm/nouveau/dispnv50/core507d.c | 16 +++++-----------
 drivers/gpu/drm/nouveau/dispnv50/core907d.c |  9 +++------
 drivers/gpu/drm/nouveau/dispnv50/corec37d.c |  7 ++-----
 drivers/gpu/drm/nouveau/dispnv50/disp.h     | 19 +++++++++++++++++++
 drivers/gpu/drm/nouveau/dispnv50/ovly827e.c |  7 ++-----
 6 files changed, 33 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/base507c.c b/drivers/gpu/drm/nouveau/dispnv50/base507c.c
index 41b648ab3c5e57..2f7ac655db898d 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/base507c.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/base507c.c
@@ -147,11 +147,8 @@ int
 base507c_ntfy_wait_begun(struct nouveau_bo *bo, u32 offset,
 			 struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_BASE_NOTIFIER_1, _0, STATUS, ==, BEGUN))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_BASE_NOTIFIER_1, _0, STATUS, ==, BEGUN));
 	return time < 0 ? time : 0;
 }
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/core507d.c b/drivers/gpu/drm/nouveau/dispnv50/core507d.c
index 46c94548052259..afd6fb87eeb5cb 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/core507d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/core507d.c
@@ -62,11 +62,8 @@ int
 core507d_ntfy_wait_done(struct nouveau_bo *bo, u32 offset,
 			struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_CORE_NOTIFIER_1, COMPLETION_0, DONE, ==, TRUE))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_CORE_NOTIFIER_1, COMPLETION_0, DONE, ==, TRUE));
 	return time < 0 ? time : 0;
 }
 
@@ -115,12 +112,9 @@ core507d_caps_init(struct nouveau_drm *drm, struct nv50_disp *disp)
 	if (ret < 0)
 		return ret;
 
-	time = nvif_msec(core->chan.base.device, 2000ULL,
-			 if (NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
-				       NV_DISP_CORE_NOTIFIER_1, CAPABILITIES_1, DONE, ==, TRUE))
-				 break;
-			 usleep_range(1, 2);
-			 );
+	time = nv50_disp_ntfy_wait(core->chan.base.device,
+		NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
+			  NV_DISP_CORE_NOTIFIER_1, CAPABILITIES_1, DONE, ==, TRUE));
 	if (time < 0)
 		NV_ERROR(drm, "core caps notifier timeout\n");
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/core907d.c b/drivers/gpu/drm/nouveau/dispnv50/core907d.c
index 8564d4dffaff0a..ca5f9692ef9df6 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/core907d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/core907d.c
@@ -44,12 +44,9 @@ core907d_caps_init(struct nouveau_drm *drm, struct nv50_disp *disp)
 	if (ret < 0)
 		return ret;
 
-	time = nvif_msec(core->chan.base.device, 2000ULL,
-			 if (NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
-				       NV907D_CORE_NOTIFIER_3, CAPABILITIES_4, DONE, ==, TRUE))
-				 break;
-			 usleep_range(1, 2);
-			 );
+	time = nv50_disp_ntfy_wait(core->chan.base.device,
+		NVBO_TD32(bo, NV50_DISP_CORE_NTFY,
+			  NV907D_CORE_NOTIFIER_3, CAPABILITIES_4, DONE, ==, TRUE));
 	if (time < 0)
 		NV_ERROR(drm, "core caps notifier timeout\n");
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
index 83eec2f091f02e..ccf3e441ee8dca 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/corec37d.c
@@ -82,11 +82,8 @@ int
 corec37d_ntfy_wait_done(struct nouveau_bo *bo, u32 offset,
 			struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_NOTIFIER, _0, STATUS, ==, FINISHED))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_NOTIFIER, _0, STATUS, ==, FINISHED));
 	return time < 0 ? time : 0;
 }
 
diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.h b/drivers/gpu/drm/nouveau/dispnv50/disp.h
index 5d998f0319dcc2..b98e183d4e12a8 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.h
@@ -1,8 +1,11 @@
 #ifndef __NV50_KMS_H__
 #define __NV50_KMS_H__
+#include <linux/delay.h>
+#include <linux/minmax.h>
 #include <linux/workqueue.h>
 #include <nvif/mem.h>
 #include <nvif/push.h>
+#include <nvif/timer.h>
 
 #include "nouveau_display.h"
 
@@ -105,4 +108,20 @@ extern const u64 disp50xx_modifiers[];
 extern const u64 disp90xx_modifiers[];
 extern const u64 wndwc57e_modifiers[];
 extern const u64 wndwca7e_modifiers[];
+
+/*
+ * Display notifiers (flip/update completion) can take up to a full frame
+ * (~16 ms) to signal. Back off the sleep interval exponentially instead of
+ * polling every 1-2 us, avoiding excessive hrtimer churn and PTIMER MMIO
+ * reads on pre-Volta GPUs.
+ */
+#define nv50_disp_ntfy_wait(device, cond) ({					\
+	unsigned long _delay_us = 10;						\
+	nvif_msec((device), 2000ULL,						\
+		if (cond)							\
+			break;							\
+		usleep_range(_delay_us, _delay_us * 2);				\
+		_delay_us = min(_delay_us * 2, 500UL);				\
+	);									\
+})
 #endif
diff --git a/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c b/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c
index a5ae22ed663d7d..06d6a74b0e3cbb 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/ovly827e.c
@@ -69,11 +69,8 @@ int
 ovly827e_ntfy_wait_begun(struct nouveau_bo *bo, u32 offset,
 			 struct nvif_device *device)
 {
-	s64 time = nvif_msec(device, 2000ULL,
-		if (NVBO_TD32(bo, offset, NV_DISP_NOTIFICATION_1, _3, STATUS, ==, BEGUN))
-			break;
-		usleep_range(1, 2);
-	);
+	s64 time = nv50_disp_ntfy_wait(device,
+		NVBO_TD32(bo, offset, NV_DISP_NOTIFICATION_1, _3, STATUS, ==, BEGUN));
 	return time < 0 ? time : 0;
 }
 
-- 
2.56.1

