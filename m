Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2D1606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ClvjmOKi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D77CD10EA32;
	Sat, 12 Dec 2026 00:17:19 +0000 (UTC)
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C92810EA32;
 Sat, 12 Dec 2026 00:17:13 +0000 (UTC)
Received: by www.nmnhosting.com (Postfix, from userid 1000)
 id 48CF1405F8; Sat, 12 Dec 2026 11:17:03 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a; 
 t=1797034623;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=uKAXiJcOetuPUD+kSsa2ivli28Z8nmduq104wMM73Oo=;
 b=ClvjmOKiD3yXMIN7XfGwPjS6X2dAwflLdLjtZ47QC/wtqlWotdQuq5yoY9e3LuakultZUf
 rTl4v3ck8NjoQHIDH0IPIYfd6yYUI6Tyzpwlsk0Se2ajyjTQsVsEjLvtTWpw5JngX4oeKm
 OAVdWzwy6hA4q/91cKGxZyvWrXST6EXnXtQIhLHIYju74pEzQ8HUxSOnStJXy616q/l1sO
 jm1ANa9I//d0wQAYTLqKwPaH9mBMbAesdxNFFDJTZZ9zjSDMRj/xFz/4abX97m2mxQfEmf
 YMwJfP67z+VwPTxeleuPd3cy45xd4hHYwbfaRwQGTV3yifce2l9fApHIqN8qkA==
X-GPT-Reason: legitimate; This is a technical software development
 email containing a Linux kernel patch (RFC) which is highly consistent
 with the personal/business context of the recipient (alastair@d-silva.org);
 the sender identity (alastair@d-silva.org) perfectly matches the
 content and the From domain; the technical body includes a standard
 "Signed-off-by" tag, a diff of C source code, and links to trusted
 developer domains (github.com, kernel.org) which are expected in
 this context.
From: Alastair D'Silva <alastair@d-silva.org>
To: dri-devel@lists.freedesktop.org, imagination@lists.freedesktop.org
Cc: Alessio Belle <alessio.belle@imgtec.com>,
 Luigi Santivetti <luigi.santivetti@imgtec.com>,
 Alexandru Dadu <alexandru.dadu@imgtec.com>
Subject: [RFC PATCH] drm/imagination: Support open-source firmware under
 powervr/libregpu/
Date: Sat, 12 Dec 2026 11:17:02 +1100
Message-ID: <20261212-pvr-libregpu-fw-rfc-4500aedd@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a separate firmware lookup path (powervr/libregpu/rogue_<bvnc>_v1.fw)
so open-source PowerVR firmware can be distributed in linux-firmware
without colliding with Imagination's proprietary powervr/rogue_* files.

By default, the driver probes powervr/rogue_* first and falls back to
powervr/libregpu/rogue_*. Set powervr.prefer_open_fw=1 to prefer the
open-source path when both binaries are installed.

Expected result: vendor and open-source firmwares coexist cleanly in
linux-firmware and distribution packages, with no behavior change when
vendor firmware is present.

Tested on Orange Pi 4 Pro (Allwinner A733, PowerVR BXM-4-64 MC1,
BVNC 36.56.104.183) with LibreGPU clean-room firmware [1].

[1] https://github.com/LibreGPU/libregpu

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
Note: This RFC is based on linux-next (b9e6e52465c9). It will rebase
trivially onto Alexandru Dadu's "[PATCH v6 0/6] drm/imagination:
Commonize firmware segment loading" [2] once merged.

[2] https://lore.kernel.org/r/20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com

 drivers/gpu/drm/imagination/pvr_device.c | 62 +++++++++++++++---------
 1 file changed, 39 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/imagination/pvr_device.c
index 992509d95d28..11fc34d53f1b 100644
--- a/drivers/gpu/drm/imagination/pvr_device.c
+++ b/drivers/gpu/drm/imagination/pvr_device.c
@@ -358,10 +358,17 @@ pvr_release_firmware(void *data)
 	release_firmware(pvr_dev->fw_dev.firmware);
 }
 
+static bool pvr_prefer_open_fw;
+module_param_named(prefer_open_fw, pvr_prefer_open_fw, bool, 0400);
+MODULE_PARM_DESC(prefer_open_fw,
+		 "Prefer open-source firmware under powervr/libregpu/ over vendor firmware.");
+
 /**
  * pvr_request_firmware() - Load firmware for a PowerVR device
  * @pvr_dev: Target PowerVR device.
  *
+ * Searches both vendor (powervr/rogue_*) and open-source
+ * (powervr/libregpu/rogue_*) paths, ordered by @prefer_open_fw.
  * See pvr_build_firmware_filename() for details on firmware file naming.
  *
  * Return:
@@ -373,35 +380,44 @@ static int
 pvr_request_firmware(struct pvr_device *pvr_dev)
 {
 	struct drm_device *drm_dev = &pvr_dev->base;
-	char *filename;
+	const char *const bases[2] = {
+		pvr_prefer_open_fw ? "powervr/libregpu/rogue" : "powervr/rogue",
+		pvr_prefer_open_fw ? "powervr/rogue" : "powervr/libregpu/rogue",
+	};
 	const struct firmware *fw;
-	int err;
+	int err = -ENOENT;
 
-	filename = pvr_build_firmware_filename(pvr_dev, "powervr/rogue",
-					       PVR_FW_VERSION_MAJOR);
-	if (!filename)
-		return -ENOMEM;
-
-	/*
-	 * This function takes a copy of &filename, meaning we can free our
-	 * instance before returning.
-	 */
-	err = request_firmware(&fw, filename, pvr_dev->base.dev);
-	if (err) {
-		drm_err(drm_dev, "failed to load firmware %s (err=%d)\n",
-			filename, err);
-		goto err_free_filename;
-	}
+	for (size_t i = 0; i < ARRAY_SIZE(bases); i++) {
+		char *filename = pvr_build_firmware_filename(pvr_dev, bases[i],
+							     PVR_FW_VERSION_MAJOR);
 
-	drm_info(drm_dev, "loaded firmware %s\n", filename);
-	kfree(filename);
+		if (!filename)
+			return -ENOMEM;
 
-	pvr_dev->fw_dev.firmware = fw;
+		/*
+		 * Avoid noisy warnings when the first candidate is absent and
+		 * the fallback succeeds.
+		 */
+		if (i == 0)
+			err = firmware_request_nowarn(&fw, filename, drm_dev->dev);
+		else
+			err = request_firmware(&fw, filename, drm_dev->dev);
+
+		if (!err) {
+			drm_info(drm_dev, "loaded firmware %s\n", filename);
+			kfree(filename);
+			pvr_dev->fw_dev.firmware = fw;
+			return devm_add_action_or_reset(drm_dev->dev,
+							pvr_release_firmware,
+							pvr_dev);
+		}
 
-	return devm_add_action_or_reset(drm_dev->dev, pvr_release_firmware, pvr_dev);
+		if (i + 1 == ARRAY_SIZE(bases))
+			drm_err(drm_dev, "failed to load firmware %s (err=%d)\n",
+				filename, err);
 
-err_free_filename:
-	kfree(filename);
+		kfree(filename);
+	}
 
 	return err;
 }

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0

