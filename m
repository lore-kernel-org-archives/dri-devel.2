Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703F1606A332
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJLsUUBY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A41610E64B;
	Sun, 20 Dec 2026 11:04:23 +0000 (UTC)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B093910F302
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:09:45 +0000 (UTC)
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso5554928c88.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797638985; x=1798243785; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NdiBkK3KpXB/YccnDYBgRmFOuI4ZvgxhDCqCtnu9fZE=;
 b=EJLsUUBYbiQ8pFuj2IrKJYMvO3ZaCblEWIlqmmjCz1u2hREIpK3q//ST9DrSyW6oCC
 P1jh82sNquo0a+Kr6MmLxKRg78qu3Dz6euvisahgUPynMGZOdx1xrYjluT5yY+VSlgKz
 nnedmSOAVyNpjMADX1AwYCp8WfcsGGI9SsS6Vi5pgZB6XZmfqZhTa3spZm2DrzRfSqn7
 OR+toFPJFw3DCvKfUReMCEyv+3S4KMr2nMvTDS0UsfXPv0ZsO+/h4+O074s/Fp8JpOc4
 hoWuu7SLTItf+ZoI8OwqN00un+fIHOh0XZ4uUqCLIQm+U/aHTr9E48Um1HHB2KOD3YDe
 bVTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797638985; x=1798243785;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NdiBkK3KpXB/YccnDYBgRmFOuI4ZvgxhDCqCtnu9fZE=;
 b=UaaT5Dwg+K4SMcAw2nGxEY2L0iePaY5FxKljpJXXpTWi50zPae9RJuCvFUuQjdrWFz
 RA9L9/c6XTWgO1LrforrbzR3gk8/sntOtl9ptIsTbDDkD84fh7TqgY4/7upcuI/u9Kpe
 6tjX8sT7hRbQ/HpL/mXGHb2pAVe+D3t4wz5y6T6kW9pTeEefU85397YE6rp9hzhJSkXR
 nk4DPWm3kvDPBYjc3Ujsr4bISHi7BGc8YoSffLZYUIJc18jvpLOU6chJeid6ADp+UBvY
 WiTbNfl18XmEtXzoBEEdaFTUkAraaQ5rWMBGTF3E/fWV3JfOXOiNTzS3YACnuWbMMjs8
 DfXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF5aoFoL2s1hLkgKWuevOeuZUrQ93l11xkoPkSLW0I7XirykLTl/7+fwgzCCkzjl83fo3QXCj3Djbs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE4bRyEWhK5mtPykJxaLcbQuYou95sotpaYCG4Hwsq+DuWCjWmQ
 p6fyiaFEVDDD7/RguWLeocZ+59gY64GRv8PnaMzI7oqwS2tvx4+lYSDC
X-Gm-Gg: AZFdTZfhlYLkWm7ZKbK/b6AiTzzex+2dAZXLXtC3+H+9N+C2ZVgY3PQLC1rFtkt8wTR
 c4sj0snAy5S5bkEtaRh751nBnFRvxBP+olx9FZrb7T6DQqVEdybPAU6exV25WES/f9Bh4GLMIsi
 8mNdoldyu4dXDI/CDMwTFultyCUJ5IOjdcLeTae/cWRIfihPmT5lKdbO6vT5+WWv+N86BxDuShU
 1CP25OAeo2z0ow5zbUKBWwc6mWiH19kfaFIkJW7+TPu9EGazUtP9ujSEVpeFOb+ORVD5/STw+EB
 dO6y10PKBxgmHpVeZzpJJcqES5YOJMewQP030Bjd/9r5pRwMWEG7E2vkxFkWx3Bb0FgIo+N7r+F
 BobaoNXimPZjXp/LXApDXN1Mi+jkUUDvECtHNf8wZm+3tKtFdtOoVBSLBjlvXyWduZAjIGDGUsg
 0RSZ8MWzvMEzWe0+uwMRn/875tlo8zKy/J2dCK/l1+FcHTSSjrEwgQ+frzLM/jZ4qW7zJEZVq86
 YX3dfMy4NHIntLBoQ62AgxhiDqsRn2T7ian0qUS720f35+ol1TcpyX4py9yRYTCnUMTZq+mivyB
 piBMBpCkjeTg6lrKEa2FxPj5xRhvcDxXUK6yV/AXICJuzg3w0xaq7tZOc1InEHlDY9I0ledZC7C
 ycOJo5cBXwXE=
X-Received: by 2002:a05:701a:6949:20b0:196:e2d0:129 with SMTP id
 a92af1059eb24-1c1498d58f8mr339414c88.2.1797638984748; 
 Fri, 18 Dec 2026 16:09:44 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac0:1000:dd7::198:ee])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f6d75a8sm602382c88.9.2026.12.18.16.09.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 16:09:44 -0800 (PST)
From: Clemens Zangl <clemens.zangl@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Clemens Zangl <clemens.zangl@gmail.com>
Subject: [PATCH 2/2] fbdev: tdfxfb: Boot unbooted Banshee cards too
Date: Sat, 19 Dec 2026 09:09:24 +0900
Message-ID: <20261219000924.53230-3-clemens.zangl@gmail.com>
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

The BIOS of the Voodoo Banshee has the same OEM config table as the one
of the Voodoo 3, at the same place. Use it to boot a Banshee whose BIOS
didn't run, e.g. on UEFI machines.

Signed-off-by: Clemens Zangl <clemens.zangl@gmail.com>
---
 drivers/video/fbdev/tdfxfb.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/video/fbdev/tdfxfb.c b/drivers/video/fbdev/tdfxfb.c
index b50a2a4..376be2d 100644
--- a/drivers/video/fbdev/tdfxfb.c
+++ b/drivers/video/fbdev/tdfxfb.c
@@ -348,7 +348,7 @@ static u32 tdfx_pll_to_khz(u32 pll)
 		(((pll >> 2) & 0x3f) + 2)) >> (pll & 3);
 }
 
-/* Layout of the "OEM config" table in voodoo 3 BIOS */
+/* Layout of the "OEM config" table in Banshee and Voodoo 3 BIOS */
 struct tdfx_bios_cfg {
 	__le32 pciinit0;	/* 0x00 */
 	__le32 miscinit0;	/* 0x04 */
@@ -372,8 +372,9 @@ static bool tdfxfb_get_bios_cfg(struct pci_dev *pdev,
 	u8 *image;
 	u32 khz;
 
-	/* This only works for the Voodoo 3 for now */
-	if (pdev->device != PCI_DEVICE_ID_3DFX_VOODOO3)
+	/* This only works for the Banshee and the Voodoo 3 for now */
+	if (pdev->device != PCI_DEVICE_ID_3DFX_BANSHEE &&
+	    pdev->device != PCI_DEVICE_ID_3DFX_VOODOO3)
 		return false;
 
 	rom = pci_map_rom(pdev, &romsize);
-- 
2.56.0

