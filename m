Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8D1606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6YyzRdV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B81D110F0C9;
	Mon,  7 Dec 2026 09:05:39 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF36210F0B7
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:05:33 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso3148911f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 01:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796634332; x=1797239132; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Fx5J4HD8YUEbrMFb/5aaMo0be9kn9sHkRZuAig3rvA=;
 b=N6YyzRdVUFO6e0QlTjmH0J8B47OEOh5q3w49rZ5YS0z2yOskKA2Ky7d82lITH205/v
 w67ZQWPo1HYQsK3C0DZKWfTqu4BS5riVZUtmcJkYygoc9FNhNQWHi8f2V5hUpImV/YQt
 NDIPkiqBBv+BX6VuxSQlwn+cIQJRiqPk+arIAsm8Z8Ti8cOEeRMym2u1ZAG8dzlNHxxy
 GcMINE38w3eA+l3VgBVvM42HviDfoOlB0dAkcn6HvcCDFf0No7Iox37b32OQHmZW5UB7
 5I5rgZnmUUuPOtm8Wv8KF3koYVVgysTlQenq6FZsMG7CCkZduF5h2xcUuws23hDWzmyw
 YkNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634332; x=1797239132;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4Fx5J4HD8YUEbrMFb/5aaMo0be9kn9sHkRZuAig3rvA=;
 b=tgSfpV329BM2hx22Ian8vCMcY4i4jqPegEX0YqxYpnjplTEfM8u5HYt1/AHmz7ASKp
 F6wzbYKg5GSyljV6VoTqNNv+tRl22gn4+0bqiRNDd0EqzVRzWIS+ZFiKoMggoS2EokNK
 tLvu068InAfbei0Mp3ZggTogZOGzAoobw1ZuGhpoyfLqzLDDUaPmSddtsotBZTXeJYuN
 kb05guRCOCilmwMco7GXv/CFc9j4f6q/75JSmCUYAIlVzR3R9ScDaIYefKU8NTjUpQ9k
 0HD5SuvFjKCTzvThGqGG2NClEe/eLdKbEtNFMof9PAIJs4Fphgg9PQfWqW1Nhi0Ap/tF
 V2Tg==
X-Gm-Message-State: AB4q+uGqW2JbwyGAtXF+wLuzDt8kW2jg/8t1nAcyjd08qcIe5ra1TCie
 L7B/LjUqcT11b2oa+kuIQRLvQM9sMCrYZCo1HTlI3ma8gfj2KUMjO8mu
X-Gm-Gg: AZFdTZeLNf8yxVLM5NCDzcU1rZNPdkyMdZQjAafuW+8G1AJRKBgvtZXWb2Qk6JIQSaS
 pL9PKegJpNSX5uA/a357jQj8hUDFVXYC2YmMOyVS9/iAWQ3Vfy87rNs+hSaMmXRH05Tbh0e3ld7
 4byKHhIawNYBFn/Y+90x00xg0ATsV/jHcjR5VX3zh/UiREn5YByHPIFf+v3YKwtrhhHd7NZHcz6
 PCJRKm5le3obIhBtuqHW8GLc7yK2u2kJ1Gs1FMZ9FuHoLwVJQihJsaC7VkYSl+A5yZHgMcxI079
 d9WBkcEuK1+aDNmt6iTnJEg1aAsgRkm8dSQw6dn1+NE7qgiFVLHJITomP+By/Gq+ey/Aas8Y2s9
 VrlgZ7TBHrblKGzQ6BbTAvgDb/RXQBrUAvv5gF1R2Fwgj74MT3KBJ/IwiN9T+jRwxqQW9YZ1XNA
 I3QCimqN4NW8sFHkUmbEHZLOl8BAvTyB6+zIJFM+mBawQHYyZ6PgGgbY0FCVkko8PvrHXrnzmfv
 d3LDAUVasQFosD4JM2YQPOaFlBjgnDzS4mPZ9iNj5uWhDFsil9k7ZzpttvWz7Rm9zAUmOXIATh0
 zyOJsM/vr+OJBwJQ3sxJ0jJUUwyxkPM=
X-Received: by 2002:a05:6000:d1:b0:4ad:d65:ab13 with SMTP id
 ffacd0b85a97d-4d1ecced5ccmr14786386f8f.51.1796634332141; 
 Mon, 07 Dec 2026 01:05:32 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0c9bsm23367053f8f.3.2026.12.07.01.05.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 01:05:31 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mairacanal@riseup.net>,
 =?UTF-8?q?Jos=C3=A9=20Exp=C3=B3sito?= <jose.exposito89@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/vkms: widen the packed pixel offset to size_t
Date: Mon,  7 Dec 2026 10:05:21 +0100
Message-ID: <20261207090522.12675-1-oaroraetimis@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207084914.8120-1-oaroraetimis@gmail.com>
References: <20261207084914.8120-1-oaroraetimis@gmail.com>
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

block_y * block_pitch can exceed INT_MAX and make the offset negative,
which reads in front of the buffer. Use size_t for the block pitch and
the offset.

Fixes: d6dc39e49567 ("drm/vkms: Update pixels accessor to support packed and multi-plane formats.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
v2: drop the redundant casts.

 drivers/gpu/drm/vkms/vkms_formats.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 6f3ade34fad4..5a1b7c6100a7 100644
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
@@ -45,8 +45,8 @@ static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x
 
 	int block_x = x / drm_format_info_block_width(format, plane_index);
 	int block_y = y / drm_format_info_block_height(format, plane_index);
-	int block_pitch = fb->pitches[plane_index] * drm_format_info_block_height(format,
-										  plane_index);
+	size_t block_pitch = (size_t)fb->pitches[plane_index] *
+			     drm_format_info_block_height(format, plane_index);
 	*rem_x = x % drm_format_info_block_width(format, plane_index);
 	*rem_y = y % drm_format_info_block_height(format, plane_index);
 	*offset = fb->offsets[plane_index] +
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

