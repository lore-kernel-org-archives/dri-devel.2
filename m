Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BDD606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 06:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbSUBo03
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 968C410E0E6;
	Thu, 31 Dec 2026 06:53:22 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 684F810E0E6
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 06:53:16 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3bca557f9adso1362711a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 22:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798699996; x=1799304796; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Havqx/Sf6QaSiVUFgzlgvbUvstDZ+259BzlB89RV0ag=;
 b=JbSUBo03hTtdLrAH09QIKuK1GX/uIEhPhUTzI0zd7MaSsHsxH9vD6pVydj30xLYqeG
 bWcNXSORZ1arMCx8vzUaUhzjr3+U5q+WwSc0jwXXVHeXE7J0J9IAsLG+KRmYEyEKl99u
 to8zPQ1oF4oGfJxU/6efW79hw0r2+HfmcrKKBnUdoGR14xkl8CQk0nw+BlIRYa2ahcM+
 c5YnPIsoLlU2C7pZdsouNmfqQ6nBbueppHVMkNglsLfDPSX9A/6O1hGCk1ahJQdjonfL
 6m8QGXiQSV+P+9zE9XQnR+CZoYES3Pvn9FinfcIJLg/TzMy90NrxQifo4PHY3GRg2xXl
 E90w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798699996; x=1799304796;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Havqx/Sf6QaSiVUFgzlgvbUvstDZ+259BzlB89RV0ag=;
 b=S/wU7q0oZCfUIuFLK6eXP6R/CXpPsCGCfi99ymohlmE6g8WJhKEOs4R2jLeACrK3Is
 /4knZyWQdCR0BLfMYGENVG9d0WEguuUJOYyYQURMbt6/F4J34s4oBTytJLJoHEJqDudq
 jesJAn/AIYujTDTjfDfSXdnqSCimj61dQRaEC/jRBJT3OndQy6HUmjFxyONn3u4UKlLh
 SA0/bTAPekf+psXM4QLZTxNa1PZoRwNQAw/RaJO+DWdjjViC+udKnErdiaEDyupIdtH3
 aJu1OVJwvEZdz3kfQWtW26U1bb8jIbXNv4fwGOu6EmGJoSAhpLOXX/xDr7wdWNoDtnos
 YTcw==
X-Forwarded-Encrypted: i=1;
 AL+hErGV/CqZT7+SIQ4djKYebOMnYdvhQ4JnmT1MUd6gsMJLYf5iyZBCO/xCfKHYxyYCspKb8Hau9hCSzho=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHLHCoC6oIa6a5qk0cskdqnR4wMCNhH9FAAMfWbSLOyZWqFjIJX
 wsTSgt8hswg304fciBKBYkHaYn0k5abd/FYIuOD4jP5037d5YeKVWdg=
X-Gm-Gg: AZFdTZd5gXuJyL1f3I2s68m3Q94JUTaBDstx0fb9UTyguy5R/PUnxcWhCtToiBEDKy1
 w19cTWWUmM44VlTGvg1FFUlwNVlwuFoCAQGA9jtCu/i20uC9JsiRm4M5tR/GyWGp4NULNp7dQzo
 0qTGKOuhLyXTwZ9UUvfmb6TYofdbzI8DjX9IM5IaWzCShtwJHm9FPbz1MH37t8pSAl/c7aVlz0M
 EQaEVTkajQvWYqNDQXQD5ypEiA19+grIjjycsgHz3thqHhF2fOUoPHi7KpJ/NRfJACfdPxMSql9
 GeNL/TXseLN0TDYJvh4jO0ZD1meWbkSyjGpUGsWC+bFCFVAfhCD1ZOEIqSVrmQHvbhUJcPFHXFh
 +YlazmB+g0PLK4tT4wfEZNpuTuOjUPbNELxklpF0h3EXjUKn7MHKMqXtYQDiLOZvIalyTNmSKZD
 ADLgw0GUZ8uaaOlAEspt9Ju3vJLN5oyDpucTh52JZLqq/SW2g9eIhsIIn+XuQ7rz1Grpo7tZeRF
 G+ap09Fs0K9Jz9+/zD+7QLG2vEsNtoRsI7HBhjYZ655CAdjOy2K+VQhV/iK1xsKSFU3XKZS4VEs
 gEP5UoD0L9FSB6NSiij/MABzFUiU41PXCGl7OHex5D1f89uIX8S5E0lnaaeoOUrH
X-Received: by 2002:a17:90b:4c48:b0:3bb:a838:3e42 with SMTP id
 98e67ed59e1d1-3bbbb450b55mr21184818a91.16.1798699995746; 
 Wed, 30 Dec 2026 22:53:15 -0800 (PST)
Received: from CONGTHANH ([2405:4802:1bb5:ee70:95b2:4c86:5ea2:ca15])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bcb71eab5csm6284084a91.0.2026.12.30.22.53.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 22:53:15 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org, Frank.Li@nxp.com, tzimmermann@suse.de,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v2] accel: ethosu: Read the NPU ID before configuring AXI
Date: Thu, 31 Dec 2026 13:52:58 +0700
Message-ID: <20261231065259.266496-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
On i.MX93, inferences that read their weights from SRAM hung at the first
convolution when submitted before that:

  NPU sched timed out: NPU running, cmdstream offset 0x14c: 0x2

By default, jobs can hit this before the first runtime suspend. The
driver sets a 50 ms autosuspend delay. With power/control set to "on"
before probe, the settings stay wrong until something else resets the
NPU.

Set npu_info.id and npu_info.config in ethosu_reset(), before the ID is
used there, instead of in ethosu_init(). ethosu_reset() also runs on
every resume, so read the two registers only if npu_info is not filled in
yet.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
Changes in v2:
- Read ID and CONFIG into npu_info together, in ethosu_reset() (Rob)
- Drop ethosu_id_is_u65() and leave the ethosu_is_u65() check as it was
  (Rob)
- Link to v1: https://lore.kernel.org/all/20261227100404.9310-1-congthanh.ml.2509@gmail.com/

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

After a small copy as the first job, AXILIMIT0 and AXILIMIT2 held the U65
values in 3000 of 3000 module reloads with the patch and 0 of 30 without
it. On a kernel with KASAN, UBSAN and lockdep, 1000 reloads and 108
inference jobs with the patch gave no report. Not tested on U85 hardware,
where the branch taken does not change.

Tools: Used Claude (Anthropic) to spot this ordering bug during code
review and assist with drafting the patch, test scripts and text. I
reproduced the hang on my i.MX93 board, verified the register behavior
and edge cases, reviewed every line, and take full responsibility for
the patch.

 drivers/accel/ethosu/ethosu_drv.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
index 4a24bbd2bb61..6ae941ebb956 100644
--- a/drivers/accel/ethosu/ethosu_drv.c
+++ b/drivers/accel/ethosu/ethosu_drv.c
@@ -233,6 +233,15 @@ static int ethosu_reset(struct ethosu_device *ethosudev)
 			 readl_relaxed(ethosudev->regs + NPU_REG_PROT));
 	}
 
+	/*
+	 * AXI setup needs the ID on the first reset. Avoid rewriting
+	 * npu_info on resume as DEV_QUERY reads it without locking.
+	 */
+	if (!ethosudev->npu_info.id) {
+		ethosudev->npu_info.id = readl_relaxed(ethosudev->regs + NPU_REG_ID);
+		ethosudev->npu_info.config = readl_relaxed(ethosudev->regs + NPU_REG_CONFIG);
+	}
+
 	/*
 	 * Assign region 2 (SRAM) to AXI M0 (AXILIMIT0),
 	 * everything else to AXI M1 (AXILIMIT2)
@@ -315,8 +324,8 @@ static int ethosu_init(struct ethosu_device *ethosudev)
 		return ret;
 	pm_runtime_get_noresume(ethosudev->base.dev);
 
-	ethosudev->npu_info.id = id = readl_relaxed(ethosudev->regs + NPU_REG_ID);
-	ethosudev->npu_info.config = config = readl_relaxed(ethosudev->regs + NPU_REG_CONFIG);
+	id = ethosudev->npu_info.id;
+	config = ethosudev->npu_info.config;
 
 	ethosu_sram_init(ethosudev);
 
