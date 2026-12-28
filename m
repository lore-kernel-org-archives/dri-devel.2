Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB304606A335
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWA+lHwt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BCBE10F25A;
	Mon, 28 Dec 2026 22:25:26 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76A0010F286
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:25:00 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4f15bc78ad7so1429061f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798496699; x=1799101499; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
 b=IWA+lHwtAkzg6rhnTs7yVudaSAiNsaEaaWytDLeiaXE/HUeTV+55M9OLXC7vpBrjr9
 zIWl77j/fx4JAuJo750w5fBYEr81KwsjGw1UY+m1DZ8pz2ltCFTJZTOHNgor2P8ssNOt
 jzAtfbK5ZnZ2AOH2ieDwynrQmn1HhrMh/SaTK4gdMiAkZDIUAk/4Sr565C0ygFib62UW
 Pqdw9J3Sp25JvaGaiL9QHF9fZ+LZMTo54R5Pl0/PMnD5XdzcJkKKnWTLxUX3s/EcP/FP
 HZsqyX8qbOuLW3NZqF56N776MJ7eLbjcNvicZCsFRVssuZTWSho7y1yXeTyNK/4rKe1z
 skDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798496699; x=1799101499;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
 b=ZBfc3jod4758CRKJhuWg1IokXZSRRi9fMi6rZCj2Rc/Rh+yr1841DICJuIRbcQvQXQ
 7yCRyVAwqYUPWghyySNjjJZdwTuN9HSKpDn+wDqTDb7oVqBTswY9NKirgpMzVdBQuKCo
 Zw8s0sILN/DH7y8NSGPNTH6JiJxK2NkN1PY4YtWao4i4U6KLuweABI7l1S3Hpaf2mKrN
 WTnoWkej0aVZUlT4Se7It/EAT+ltdL5jjNpL53VVaGd1nZFnCZcdiLyZ+MSkgWS6DStv
 bGxfKaw3sfDUuERAZY4mfRh4pkEJwoYkT7V+Px8Iv4TF5HTl6qrGVXEcot0QgOw86HvN
 de5w==
X-Forwarded-Encrypted: i=1;
 AL+hErGMeRZ744f9KqAvNv3PJOEy9ILg+hKOTVwEmAoMoS/GfdU3hLDkRLAw26Hka33gJCBSsDA6KzXZckQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG7AvOSzDagOBzdk3Zvf9pzPZrD2XJfczdX8EK1pPOHloxUWmqE
 XpMa96onX1gkSQNvP4A3T/aKR2/otE1/saeIJbh4cKG+Pj1zih5K0iGA
X-Gm-Gg: AZFdTZeMB22VFIH9skwQQ/olgB4UKstVTn9g8Bn0lSm7PmDLhpMfquP7lMQ1avEJBww
 SACkol7F9MLmNSBNUJX2UxoHeEoHfWve2HfEouO6fRFN5Km9on+KYTnmqNgsR3UyUPN2bBTD2T6
 2q3/0BI/if4a3xrzUcvN/Gq8n98ywHxckS+TYp5hjTvCbOTcODq4ixuq/FIYbUVB7xN5pNFxVpP
 fXd/g2qiObK8JgBxfARuoUjJjDR17vqM6t5SmI4VOMxD8RE0N4svo0ibi81AgM43cdM7eRWpz5d
 KayHeqZQxsv8lt8cWceOa/KpioZD3YI1OCBgOKzUTmwYS1PFVyBHXIHd/G/YN9DtjNN7k/6NX6B
 FPOTazWtkGkSjCEHIBPHwSnLs2/9TwsJWsJD4c1M5337FHE1rhOXLIjuGvC+U3leFlbIBNuZhOe
 BGmjDzhUJPUkWxWl0n3S9kUeESeGvfFAoYq52Voi3+6wEKMBZDDgphK41jQyZ0aiqezXHrWGhAM
 /48WTiDEhsua/CwUV7qlaGp0egI2sypt7n98ND5LPEcJzOP4QIObxLuHzzvHESeGHUqZKrSB+vE
 bi03DQzAkL0UAJ7o3splNZcrgXa02p/fJqsAirkZ7lDj3I0r0GetLF0ylM1fptU/0RK6EZmn
X-Received: by 2002:a05:6000:25c3:b0:4f1:6db0:fc29 with SMTP id
 ffacd0b85a97d-4f16db0fdebmr4325381f8f.26.1798496698812; 
 Mon, 28 Dec 2026 14:24:58 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.24.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:24:58 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
 David Lechner <david@lechnology.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v3 1/4] drm/ili9486: Don't widen small pixel writes
Date: Mon, 28 Dec 2026 23:24:50 +0100
Message-ID: <20261228222453.624081-2-angelo.compagnucci@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Waveshare displays need 16 bits for each configuration byte, so
waveshare_command() widens the data of up to 32 bytes. It does this for
the pixel data too. When an update has 16 pixels or less, the display
gets twice as many bytes, with wrong colors.

Never widen the data of MIPI_DCS_WRITE_MEMORY_START.

Fixes: cdb702a65558 ("drm/tiny: add support for tft displays based on ilitek,ili9486")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/tiny/ili9486.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tiny/ili9486.c b/drivers/gpu/drm/tiny/ili9486.c
index 755aac1f749bb..7167f164c32a5 100644
--- a/drivers/gpu/drm/tiny/ili9486.c
+++ b/drivers/gpu/drm/tiny/ili9486.c
@@ -84,7 +84,7 @@ static int waveshare_command(struct mipi_dbi *mipi, u8 *cmd, u8 *par,
 		goto free;
 
 	/* 8-bit configuration data, not 16-bit pixel data */
-	if (num <= 32) {
+	if (*cmd != MIPI_DCS_WRITE_MEMORY_START && num <= 32) {
 		for (i = 0; i < num; i++)
 			buf[i] = cpu_to_be16(par[i]);
 		num *= 2;
-- 
2.53.0

