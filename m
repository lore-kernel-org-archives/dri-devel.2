Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE534606A322
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMHLv/p8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9723210EE66;
	Fri, 25 Dec 2026 09:33:23 +0000 (UTC)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62FC810E7DE
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 19:56:27 +0000 (UTC)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso1055648b3a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 11:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798055787; x=1798660587; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wAi/smsLFKv6HMegqVMSUIxf6YbRMKkdmhgSr2LwkHA=;
 b=bMHLv/p8H6D2nqNSil3rvYrREA5NKSZUmb8HUpiV99WI7Xn7OvpfmF8oeM3qUWviou
 T86XmHXUZy5SnrLJEIx9+/7KO9Ya6cUj6o+q+SVFZAMBQDCkTMqzSQODoS1n8pXCURe/
 28p5zqBTKPrvVBL4wvMNAT7VNyUSKk6Wz3SCfnMUoIlXORBF3FWdc9hbDd/1zqLffj2T
 Nx3KAIv793NW9tOLXctAgwI+hv1lM//0idXHjE6fwxma4sVEQ049ELKf+WP6a8zcXjMj
 oOHUhYJccuxMUBsTLWnLzq/YY3ubdZl4xJN2OqznGUWJWNBodz0bOlvVS1j21bIpaiqT
 LvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798055787; x=1798660587;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wAi/smsLFKv6HMegqVMSUIxf6YbRMKkdmhgSr2LwkHA=;
 b=rBGHB27RAvmzZYsMsbXrA4I7gwvUveOHEddt5xX8BPTvPCf/ok6Ci/Du1uwJsJGWus
 k2LscMzKBAQR0Eg6AkHWcTHvJOYkD+VnjwPRpJvnfM/Z4WgbZKxB4NeP57d6rwWTY/M+
 9D+S0Lmrx1leuS2o5QRpjMZpYe6vEgxw2XH/6h7kKY+CdbwqfoIA+rz6IHZFZq/Fs+XH
 1oogFfDV6H7XyesaHXGs0Cc+6p35Ak0qNJqTWe6Ytz/6vP0mBxI1r79aXvJL5+442Gd5
 CNFPDJhjQok3hRf+xdWHm+t3DAprbdCI2su2cPNrDqZhW8eIKe8d5Mjrd58u9UcLKkmJ
 32cw==
X-Gm-Message-State: AB4q+uHQqIh2GxIGjfbmQ2J+ncg5FXGvdCZftHiubex1zeYJSunjMdIS
 JHzNiq8hUbf0uAUxS5H1BSQ3Zd8UFP4UaqbI6PRAyKl9Hug4SL9AFuJX
X-Gm-Gg: AZFdTZfkhIKcgvUptBWTy/2NrdRKClDYQySawGu0pXIrb0ZV0T4lUjHuKyiPguGUU4X
 OhCpsfiPYKcynF5fzQQnz682JAELGzXPmlDWL0ZAPcOjEBgk/FzFh8D2lJOgxrQdfR/a5+vsluB
 N9kSasJqrz2lBQ7gFTYpHqew8ereoRaHuQOpuXKUj56zA8lFh08AEf1gwM0oC91la2rCpJJpx+W
 2oSF3Mm2n3EHsaiEk+1fOFKXdkajZqExvfyKSDQN0SfKPaePzhnM0gJjQJ5ciqP2YjqbpStEVaj
 AjxSwGFs7s/ZTP5CIOve37J+xgX7y+ibaOEp0T4H/WDMZATEZx57cneK4rEV3Vnz2D9Xf3H8U5x
 KAJftsIpRJxEk48JLQYbNVrJl5f/L1RNfEzbCxCjbVd37xIk0xlYmAdES4a7qbufEMoisBofyTr
 G+gGsQJSf7plZN6M1TdLYiHUkVBBmDXJg+C6XZ+bp3PWy2m4bwM6pYk2Yuk0EcF+mf6/aITsz5t
 HDkZ+gbqAVsrT+Sja2rmyQtOzJslD8LFFIR591QZ3fUODm7u8eHBT0F0W9eCOIjnQq0gk0TljQe
 HORkv0kYxGu+vcagNmlN6Pv32wIM0shtPcapF+mtxQoch+bFIr1uez+17B4wrUkSFQilTVl8ryd
 8g1Z8VoRO8z+mIF5tqnTEdZsmWrmkwvK3qhkAO3ikxlr/jBXOsqwPQVOvm/WrUlj7NFsJ02UO4c
 Fn8fT1Uc0uTW/0
X-Received: by 2002:a05:6a00:2293:b0:8b5:b676:4a90 with SMTP id
 d2e1a72fcca58-8f274b9f4bbmr5767703b3a.2.1798055786621; 
 Wed, 23 Dec 2026 11:56:26 -0800 (PST)
Received: from prim-reaper.domain.name
 ([2401:4900:1c0f:b786:5591:c151:ab6c:d656])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2460987c5sm11385233b3a.6.2026.12.23.11.56.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 11:56:26 -0800 (PST)
From: Tegan Jain <teganjain527@gmail.com>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev, Tegan Jain <teganjain527@gmail.com>
Subject: [PATCH] staging: fbtft: fb_ra8875: fix newlines in dev_err() messages
Date: Thu, 24 Dec 2026 01:25:33 +0530
Message-ID: <20261223195533.698589-1-teganjain527@gmail.com>
X-Mailer: git-send-email 2.56.1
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix two missing backslashes and one missing newline in dev_err() messages

Signed-off-by: Tegan Jain <teganjain527@gmail.com>
---
 drivers/staging/fbtft/fb_ra8875.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de6647d0..ebf9eb3b5c6c 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -143,7 +143,7 @@ static int init_display(struct fbtft_par *par)
 		write_reg(par, 0x1E, 0x00);
 		write_reg(par, 0x1F, 0x01);
 	} else {
-		dev_err(par->info->device, "display size is not supported!!");
+		dev_err(par->info->device, "display size is not supported!!\n");
 		return -1;
 	}
 
@@ -204,7 +204,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	ret = par->fbtftops.write(par, par->buf, 2);
 	if (ret < 0) {
 		va_end(args);
-		dev_err(par->info->device, "write() failed and returned %dn",
+		dev_err(par->info->device, "write() failed and returned %d\n",
 			ret);
 		return;
 	}
@@ -223,7 +223,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 		if (ret < 0) {
 			va_end(args);
 			dev_err(par->info->device,
-				"write() failed and returned %dn", ret);
+				"write() failed and returned %d\n", ret);
 			return;
 		}
 	}

base-commit: 56a798102047d888d67c291556c659daff140593
-- 
2.56.1

