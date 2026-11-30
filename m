Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEF5606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/4tkaWk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69E6310F49B;
	Tue,  1 Dec 2026 07:59:47 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49A0310F37A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 18:29:48 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-386c71feeeaso7920014eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 10:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796063387; x=1796668187; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=46xiGicX6GMD9/LPI/9ZErX4De24KAP7GTIJcoawg0c=;
 b=v/4tkaWkmJeHc0K3iJ3aWWRF/DrBmzGCbf4HQjKusq1YHuHn7P3MccTXv2CPbCpkWi
 WDDYPhsy4Pn0Ym4hxgQCgouqnfV64UnAuQIMJyV3Hx19EWTE5bTrVDh6tz1mFLFFIWCT
 JyzQsqmi5TKkXzEXtjQk3m/ns8jODFMVdkF4oG77VYLDRtO/qkgfa6IncE4Fnf+ak2oh
 AX+NNZB9HilcVX4M62xeSmuAti4tZnJkMx8ZfIQ3yQsBkP0nkgULuFM0Z57VvOodHIcs
 XLq6lIdgVpGMqciHzHT32AATysPeoVCRwkrv1FSu0J5wN9FcSvColWhenKVSQ/Angg73
 l6yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063387; x=1796668187;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=46xiGicX6GMD9/LPI/9ZErX4De24KAP7GTIJcoawg0c=;
 b=2SzRM/pntD6SnSv1LM4QX1um2xdPQGWI3WsWw/0gzElcClMCmYjE6gtD2dV/YIehzI
 dk6IUgCt6CjXHngYvNd59MAWpyVn8qDFP/NwwMCv4r45KXEPsSn0kONXFgsExBOj5d/Z
 MYgHvQijHkRJf26VuuOijUcVfvq+lZwgcaBtG7B4KB5d3i8xF4Ecc7J7bHifCEr5E6iC
 Micf7/Uv/VrjlcdOX4NLnrLqZcMzID2BaEDYngzZJLCy8BmhBriYy7sft7rR23dwMpfm
 f3EWC3Pj+LUivf5Lr87i30c+w9e+thsvBvwpacZDBVrInkG+7JIhLJiURNDBrSab8H3j
 TlDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFFmQC0nMlAinsm/fNLvM1uPADC7TTsPlgzgV30axnVeFxOlWzjlIvaW6x8GKnRh9mRjs26GfosbMU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8nxiuT77m4P4IwMQ6R7/B0njXZUthWKvgSyO2CP7T7oYB33Wft
 iKSrQ3npQsEAXMVhnK3zs3sy60s4zz47pbLMf13JK7lglC3tznT2tcPD
X-Gm-Gg: AZFdTZdwQJ/wmvpsggJ4iXbcEkPsvmsVREHUmiSJRySWJcrZzzYRp1LOP6+FN9Q83qy
 fZNOhejzW+xHgsukUfYa5nLS1JYUKvzH3zWtVTnfhP/E4RJrRU2872XV8AW3Q6CQ+odjCJqNLBQ
 +bUU2uh9kkTBFEXZiWU8qFBvbZmieXEinX8qYz9WmsKhsECcJGkyKs88b79kOIsc6HAQlHH8pJ3
 jI81oMTbCHAUV/sbCfH3Rh+a2huKXSmC9LOAD6EBHbkjr5pZ5sKlLqhBtPUEnspYhMwCq0tRuH5
 GSSk6zqAmseSZLjCasoK+watZo1NdGM2gfpZmTd0OKpQKPM0oDLYNguogCMB1t8Gn7nld8vRC3V
 LPP+s9Jhi+oe4n1JYeeW8RNjLPtfLZTk1e0HTTlwc92X0hQkC6ByFYH3X/5IfxuqvcznrMsXNc/
 wqomJ/z8uNtYcHgXfSRzyUUPECDnxoFvlcvEH865/2LQgFsHiShsKvXrgeGbnYppcETzqbK+et9
 Ad7Y9zjyhin9PP19aKiqONNbyBQvDNyNoPZp0iQfWoO2iDVDRIhfOytZGGV6qhbMlMsUBqb+wtt
 MWXnZwa3zHSAP/VZo4qfken1W8ay5oRoIe2zuMWY
X-Received: by 2002:a05:693c:87da:10b0:386:aaac:7017 with SMTP id
 5a478bee46e88-386aaac73a6mr25462222eec.26.1796063387363; 
 Mon, 30 Nov 2026 10:29:47 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm127684682eec.11.2026.11.30.10.29.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:29:46 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mark Brown <broonie@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev,
 Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] staging: fbtft: fb_ra8875: replace udelay with usleep_range
Date: Mon, 30 Nov 2026 18:29:13 +0000
Message-ID: <20261130182913.247536-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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

Replace busy-waiting udelay(100) calls with usleep_range(100, 150) in
write_reg8_bus8() since SPI transfers execute in sleepable process context.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/staging/fbtft/fb_ra8875.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de664..edd467c6b 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -210,7 +210,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	}
 	len--;
 
-	udelay(100);
+	usleep_range(100, 150);
 
 	if (len) {
 		buf = (u8 *)par->buf;
@@ -231,7 +231,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 
 	/* restore user spi-speed */
 	par->fbtftops.write = fbtft_write_spi;
-	udelay(100);
+	usleep_range(100, 150);
 }
 
 static int write_vmem16_bus8(struct fbtft_par *par, size_t offset, size_t len)
-- 
2.43.0

