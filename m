Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD43A606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqUNhAQG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EDF910F3A0;
	Fri, 25 Dec 2026 09:35:25 +0000 (UTC)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DB0910E602
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 07:38:40 +0000 (UTC)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f721f49a7eso19382385ad.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798184320; x=1798789120; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YFo3FKHPHoQRoqFQHhotiDiq6Nji09PJfLB/pNwrj4k=;
 b=XqUNhAQGSxcuVH12mffWgvFQ/pI1YzZouyIIIZDQoMgTE3KkLwvrOoBcW0mzKREnHY
 5tte7zk9cWoNyjxr2KY7iHyqcSVZa7ovj2sDfz8CfTtICKLYrWQ75IdZTxX7DNjC0ATA
 VRtwRGVkDWF/Xqs6ivR/J3rMBSdEH0KGf8Yoed3mBVxzwiwRySlyfdkHh8SmahLpnxmU
 961lLi4FfpJHxdkKF7o+yweGdxHSOtJWjyuro6ypZoa95GyTxHhNELngRHLpuufBEfXc
 9WqmQmXCIDuLscK+Rd/QgQRfj6YVYwVjNmDumlJ6vyMHNFAN9J2MEPTexayirBeIl6+x
 Kcmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798184320; x=1798789120;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YFo3FKHPHoQRoqFQHhotiDiq6Nji09PJfLB/pNwrj4k=;
 b=yxYlr7xTJO21bFNPoSz6nH7yXLITEOQWqHk3grNZno0R94f4pPjBS9feWlwvPKbtFP
 KmUh4/n+vfta+gMvwLyhZGme8cTNrCsEiBJcR66ssB2qHZWp+HCNDKgv4VekThaOIOpH
 n5VjMEO/lEV1CAGpYRwTrKWTNAiVsAqLS6ZYgy22SLRy2zWzG+x5S0l+D6R+ULUgD2wb
 g9OGr7uCffAAab1JCk9W9eaHMXiC+CUgT7x4ZpLyjUNL+IHzQWMHql0FkLHk4YdgblyB
 AnXQCA6E7ACJdCuZU79x1Gdt70c9SBLlNwFDEbrdlk2sexe1V52MdDSNkkytf/a0CxR5
 6HdA==
X-Gm-Message-State: AB4q+uFM4VlD1S+OO6QFSW1C7ErkJAt+WlsipznSrh/NETQ5soa3NeQD
 eJjPxG62cAOXNCqtoWW3zVnUGYfpP6DN0ISO88Z8RmXHJK1xSFw4CPXJ
X-Gm-Gg: AZFdTZePhIHcHIjY0aAI28u36XifFKduuTH72EFAu617cWssG3uCAmJqmUEQ1HGAOx3
 mzrUG4y0xg0a044x+tmtZxDkGWYqm2IwvhLX7Pf04BEgroaD+LLONS3P8rp2acH5DZgZ6ONo0h7
 Mz+BWN1RmpsKM22JP3vmPbrNBAtfz79e/MX3ZNoyeQrYpnOgzvNijAckK5pSArb03Lgr5YRL1I0
 wOM574axBzQmxyrnjr9tdxD98gq8NxYYXZTAGEBYk9/mp7b/gWjQY0eqszO36ETs+i/1R3RitHa
 +cIQqmu0dPcoPId4BIdj6Tn458BA5iEfI+/zt8T6tT4sr8dtnMZPVXhkAn8NezTXzVpFhdalz0B
 As5XdNVkt0KjKGZ93lG0NLNTNnKJHc9gN98qFBes20GCmd7cO92fw8QPEetEQBtW5CvnvYXlEh2
 496QUMbGDoZy6tDOWKgzHYCmWoBfzeBqg6bINeyj1EzdYQATyCorXC7ab5Z8aMwfOBAOcY0LxgB
 XB6Ycn5GZcwwOSvJosX+jXpeWBrT1ZO8NJKgC4p6PGyFWENcTqy2Bt4G95JQE7y/pOGEP2sT27A
 oG6xvdZbhAQ859FmtPmFR1VAXnVyEC4ENNUFqPfQeq3Iy7+CmRPIny7PP7dlyxhny14w2IFYQ3r
 NOJyhcsE=
X-Received: by 2002:a17:902:ce01:b0:2e3:1bb4:6121 with SMTP id
 d9443c01a7336-2f7723a5109mr84398095ad.49.1798184319690; 
 Thu, 24 Dec 2026 23:38:39 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7e3ea3a54sm3053425ad.66.2026.12.24.23.38.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 23:38:39 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/mcde: Disable interrupts while holding flow_lock
Date: Fri, 25 Dec 2026 15:38:34 +0800
Message-ID: <20261225073834.35070-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mcde_display_irq() is a hard-IRQ handler and takes mcde->flow_lock with a
plain spin_lock(). The process-context helpers mcde_enable_fifo() and
mcde_disable_fifo() take the same lock with interrupts enabled. An MCDE
interrupt delivered to a CPU holding flow_lock in either helper then
spins forever.

Take flow_lock with spin_lock_irqsave() in both helpers and release it
with spin_unlock_irqrestore().

This potential bug was found by an experimental static analyzer 
for concurrency bugs.

Fixes: 5fc537bfd000 ("drm/mcde: Add new driver for ST-Ericsson MCDE")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/gpu/drm/mcde/mcde_display.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/mcde/mcde_display.c b/drivers/gpu/drm/mcde/mcde_display.c
--- a/drivers/gpu/drm/mcde/mcde_display.c
+++ b/drivers/gpu/drm/mcde/mcde_display.c
@@ -844,7 +844,8 @@ static void mcde_enable_fifo(struct mcde *mcde, enum mcde_fifo fifo)
 static void mcde_enable_fifo(struct mcde *mcde, enum mcde_fifo fifo)
 {
 	u32 val;
 	u32 cr;
+	unsigned long flags;
 
 	switch (fifo) {
 	case MCDE_FIFO_A:
@@ -862,7 +863,7 @@ static void mcde_enable_fifo(struct mcde *mcde, enum mcde_fifo fifo)
-	spin_lock(&mcde->flow_lock);
+	spin_lock_irqsave(&mcde->flow_lock, flags);
 	val = readl(mcde->regs + cr);
 	val |= MCDE_CRX0_FLOEN;
 	writel(val, mcde->regs + cr);
 	mcde->flow_active++;
-	spin_unlock(&mcde->flow_lock);
+	spin_unlock_irqrestore(&mcde->flow_lock, flags);
 }
@@ -870,9 +871,10 @@ static void mcde_disable_fifo(struct mcde *mcde, enum mcde_fifo fifo,
 static void mcde_disable_fifo(struct mcde *mcde, enum mcde_fifo fifo,
 			      bool wait_for_drain)
 {
 	int timeout = 100;
 	u32 val;
 	u32 cr;
+	unsigned long flags;
 
 	switch (fifo) {
 	case MCDE_FIFO_A:
@@ -890,8 +892,8 @@ static void mcde_disable_fifo(struct mcde *mcde, enum mcde_fifo fifo,
-	spin_lock(&mcde->flow_lock);
+	spin_lock_irqsave(&mcde->flow_lock, flags);
 	val = readl(mcde->regs + cr);
 	val &= ~MCDE_CRX0_FLOEN;
 	writel(val, mcde->regs + cr);
 	mcde->flow_active = 0;
-	spin_unlock(&mcde->flow_lock);
+	spin_unlock_irqrestore(&mcde->flow_lock, flags);
 
 	if (!wait_for_drain)
-- 
2.46.0

