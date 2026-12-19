Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BE2606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHK98+v8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 448AC10E5B7;
	Sun, 20 Dec 2026 11:04:17 +0000 (UTC)
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1160310F2F5
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:09:44 +0000 (UTC)
Received: by mail-dl1-f42.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so3301149c88.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797638983; x=1798243783; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C8x2crPRzkqvwGYpHzp/tVrfoZCw+435kvYfh60zBQI=;
 b=qHK98+v8bBpiQGnqHLEZardgAbbTK5DBTSfGzdmFRvel+EAJactoF5YbwpSjqFr2Zt
 B7vWts0qCwOlpTYDFKk5eALUWoCqe2VeF6T0sV6g5I0VskOqf6MOjgmlsccYJeg5RWnK
 DCAR6nikXFffZtA7aLqqYvfQOrsUplXhXFRWg1xYLWtT8ThOqFmDbBGuUuC9b3NIaQQx
 eng/tW6fGjb3mWKNSNi3RjtqsD6vpPSUzfPqbgls6o4prcbqpzSWv3ffgSvWrPzOA7g0
 UpoDl1BsKPv9441TlrdaxvoKWdz69kjdNylJDQL3uwc/UG8Y9jeOGMJeDxRKQp4tqVlW
 DItw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797638983; x=1798243783;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=C8x2crPRzkqvwGYpHzp/tVrfoZCw+435kvYfh60zBQI=;
 b=c21Pdo9NRQ623htxLsdBMiq3IMgj3JwHvYBSM5QJYhhHf+VMdr+WwAs9B+rKomJHKk
 X0D3C3Dwf/25PP6mEiRh94RUjLV/IBOA7QOq1sckb26fcDytdW6Xr0ZwfC1mllpfRA7c
 MtbvN1O+ZoWjtiXmi74CymBuNyz1wovcotsgFFe32O96xrX1vHIThTSe+bSo+l1c88yq
 rnbPG1W9riQbnhhIYiuIyXE0NZrf4rzRUKWE3lP0xcRxPDdawHP1ji/o9grfkbm0dJgu
 v2NaYFEWg/KaybfkiZqU7BclRdS66DoffGJkpSsn65FmTNGHXId/63pGwxynd81qzVxR
 bCeA==
X-Forwarded-Encrypted: i=1;
 AL+hErGsOQlJEqsgc7WBB6rHewliu8lsAj28XsspqvnmICXGVBcJe9M6rYOIMQ/nSwplusYP2+EbCjuLl4A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF96m3vyJasD1sjxtZAis7XWlqhly+rkVKYGJZl8ZaKhzmyOhUY
 XeJBs1AckaVy1jX7LlFmsTY5aw/vztR9yaT0sepHUtmbVbRdPyfEX2Cl
X-Gm-Gg: AZFdTZfG+pc20S75JT2eAm3TsSVFDk9khPBQFUnsD5wArs6n0JJOyUEW6prFga66oVT
 +mdeUdRN4vQZY7y8mYCakYxQuM4EEUPzsYMNzqG4VZDQBC/DG93dIROwcLbcseVNrFM/v57gzGm
 lKSRa6iVsMjRdeb9snx0t77vXcOSqUXRYlh+seEbn9zT51Jh1GgCXsmKcNAmYVb6hNJJx2Wr71h
 hEm7XTqQ+wEXTSVqNDbCsSj9Aeh0GWh0LAjwlSSGvyV6hKmBsK3VtUYlGfhifr0o/4ETKO11XF1
 EszAxoNIbz0Jv0ivpbp6tzOh2I3PCs2HRYal0n/3L4rbKmaiAsBmXBZX7jKWKnVs6eozjSPqldh
 tsSzS4P+OLazTWb9TreSIV/yLF6P4ELqW8cZgBXu1qKgVmXg6ekQ63P11eC7gDo/TeSYBTggbxs
 Skmj/71F9iYritcCo+G6RRANDnFaS9YwtYYMeyNtDVm8KV3Y2uD8WqUaee+YjLyYXLj1BL/xrE5
 RyU2dy4OM0YKtVhKVxjqhaQNOYSkCC7FAQCPR5qcpF4x82oZO1nU98ITJrodyWajlrgeJ/gJ7/y
 B6eVlekatW5SSeIOnCErIfE5PNQVVsFg7je49hba2bbudD+HZYNTMTZXMikCzbd8AsVa5cJd4fa
 0c39XpaUm3qY=
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id
 a92af1059eb24-1c14ef97258mr354479c88.17.1797638983034; 
 Fri, 18 Dec 2026 16:09:43 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac0:1000:dd7::198:ee])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f6d75a8sm602382c88.9.2026.12.18.16.09.41
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 16:09:42 -0800 (PST)
From: Clemens Zangl <clemens.zangl@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Clemens Zangl <clemens.zangl@gmail.com>
Subject: [PATCH 1/2] fbdev: tdfxfb: Keep the strap bits when booting a card
Date: Sat, 19 Dec 2026 09:09:23 +0900
Message-ID: <20261219000924.53230-2-clemens.zangl@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261219000924.53230-1-clemens.zangl@gmail.com>
References: <20261219000924.53230-1-clemens.zangl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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

The number and size of the memory chips in DRAMINIT0, the memory type in
DRAMINIT1 (SDRAM or SGRAM) and the PCI configuration in MISCINIT1 are
configured using physical resistors on the PCB (straps) and latched at
power-on.

The OEM config table of the BIOS is generic and does not provide the
board's hardware memory configuration. On a Voodoo Banshee with 16 MiB of
SGRAM, the table has DRAMINIT0 = 0x001798e9, while the memory strap bits
are set in the register after power-on.

Writing the values from the BIOS config table as-is clears these bits,
and do_lfb_size() then reports 8 MiB instead of 16 MiB. Comparing
DRAMINIT0 with the table directly also fails for a card whose straps are
set, so such a card is booted again even though its BIOS already ran.

Keep the strap bits when booting, and ignore them when checking whether
the card was already booted.

Reference: 3dfx Napalm (VSA-100) Datasheet Rev. 1.12, Section 4,
Table 4.1 (Configuration Strapping: strapInfo0, pp. 50-51):
  - dramInit0[26]    (Number Chipsets) <- strapInfo0[5] (VMI_HD5)
  - dramInit0[29:27] (Device Size)     <- strapInfo0[15,14,6]
                                          (TV_DATA3, TV_DATA2, VMI_HD6)
  - dramInit1[30]    (SGRAM/SDRAM)     <- strapInfo0[10] (VMI_HA2)
  - miscInit1[28:24] (PCI DEVSEL, BIOS size, 66 MHz, AGP, device type)
                                       <- strapInfo0[4:0] (VMI_HD[4:0])

The datasheet is for Napalm (VSA-100) as no Banshee datasheet is
available, but testing on a real Voodoo Banshee confirms the strap
layout is identical and the board comes up with the full 16 MiB of SGRAM.

Signed-off-by: Clemens Zangl <clemens.zangl@gmail.com>
---
 drivers/video/fbdev/tdfxfb.c | 29 +++++++++++++++++++++++++----
 include/video/tdfx.h         |  1 +
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/video/fbdev/tdfxfb.c b/drivers/video/fbdev/tdfxfb.c
index 2819875..997fb2b 100644
--- a/drivers/video/fbdev/tdfxfb.c
+++ b/drivers/video/fbdev/tdfxfb.c
@@ -415,6 +415,19 @@ out:
 	return false;
 }
 
+/*
+ * Bits that are latched from the board's strapping resistors at power
+ * on. The BIOS config table doesn't hold them, so booting must not
+ * clear them: do_lfb_size() works out the memory size from the DRAM ones.
+ */
+#define DRAMINIT0_STRAPS	(DRAMINIT0_SGRAM_NUM | DRAMINIT0_SGRAM_TYPE_MASK)
+#define DRAMINIT1_STRAPS	DRAMINIT1_MEM_SDRAM
+
+static u32 tdfx_keep_straps(u32 val, u32 cur, u32 straps)
+{
+	return (val & ~straps) | (cur & straps);
+}
+
 /*
  * Try to work out if the card was booted or not, just checks if
  * one of the dram config registers matches what is in the config
@@ -437,8 +450,11 @@ static int tdfxfb_hw_init(struct fb_info *info, struct pci_dev *pdev)
 	if (!have_cfg)
 		return 0;
 
+	draminit0 = tdfx_inl(par, DRAMINIT0);
+
 	/* Card is, probably, already configured. */
-	if (tdfx_inl(par, DRAMINIT0) == le32_to_cpu(cfg.draminit0))
+	if ((draminit0 & ~DRAMINIT0_STRAPS) ==
+	    (le32_to_cpu(cfg.draminit0) & ~DRAMINIT0_STRAPS))
 		return 0;
 
 	dev_info(&pdev->dev,
@@ -446,9 +462,14 @@ static int tdfxfb_hw_init(struct fb_info *info, struct pci_dev *pdev)
 
 	mempll = le32_to_cpu(cfg.pllctrl1);
 	gfxpll = le32_to_cpu(cfg.pllctrl2);
-	draminit0 = le32_to_cpu(cfg.draminit0);
-	draminit1 = le32_to_cpu(cfg.draminit1);
-	miscinit1 = le32_to_cpu(cfg.miscinit1);
+	draminit0 = tdfx_keep_straps(le32_to_cpu(cfg.draminit0), draminit0,
+				     DRAMINIT0_STRAPS);
+	draminit1 = tdfx_keep_straps(le32_to_cpu(cfg.draminit1),
+				     tdfx_inl(par, DRAMINIT1),
+				     DRAMINIT1_STRAPS);
+	miscinit1 = tdfx_keep_straps(le32_to_cpu(cfg.miscinit1),
+				     tdfx_inl(par, MISCINIT1),
+				     MISCINIT1_PCI_STRAPS);
 	dram_mode = le32_to_cpu(cfg.sgrammode);
 	tdfx_outl(par, PCIINIT0, le32_to_cpu(cfg.pciinit0));
 	tdfx_outl(par, AGPINIT, le32_to_cpu(cfg.agpinit0));
diff --git a/include/video/tdfx.h b/include/video/tdfx.h
index 6144633..d6669b9 100644
--- a/include/video/tdfx.h
+++ b/include/video/tdfx.h
@@ -104,6 +104,7 @@
 #define DRAMINIT0_SGRAM_TYPE_MASK       (BIT(27) | BIT(28) | BIT(29))
 #define DRAMINIT0_SGRAM_TYPE_SHIFT      27
 #define DRAMINIT1_MEM_SDRAM		BIT(30)
+#define MISCINIT1_PCI_STRAPS		GENMASK(28, 24)
 #define VGAINIT0_VGA_DISABLE		BIT(0)
 #define VGAINIT0_EXT_TIMING		BIT(1)
 #define VGAINIT0_8BIT_DAC		BIT(2)
-- 
2.56.0
