Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521F2606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8xa3IWq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A85B310E338;
	Mon, 28 Dec 2026 22:25:12 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B986E10F2AC
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:25:02 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4f15bc78cabso1709850f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798496701; x=1799101501; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9MF/LReh1y06dJ9dm7fr2LZ8w+YOuAq5dBYenAfuAQ8=;
 b=Y8xa3IWqJc48jawPafqDO9bXt6IL24cgfMjmm1AoDUPVk6kNe82ulyGGy3lC7seF5c
 ZbA4Ufcckfi1J6gNq0TrVK789eP9gwjTSNEH9FU4y3+CLF7D08xCgNFo54/tSS/xRLQ9
 o4Qv2U+g/XmDol5rHC6h/qUsIWxWX6N+B86nlfgcheIWtEp86PYaKF2xQtNJY8N0SVsx
 /JZGtFKNk13OnK5fVnDJXwON9qgK845g6swBh3W5YgrJi445aM2+AGBcXdVmgb/hLZyE
 q6SvtVcd/eUZTITMJ5rVsJ8Kif1nG35kSor92fD6pDBDI+KdS8cqewtUxs9PQrgQhod0
 ohqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798496701; x=1799101501;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9MF/LReh1y06dJ9dm7fr2LZ8w+YOuAq5dBYenAfuAQ8=;
 b=RUnZye/xO9tBvoUJsrEmismpXbtpR7whxfO1TI3PulSHFJm3muTpSXh+xeTajlWwUg
 I8h9XFhuXIrBIGxKmfd+8Co6T0Tg0oee5IQXbv2EB6KCdxNEYpGfKEJawc4rdfNNGtob
 UPWYTq7UEQDcTaj73rOticTPxNJwyfiafSuFJ4fpr0vYgOHodh2jkopow0VD1rRpdcaM
 EkY353hEdztb1Nr0Ob29n/qmYplt5GSBdQRQdwtTr0S9S2FW5UP51D41sDSWcKb+sqx+
 zCC5cs72JWXuSir8aEpCjGzQ3pSHx5DP8e5fn15j1wBPLjGnNp7tY1fh2LLJiageyVw5
 Zreg==
X-Forwarded-Encrypted: i=1;
 AL+hErFPGrKafuOKVN7j8dxStNTjdCd+DdixbYHxofd5MHwKd5J+KDSPP0qmqy7YAB+hIJ6WxZMb0hMMvMc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uExV4Dxv6HyPxjp+maueO+WKV7P9ZuZGAIyLeB4jhJttP1oxqr9
 lXsMluJbGFInJ7KD7uYlyd2wVVV/Ib+28rAjcJjNeWC1bQ7680pc6G8M
X-Gm-Gg: AZFdTZdUc426dqKbZO9BxTNQGOhgqo8Q4xX7bbI1l1ejufROc7D2T/vHdcGgRUNqxNo
 P1i0oSJA9RyjU/5WKP7UI7ZzQNYSw396ilg40t86ls3shZ2kdWPkbatmJ2DC6XxD4OYoWYe80sS
 2KODfehEpqlbFkOUIlsDCDNWCODTiA/yGRCUuMdsb/WOV8DOUTO1qrA7z5FcwK/G85tLRnRY1ix
 WXf058bR0JGki2pyR8+dJ3U3OqA/V/tI/4OSnRX0An+UdujJIcGVhbv86LWBNwkV7I6H2+k5w6N
 WxPtY1Ca3R1b6FOf4i6EeD1lziZEJb06hPX6PCcI/ZLo+eK/VB0LeaqV48OqBOyMjlzQeL8qKTB
 Arvjwm4YaTdWMye+QGx9zsQvBxydvy/kaCQNC5mKJePxLLrJb4BnQsakJpCYv4Yd4tFoAjnaSmS
 w4BmtJc3RBOBTetH8NXe9RN0hzN2/PiYHzBfdO46pG0RISxHj4tXTGjV0spWPG/PNmUtjR50i73
 4bwg75prtZ9GZD5L15uRqBu695nCoRowEpPDI+qvHaDC5JI/THcW2j245Fvz9oK9p8XSmMFp3kb
 +gyrir68S1C5xkwN+nZSh6JAcQbZ0+CR/fAPDBA5xswumKU18NlZfbyR0JZpZDhE9wXGr5Ym
X-Received: by 2002:a5d:5d86:0:b0:4f1:37a2:ce2 with SMTP id
 ffacd0b85a97d-4f137a20de6mr27779611f8f.40.1798496700885; 
 Mon, 28 Dec 2026 14:25:00 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.24.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:25:00 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
 David Lechner <david@lechnology.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v3 2/4] drm/mipi-dbi: Fix buffer overflow in 9-bit SPI writes
Date: Mon, 28 Dec 2026 23:24:51 +0100
Message-ID: <20261228222453.624081-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
References: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without a D/C gpio, mipi_dbi_spi1_transfer() converts each byte to a
9-bit word, stored in 16 bits. The length is in bytes, but the loop for
RGB565 pixels handles it as a number of pixels, so it converts twice as
many bytes as it sends:

- it writes up to 32 KiB to the 16 KiB buffer, for all the updates of
  more than 4 KiB;
- it reads after the end of the pixels;
- it skips every second block of 8 KiB, so the picture is wrong.

This needs an SPI controller that supports 9 bits per word. The code for
the other controllers is correct.

Stop the loop at the end of the chunk.

Fixes: 02dd95fe3169 ("drm/tinydrm: Add MIPI DBI support")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 1583f7248573b..463dd72f35dd2 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -869,7 +869,7 @@ static int mipi_dbi_spi1_transfer(struct mipi_dbi *dbi, int dc,
 		unsigned int i;
 
 		if (bpw == 16) {
-			for (i = 0; i < (chunk * 2); i += 2) {
+			for (i = 0; i < chunk; i += 2) {
 				dst16[i]     = *src16 >> 8;
 				dst16[i + 1] = *src16++ & 0xFF;
 				if (dc) {
-- 
2.53.0

