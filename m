Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF49C606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRokSB13
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AC38112D57;
	Fri,  4 Dec 2026 08:04:07 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BEF7112D57
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:04:00 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so3893535e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 00:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796371438; x=1796976238; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MblPW6wM9u8bJdhjA6Rk8RHLeibaWtpJMpq8cGDFO3k=;
 b=uRokSB13RyzH9OcKfMNzIEycNoVawbHy+Q3mQUxG+3RybN7wDKPgZ8fKscsgM7SMm6
 c3QxC1hkqBk2EFIpVDGM1iAvHWOkl/RK0ZHNQETkLZhL4FJ8iA6p79AmKakdf+foi7QN
 MnMGcdCanYIDzedatqaDfGKwF3IqUbRg6Hc4rA9cSrwK/5iuOe0kD6Oib/iiss+DfJLF
 9kOGha7qPT94/I/p60Drx+3Fse/npjD0QKhdqTZKBodhO3sjzfRpwBjy3V5pGQDz2xq7
 4tmtxrG02woPce+VqIhOiUTPDHG/7deMqyxotryHc9JH16Ie9S73NdZmYZ2E7x4NcV1h
 VtKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796371438; x=1796976238;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MblPW6wM9u8bJdhjA6Rk8RHLeibaWtpJMpq8cGDFO3k=;
 b=NV5paoSKRNAmK3dJ4lrbVLImHnHkF7XGHQLjrxT/4+E+cEujQA5G8aNdhK1ip4isX/
 DDmHRgu1K1X0aFztwr0NYCHZhFaPqMWo3vJrKr44NyT7gyP3Pf1006dw2JJ8BvFlV77J
 xsCSMwVTcX0CM0S3Ue+8YsK9IeyHr1etRLnZWsv4eUpo4LhBiyufJaS7vovtM7lZpJSl
 cR6V59VI4bMarSIB9pKpSRGrfu8FpwZwh9G2aNOnqgvjgQDuO3TF/2HPIonfczD4DeB5
 tslum3ZkMxSBLLBLh4W8ebi9VW4+0bmO06buB1GQBOzUOdEmx7qqY/5Od2pf/0Dc3Guc
 dSWg==
X-Forwarded-Encrypted: i=1;
 AL+hErE+Qtk2Ng0XJWrMH/FeG1H/Ggbyt3f1t8eFtV9bK2d5L5ULwHksBz871cI4BkHdrDaoRanhIt5lDIM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9dNJyHtnrnCnLzoMhMosaGNPgy1NWZF3brduC15kIx/k8P3jNi
 ZYxkQhv7Tax6timOYf8BWw/Boz+JT25csZSoYlQcAWmfEfZ3PFwPdd6a
X-Gm-Gg: AZFdTZfCDsKG/5V7ZGS+hDDjuD61Mq14p2knme8oQEDQd7Gh9xp47SzA6Gzzfbwh6er
 gC5cTLHP+WONBQo+FKlO4FyPgd9j/HzpjR0KwUYob82YFhddf3CNQql5TdyNMSz9E89RoYG4Obk
 2nG2g5tUEQZIYSi8BoyB3D8NL0GZI1D78Arc3cnSm+5OquRI9fItrjU46Kb8ODWIORdGR1lFaFZ
 mEHBV+mLYbAZE9juv16KAGE3M3gKo+xmIDU2H4QWrk5qCweHsp/Td79v2pqYWLRlkwBoEpjpDYl
 Am+6I+yfH0XktOmti63yNJD/YzGFGRJucQS6BLmOxi9vF8MicTulUnUw1r0AghK9sNyVsrW4r+S
 qlIU9DqiE3ophC65blqj1guqBtig7jtiIdJ/DtX6Lgeu0OPBZA+iWP2YeJZYq28Zc8ShBmQ+Ap7
 Fa+qiAgw1Zbq5drnl4wstCj7Ee3jqAV6MkT3SCG80BeywF2MZN9+NTxAgW0DCKOUBmTyxRlf+wX
 jFafaQlJ5UostJgJimowhXhdc+NIVPNTS3CiCmdKHI7ZXCy/7lFwsLpNRfzH2AHbR2tOp9Q3smK
 LdKBee6wqS1If7NDdR1UbMfQEDC9WLfm6VAo9JL5Hg4YtMo+axr3
X-Received: by 2002:a05:600c:4595:b0:4bb:6c71:b268 with SMTP id
 5b1f17b1804b1-4bbeb8ce499mr19158105e9.6.1796371438253; 
 Fri, 04 Dec 2026 00:03:58 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8b54sm3407139f8f.17.2026.12.04.00.03.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 00:03:57 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
 Melissa Wen <melissa.srw@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/vkms: use the block height for the vertical stride
Date: Fri,  4 Dec 2026 09:03:50 +0100
Message-ID: <20261204080350.13217-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vertical step is the block pitch, i.e. pitch times the block
height, not the block width. R1/R2/R4 have a block height of 1 and a
block width of 8/4/2, so a vertical read walked 8/4/2 rows per pixel
and read past the buffer.

Fixes: b52fd27356af ("drm/vkms: Introduce pixel_read_direction enum")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_formats.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 7f1f29b589e8..6f3ade34fad4 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -103,11 +103,11 @@ static int get_block_step_bytes(struct drm_framebuffer *fb, enum pixel_read_dire
 	case READ_RIGHT_TO_LEFT:
 		return -fb->format->char_per_block[plane_index];
 	case READ_TOP_TO_BOTTOM:
-		return (int)fb->pitches[plane_index] * drm_format_info_block_width(fb->format,
-										   plane_index);
-	case READ_BOTTOM_TO_TOP:
-		return -(int)fb->pitches[plane_index] * drm_format_info_block_width(fb->format,
+		return (int)fb->pitches[plane_index] * drm_format_info_block_height(fb->format,
 										    plane_index);
+	case READ_BOTTOM_TO_TOP:
+		return -(int)fb->pitches[plane_index] * drm_format_info_block_height(fb->format,
+										     plane_index);
 	}
 
 	return 0;
-- 
2.56.1

