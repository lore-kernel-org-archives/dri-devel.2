Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C175C606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 17:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPpD2fKk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E64710E642;
	Sat, 28 Nov 2026 17:16:05 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53AB110E4BE
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:15:57 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso4140868f8f.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 09:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795886156; x=1796490956; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c1vMoZUCJw13vyPeszb282xZTnsQv5ULf0cnvYycJTE=;
 b=FPpD2fKkxcgB5kgnE40fDXKqRaqDXbLkrbWCGyIMopcp5XNZV6WTokWLN6mxQbdOEw
 TjVDlzi0YTbgvNptTyItY2ODTNwnghM2GGqnkkvSnoHmG31GOTVoVlN42D1ovUrO+xCY
 X0V5Y+0lbxiTqCfVyXVnUtN28LCVfI95Neca/WcBFCW+BfR7ag1/lrqWojxSnvuhZyLA
 /HxBvUaezfCmD5HtxjZsT3Hm8VFpyq4qFwCCqZfdeLx49HqwKh8CXwWDcM058XRoKt9K
 BoCS/CQ7yKYo+RSH559SDAJBlZbkenGiXCEPkCcRoazXgNpn8nt3RqksSaei5CTWtBTp
 Wraw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795886156; x=1796490956;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=c1vMoZUCJw13vyPeszb282xZTnsQv5ULf0cnvYycJTE=;
 b=AGx6IJ9Eg8vMEYDBJL5TcmUcwnc8mLxm1dXo2NBC/PTK1O9LgzQIQpV0AH2l3uKCEi
 c14hmpJDMG2TV2VrfI1ChJPislNV6dlpe3SOgqvRbEzSSZuQ4Ueg6ig2slgrsdOZbzNg
 VMleu/iJKR2g8QXZBBEXpO29hRTh2+08GzlARqZ/rCqtx3HmP6X1lF9zjQFbZm7i2TCH
 ogKYDt4i3DI8wFH87cK0L2EYAvX95/6bm3xiasA9+xReJ0XjoE2vvfWBjwU0iLpO93c6
 PPhIi2JMDbXkO3IrI6J8VvaxkguKgjLg/e21HqkEN6NLQJL3RO0OIGX4ZLQ10FY/x1aH
 kAYQ==
X-Gm-Message-State: APuU4Z8xohdmzWjNqfKjPm8MxGzGj1lUPoi4n0LUu4S1mux5c7EeL6oy
 weqsvOv4eQTAdrLNpkdp/SscZZZHDVmD474JJlK7QDS9dXuTXhMTihsG
X-Gm-Gg: AZFdTZfZRyILA3mZhwICbpGsRQb2WerwPV6vTbOQ4irPGgUIQiN584AO4UheqGIinrV
 BFW5CwLAYTL6SXAZWM75nt0XNzdjN7HLBoWWh3j80Nixs/BYpY2Hdv6GUVHwyz/OJYd2V003dd4
 cf5wNdE2lmQdIVwq/wB2TJR2jZzslsFbtBiAkvGtxeg1w24rra9l/EX2S0h8rIsFbQVEkZUyjcM
 CaFv9JLnosvGl71WNemAKaJikMzNvouZf47uK6Un97cUagCP7Tk+HjchWGUMVOYw28uEHYNr+DX
 uFgnOox7t2uqKT69tJfLa2Pc+5VhyLkrYk6v7hXZbpEAUNJg1yhvphwU9i/yXNgvVAGNGznA4Do
 lumvyKDDrMPkjoMB+hRJ7bfcD8nD8k83YjEQ1iYGMQmVprXqkUkvLMZhF7j/GYBPckLKKnvf+XZ
 Yisd1+dZLJibXVaryEZAVmds3USYbmyl/LHgYbzVSrv8wr+O5SlMOnTMz9oDGzgNcS3xKnJbWQL
 oK1iZdMxIw9HRuSmvkBsiA2XgmpJ1bA805a3nPzVHIbx0bZ177VhoheM6D/eQK3wrrzLY9nZpiU
 vsFHrrSfZ9fFX4PRkfR70i/Cg73GVnWAaFHwDQ==
X-Received: by 2002:a05:6000:40ca:b0:4a3:976e:27a2 with SMTP id
 ffacd0b85a97d-4abb5146238mr55055874f8f.34.1795886155636; 
 Sat, 28 Nov 2026 09:15:55 -0800 (PST)
Received: from [10.56.169.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6baa3c4dsm45654229f8f.46.2026.11.28.09.15.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 09:15:55 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Sat, 28 Nov 2026 18:15:20 +0100
Subject: [PATCH 2/7] drm/vkms: free the colorop whose initialization failed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-colorop-v1-2-dd79919f822b@gmail.com>
References: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
In-Reply-To: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Alex Hung <alex.hung@amd.com>, 
 Robert Mader <robert.mader@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, Simon Ser <contact@emersion.fr>, 
 Daniel Stone <daniels@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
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

The error path of vkms_initialize_color_pipeline() walks ops[0..i-1],
but ops[i] is already allocated when its drm_plane_colorop_*_init()
call fails, so it leaks.

Include it in the walk.

Fixes: c1e578bd08da ("drm/vkms: Add enumerated 1D curve colorop")

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_colorop.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vkms/vkms_colorop.c b/drivers/gpu/drm/vkms/vkms_colorop.c
index 9424b1994239..ed557a1c6a05 100644
--- a/drivers/gpu/drm/vkms/vkms_colorop.c
+++ b/drivers/gpu/drm/vkms/vkms_colorop.c
@@ -126,7 +126,7 @@ static int vkms_initialize_color_pipeline(struct drm_plane *plane, struct drm_pr
 	return 0;
 
 cleanup:
-	for (j = 0; j < i; j++) {
+	for (j = 0; j <= i && j < ARRAY_SIZE(ops); j++) {
 		if (ops[j]) {
 			drm_colorop_cleanup(ops[j]);
 			kfree(ops[j]);

-- 
2.56.1

