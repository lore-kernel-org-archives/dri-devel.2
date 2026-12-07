Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE066606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6oLKxNA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 057DC10F075;
	Mon,  7 Dec 2026 08:49:29 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FC2410F075
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 08:49:22 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so20406345e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 00:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796633361; x=1797238161; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KzdEh0f/M61/92uxYI5maB5Wvg4rctSfzLCy1QUvNDQ=;
 b=E6oLKxNAFGPO1wBopbxAvaE/Qqtxo/WYbnHkFrQgvxBl19vGwS6p0uRIUX0SdVAsga
 Y8VaAMS6T50lro/HMNDf/W/ZqrKxNeTTIvADK+TPk/Jqw78wG/reuleFhyyRiHroUsca
 SGIH9dYKFVyBK8zB/IWnDXmutRRIsLRiJha3kHN6O4YgB+OcPKxghxebma5Hb9n0hlHH
 4HM7QYZqNvAt/E2wERNz2aNfhomdxGOVDEVuA50foUQElbVlPW5AnwEdrgtmFnuxrTMp
 GkEM2fQUJgKUzL0IBDtrZBypiKB0PYmQvW1S8Kw8Of8DpmTw3It2683zhie0k0XHKiE0
 4t+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796633361; x=1797238161;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KzdEh0f/M61/92uxYI5maB5Wvg4rctSfzLCy1QUvNDQ=;
 b=gWBRyrzjlNk77sRvKXSHnue/X43Ke/dLfL31kvsuRzDN13qSDYUHIayUHlBtb13Evo
 K77Sut1RcdrOjGSrvWXbmBtK6FVUFj2ylv6D+ZKY5uBeo/MfW5b4/ruKwlZS5lvkV4tX
 QrXaagSzKuaDHzs5OJ2xtSF7/hKpQOsLNWFbeESXuK4dIryOnTobRceyZ04E888kDZWg
 LFn131sBIdpC23ygKtQkPEV4yvUTIduRORN7irQVrwLh8SgZJ0DtO7c1jvWDKzaSPcS8
 n5E0F8khikoAGUX5M7Bz3X2/5PpI7nlRdCiNaBmWsTDYJWO1GzRx8t9gAEAk3tXbAN5D
 kNVg==
X-Forwarded-Encrypted: i=1;
 AL+hErHHOyT5dz5dAkSyfkDiy5dG30l83YuiRT6yMn6cIvls1np2T4WSapd0OMswQeniIMk5wQ5PWZZuW7w=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+uho7aAcOVloZDzowk9+Zhjq5s8GxA2a3c06Fxvws4gntR74bY
 nWFiLgY8dH4FjgrNzh0WkYt798jHJVVJF6FQ5/yL2Cs6EtYP+KnR9ooY
X-Gm-Gg: AZFdTZecznuhgYy+5Cec0MXwbbs1AjjJE0N4wOwiC6HvrvckEefDW8/+yt7J78lCZDo
 eo76HifkMBLeBNC8B7tXuRMiHVF6ZJGmtvPr43X5gHQOazya2hzAffGWTiVP+MLFc7SB5OWCjYj
 +kSUDr4GGqrR95eaAYu1dlgoLe4hqXBjl0sn03ImSdUvBMv/4pCZKeVEQLhe2qP9C9v0O0NrBhK
 SuTwPT/nthHHtRrGDRA8mbnsWq1TBfLnAtC3j7InqESMO5Fm3TgP8GJKzgPUCt3CjdNK+MKo0AZ
 bfZKTlCGEqPawe33qZzcpTkOidbSRT+xBFxSnv6RSCFPiKjnNc6xfwvmuthhIUhDlpVluQ662eJ
 bmNS8a9pfCQVNjSkIgZEWEJUK9PHctg7Rn8ZvjocxlfavzhuaqYs6FxwSiq+aRarsxPMCtznHKj
 6gbX0fYHbP7Q6FA7SqsSfJOI1NKQu3QrRmDxLAUUPwyNnYpxbkZDdfY4j3bmiVbLpGvFssuMx1L
 Hhw85CXxee1KJExcTTJJt2obvcabtHxEKBrVUhvqWHGqj2LcNMActBRWVMwz6JCf1ApFYu3oKf9
 zt4nRU/Y3YQ4vB6c4fDTS7erzd7L28o=
X-Received: by 2002:a05:600c:3543:b0:4bb:7033:c938 with SMTP id
 5b1f17b1804b1-4bbeb8cdd0cmr211636515e9.14.1796633360800; 
 Mon, 07 Dec 2026 00:49:20 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2ac245sm247120985e9.13.2026.12.07.00.49.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 00:49:20 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
 Melissa Wen <melissa.srw@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/vkms: widen the packed pixel offset to size_t
Date: Mon,  7 Dec 2026 09:49:14 +0100
Message-ID: <20261207084914.8120-1-oaroraetimis@gmail.com>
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

block_y * block_pitch can exceed INT_MAX: the core only rejects a
framebuffer when height * pitch + offset exceeds UINT_MAX. A negative
offset reads in front of the buffer and can leak it through writeback.
Reaching it needs a framebuffer larger than 2 GiB.

Keep the block pitch and the offset in size_t.

Fixes: d6dc39e49567 ("drm/vkms: Update pixels accessor to support packed and multi-plane formats.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_formats.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 6f3ade34fad4..72aeed28bb11 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -32,7 +32,7 @@
  * With this function, the caller just have to extract the correct pixel from the block.
  */
 static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x, int y,
-				 int plane_index, int *offset, int *rem_x, int *rem_y)
+				 int plane_index, size_t *offset, int *rem_x, int *rem_y)
 {
 	struct drm_framebuffer *fb = frame_info->fb;
 	const struct drm_format_info *format = frame_info->fb->format;
@@ -45,13 +45,13 @@ static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x
 
 	int block_x = x / drm_format_info_block_width(format, plane_index);
 	int block_y = y / drm_format_info_block_height(format, plane_index);
-	int block_pitch = fb->pitches[plane_index] * drm_format_info_block_height(format,
-										  plane_index);
+	size_t block_pitch = (size_t)fb->pitches[plane_index] *
+			     drm_format_info_block_height(format, plane_index);
 	*rem_x = x % drm_format_info_block_width(format, plane_index);
 	*rem_y = y % drm_format_info_block_height(format, plane_index);
 	*offset = fb->offsets[plane_index] +
-		  block_y * block_pitch +
-		  block_x * format->char_per_block[plane_index];
+		  (size_t)block_y * block_pitch +
+		  (size_t)block_x * format->char_per_block[plane_index];
 }
 
 /**
@@ -75,7 +75,7 @@ static void packed_pixels_addr(const struct vkms_frame_info *frame_info,
 			       int x, int y, int plane_index, u8 **addr, int *rem_x,
 			       int *rem_y)
 {
-	int offset;
+	size_t offset;
 
 	packed_pixels_offset(frame_info, x, y, plane_index, &offset, rem_x, rem_y);
 	*addr = (u8 *)frame_info->map[0].vaddr + offset;
@@ -128,7 +128,8 @@ static int get_block_step_bytes(struct drm_framebuffer *fb, enum pixel_read_dire
 static void packed_pixels_addr_1x1(const struct vkms_frame_info *frame_info,
 				   int x, int y, int plane_index, u8 **addr)
 {
-	int offset, rem_x, rem_y;
+	size_t offset;
+	int rem_x, rem_y;
 
 	WARN_ONCE(drm_format_info_block_width(frame_info->fb->format,
 					      plane_index) != 1,
-- 
2.56.1

