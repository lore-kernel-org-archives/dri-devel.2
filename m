Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A16D606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dazm+au7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6453B10EA98;
	Sun, 27 Dec 2026 17:20:22 +0000 (UTC)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60F1089FEA
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 10:04:14 +0000 (UTC)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3bb81a06d39so2017924a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 02:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798365854; x=1798970654; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bXM8imS9JOiU6cLAeCJy6HxQbKEu7JIC7CAlqDOw0TE=;
 b=Dazm+au7Oer+valEV5CbW2N5VAMuk1tFbDuTNpt43SOaaNACBTLteCVHXvK3KDxlF2
 oHJ2uqKT3QunJl7m8jq1BX0XQrDeZ6tylCiy5Ftd32HWYxajS0z7+Irw+XfWpP1rtPAF
 mXNmaWFduv2Gw377xo6rcQLURCs+oOlRyamzrb7q3hOJmkPOa7R+CKO9Xkywb6lsmfYR
 c+NM4p4zKu/nC3IXCS4eyd89cHVIA9n+EhEql/fEIxzG5LQLRcLWteY+pkUP12VJzGkj
 4Cdyb+UHaRL4vvCJjFUlUshUzkJ7TB32BF5OFwHm5EI8cAFC7kCyO22q2lSEXXmlblq0
 n9VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798365854; x=1798970654;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bXM8imS9JOiU6cLAeCJy6HxQbKEu7JIC7CAlqDOw0TE=;
 b=dITP+lBikjlOoEqe0G+TV/W0azd57ILQwtBj+QQn3pnvSSI5nCm9c42ftrb8SHJep+
 3z8gXk/4FUBTu8qILVmnKZCmCZd+QipBNiT+WXULs3jEZZMnEqYNSg8I80r4EcsR4+RO
 ZW/Fxibq9L+oyUjjgj3UnVkHGYhYON3NfaYrZQ5zkQIXBG5gj6sxv6j8l52JpDTdcN3k
 MnrBfBt6P50/Yi4U4OHqEhey8mvnAPNiK2bK9gThM2B7XrqjNp9OQ6zNuHKge5eWw9+/
 pzJvovkm1Twg4uhttk1i2FDdKYsN7DdsrJcbiAAT6W4fyemo9mOc2QUtj5mXyrnwtQMR
 /DeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFxTMfwGidJhiQau6Cz9KMSf9yPGVqXMLmPacrXxtUKTFObG4B910f+LQ63tXS3uJ0x9kqsHjcKE+U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhhEK8kObOxO/Kz2EDrNKB5xEIMzD6MiM2WUCjKqWUiDlI65pp
 bCCeazGP52MOg5mFkvrrqgtWSfkF+CTm8B3Qkly9zbiTJWvRlnIzJ9k=
X-Gm-Gg: AZFdTZdxyOySTLcLinXqsjTZUCMsVyT4m3tJoUE8EYk+9nZC9B2s5zNDZUrh4PqKzsg
 rWeDCzsEzA08S87ZO5W61zLoNo67WV9PK9d+3QKtQdUdgXRuixb5StN4gCMm2Hc/JZEjXtUQG/B
 2f6mQLz4B3rPceMQSzd4cK3Rw5NPVIvdWRlpKSBbvcZFpdWbZqOt0MNiPiVkgRRDBsZ9jags8v5
 JwuBsDBOI0jakmf8hy22RFhOs6Unt14mMMbnZnEOdIIQtP4fTbgDLCG4gpQB4QpHd9K+EjAGRqg
 O9rCpbJY1XZSTzhlgqQsiYfV1TZJvvd/7bsDzNNLOBG81URJFFIyKwnxobgZD7D342qTiLkElOO
 DWP5JV7wssd4/5+RYUA9V9mSBM2NFgT0Oc80AMlcqTkBRqrNo02KZyrY0sTWCGKMU3g4Y2IZcba
 OTAzgzL6rJqjIdR+WcN1Kj7DzGZON9qrXLv3lNNVWj6cFzxTpLESL0CSWyd4HoB8ik3IICxMKKq
 An/zCM2zFv/cH5hB8XPu/tEsSfBysaBwo7xEJelOP31hs68gl6tEgl1cquv2nGuJAFr25eqxyBZ
 CsDIAesS7HdiFHVDnyqOFPdK5+hh1so5eoVjiUog31qIFm32DE7laDLlT3G2Uz2W
X-Received: by 2002:a17:90a:ec87:b0:3bb:e710:32f9 with SMTP id
 98e67ed59e1d1-3bbe710343dmr10704791a91.27.1798365853753; 
 Sun, 27 Dec 2026 02:04:13 -0800 (PST)
Received: from CONGTHANH ([2405:4802:1bb5:ee70:3585:ca11:b56c:b621])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b0932a87sm40921304a91.16.2026.12.27.02.04.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 02:04:12 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org, Frank.Li@nxp.com, tzimmermann@suse.de,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] accel: ethosu: Read the NPU ID before configuring AXI
Date: Sun, 27 Dec 2026 17:04:04 +0700
Message-ID: <20261227100404.9310-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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

ethosu_reset() uses the NPU ID to tell a U65 from a U85. On probe,
ethosu_init() can read the ID only after ethosu_device_resume() has
enabled the clocks, and that call already runs ethosu_reset(). A U65 is
then set up as a U85: AXILIMIT0 and AXILIMIT2 get the values meant for
MEM_ATTR0 and MEM_ATTR2.

They stay wrong until the next reset, normally the first runtime resume.
On i.MX93, an inference that reads its weights from SRAM hangs at the
first convolution if it is submitted before that:

  NPU sched timed out: NPU running, cmdstream offset 0x14c: 0x2

By default only a job soon after probe hits this, as the autosuspend
delay is 50 ms. With power/control set to "on" before probe, the settings
stay wrong until something else resets the NPU.

Read the ID register in ethosu_reset() if npu_info does not have the ID
yet.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
Tested on i.MX93 (Ethos-U65-256, MYIR MYD-LMX9X) with the driver of
mainline 204d9a62039b. First inference after loading the module, output
compared byte for byte, number of correct runs:

                                    without the patch   with it
  NPU not suspended since probe     0 of 15             15 of 15
  NPU suspended once                10 of 10            10 of 10

Of the 15, 10 had power/control "on" before probe and 5 the default
settings. Every failure is the timeout above. The driver of linux-fslc
7.3.9 gives the same four numbers.

In 10 more runs of four jobs each, with the unpatched driver loaded once
per run, the first job timed out and the next three were correct (30 of
30).

With the patch, both registers read back the U65 values after the first
job, a small copy, in 3000 of 3000 module reloads; without it, in 0 of 30.
On a kernel with KASAN, UBSAN and lockdep, 1000 reloads and 108 inferences
with the patch gave no report. Not tested on U85 hardware, where the
branch taken does not change.

Patch 1 of the v4 fixes series [1], not part of v5, suspends the NPU at
the end of probe. On an emulated U65 with that patch, the registers were
still wrong when power/control was "on" before probe, and right in the
other four sequences tried.

[1] https://lore.kernel.org/dri-devel/20261029-ethosu-fixes-v4-1-4aa25e22578e@kernel.org/

Tools: Used Claude (Anthropic) to spot this ordering bug during code
review and assist with drafting the patch, test scripts and text. I
reproduced the hang on my i.MX93 board, verified the register behavior
and edge cases, reviewed every line, and take full responsibility for
the patch.

 drivers/accel/ethosu/ethosu_device.h | 7 ++++++-
 drivers/accel/ethosu/ethosu_drv.c    | 7 +++++--
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/ethosu_device.h
index 1eca8590e68d..81d36f829c9b 100644
--- a/drivers/accel/ethosu/ethosu_device.h
+++ b/drivers/accel/ethosu/ethosu_device.h
@@ -221,9 +221,14 @@ struct ethosu_device {
 #define to_ethosu_device(drm_dev) \
 	((struct ethosu_device *)container_of(drm_dev, struct ethosu_device, base))
 
+static inline bool ethosu_id_is_u65(u32 id)
+{
+	return FIELD_GET(ID_ARCH_MAJOR_MASK, id) == 1;
+}
+
 static inline bool ethosu_is_u65(const struct ethosu_device *ethosudev)
 {
-	return FIELD_GET(ID_ARCH_MAJOR_MASK, ethosudev->npu_info.id) == 1;
+	return ethosu_id_is_u65(ethosudev->npu_info.id);
 }
 
 #endif
diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
index 4a24bbd2bb61..924c53f86cce 100644
--- a/drivers/accel/ethosu/ethosu_drv.c
+++ b/drivers/accel/ethosu/ethosu_drv.c
@@ -219,7 +219,7 @@ static const struct drm_driver ethosu_drm_driver = {
 static int ethosu_reset(struct ethosu_device *ethosudev)
 {
 	int ret;
-	u32 reg;
+	u32 id, reg;
 
 	writel_relaxed(RESET_PENDING_CSL, ethosudev->regs + NPU_REG_RESET);
 	ret = readl_poll_timeout(ethosudev->regs + NPU_REG_STATUS, reg,
@@ -233,12 +233,15 @@ static int ethosu_reset(struct ethosu_device *ethosudev)
 			 readl_relaxed(ethosudev->regs + NPU_REG_PROT));
 	}
 
+	/* The first reset comes before ethosu_init() has filled in npu_info */
+	id = ethosudev->npu_info.id ?: readl_relaxed(ethosudev->regs + NPU_REG_ID);
+
 	/*
 	 * Assign region 2 (SRAM) to AXI M0 (AXILIMIT0),
 	 * everything else to AXI M1 (AXILIMIT2)
 	 */
 	writel_relaxed(0x0000aa8a, ethosudev->regs + NPU_REG_REGIONCFG);
-	if (ethosu_is_u65(ethosudev)) {
+	if (ethosu_id_is_u65(id)) {
 		writel_relaxed(U65_SRAM_AXI_LIMIT_CFG, ethosudev->regs + NPU_REG_AXILIMIT0);
 		writel_relaxed(U65_DRAM_AXI_LIMIT_CFG, ethosudev->regs + NPU_REG_AXILIMIT2);
 	} else {
