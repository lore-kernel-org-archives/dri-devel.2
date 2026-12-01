Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FCC606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OoYW59Un
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F59610E9B9;
	Tue,  1 Dec 2026 13:36:17 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7865110E9B9
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 13:36:11 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so121563225e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 05:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796132170; x=1796736970;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=u8Y7mYPHbxTFRYiQWp+Glf5XjjMco1Fj8HEG2fg3W7E=;
 b=OoYW59Unhh0dQEPEwbfUzuXgItb4GI6zXD+2NtS5PxFky5DUHrlPtb4qh0ualeHO1u
 0c4HnSqKwLrkG3G6lYlRri074px/byT/B8WhY2d2awY3FBapQfH9O0y2HeNdM+n9m8na
 7KWkDvY8k9nAB9whbHyVXiq0Yqkf4GDjgFNLK5uiYE3VjKfNtfXkuBJ7ODPOLg2JloJ5
 Mn5Ls2HnNTg7qXMBYiMxMjUTxlNuqnV7OSr7hPd/cD3fztauxExO7stH34r84ZvYE4T1
 XwT+dqOIeAbLxQch0R55cZzLpC1CQC0nfI6bFhaITuoB8mrFVsWN0i523w772xMqOhfD
 QGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132170; x=1796736970;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=u8Y7mYPHbxTFRYiQWp+Glf5XjjMco1Fj8HEG2fg3W7E=;
 b=wES8fJQalmm/UHNdgqeRToy91Zqkz5Vg1GsM9mWj39szuxRANOHmz3IUotkbXjKyKD
 BKljCc5SFP5VYm2HsQHs5oesYzE/1tdErUyC+4oaogNQhZguuQV/hetCjz0KtkPoiqiD
 kDCHVLAY+oIJkQYBSjXPqT3s70xtwtxszyPU3E7svkvbj6AynZUoHZX5j2Gt0rNOTfmp
 mSrLIY/q9bcOWZJsfIHGLWZbSFPLlJEqd7Md5Vj1lvF61+xp7mT6AwbFqOfwbhNv/R5n
 E7wJm9FxhC7uhAgOvD3Wr8jLTN1Kygi8RUPwbrl/ZX6Sw20up3UA4tEC68CPRT1RjzMg
 tbaA==
X-Forwarded-Encrypted: i=1;
 AL+hErFIKskSqRf57cLZGGWluTXk+2Ldu4RTPvYpjAG50WG+6Kd0KFJ+Z/zQ6WK0hmXp6M8uiSU/WznzGDA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z99Z3fruBnfQM9GopWrsMvW1m7qJpdQ0FmqsO31Li96WeGpP4U8
 te/pCqOeBgx32H3tLgCHbMAijRCtm+KjaCFl9cQtIkaMaZaimxlTzIbfWd+TZim9weY=
X-Gm-Gg: AZFdTZcTSOjnrp5oROvcc/6yusSBi2tRmssLEomvrj3btDQCr9K3tFierPZ47zOvaqa
 ySrM2AbNy0sDzuIENIC9jMnG6bgaSAsgxrMefTIakTMZZcB4R4jtmizyFrK/XwavBMSLTmPp7Rl
 qex12ZEKOYZJHgm0qujke8hbWcVbq3cl23LotlpW2b/qt4va4oQeD2b/I8MCSMz2ST9Ak8Y13LC
 W2lQz/LFCfM1mdOEPDfUYMjD95U6KAzmlZQ8K3KNBJpR8AgRqbdncnfWD0Y+2bqq+uve5tuKvRq
 fqorUEn5ATzXqw/pY3V3LC7d3I1Gf37/EMUbMRGd1rSpiJAffHi76LswFSPMa+okooOQbJcHPM4
 MFcnmTkC6cf0ywKfpcYoyjYWRO0DeXDUcY8CRnkudxHgOJGIv1r/w4HtJSlwzdI6S61MjCSM4hD
 kAhFkreYLCRO5DsZETC0pX4uZF1Un7aHtR8HIVte752gW8WUG+qCgbvrRIAIuSTsraBnWyo3jnB
 Um6TA6KOEi0qDnE9c55g8MFGXVl3yGwf9JPUjfkJxgrQh0wmIt4pAkfBC70WXMmFYxr5KYTRbme
 l5UDtySL2Tfzy4e9wsn/v5ojbBqYAq7gjwiFiQ==
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id
 5b1f17b1804b1-4bb9de0d5ffmr459256195e9.25.1796132169746; 
 Tue, 01 Dec 2026 05:36:09 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8960068fsm410454715e9.4.2026.12.01.05.36.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:36:09 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Tue, 01 Dec 2026 13:36:00 +0000
Subject: [PATCH] drm/etnaviv: set FE stall prefetch bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-etnaviv-stall-prefetch-v1-1-1e384b2325a8@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+2AE9CWXKW4CHFSByQtSQiCe
 PdS1w/eiarFtMLTiaLdqn0yPMlAiFvIb2Vb4QludLO4UVhbDt061xb2nb9Fk7a48SNNMUmanxo
 FA+EPdtzxa7muH2a7Iw5oAAAA
X-Change-ID: 20261201-etnaviv-stall-prefetch-7f5cf1f68ec1
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>
Cc: etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Stress-testing Allwinner T527 VIP9000 NPU with jobs from multiple
processes, I observed occasional failures where a "MMU fault (slave not
present)" error would occur and cause a GPU hang and cancelled job.

This happens when pending jobs from multiple processes have been written
into the hardware command ring, and the hardware is able to iterate
through them at speed, switching into different MMU contexts.

I observed that the vendor kernel driver (galcore) sets some Stall FE
Prefetch bits on the semaphore and stall tokens on some devices, and
setting those bits completely eliminates the failure observed. My theory
is that the NPU concurrently prefetches some data ready for execution of
the next job, but in this case it was prefetching them from the MMU
context currently being executed, rather than from the context of the
next job. Setting these bits delays that prefetch accordingly.

Set the appropriate bits in CMD_SEM() and CMD_STALL() when the hardware
flags suggest. This matches the vendor behaviour and completely
eliminates the failures observed in the original test.

Fixes: 17e4660ae3d7 ("drm/etnaviv: implement per-process address spaces on MMUv2")
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_buffer.c     | 53 +++++++++++++++++-----------
 drivers/gpu/drm/etnaviv/etnaviv_buffer.h     | 12 ++++---
 drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c |  4 +--
 3 files changed, 43 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_buffer.c b/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
index 99c91a9eecf1..87946dbe62ef 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
@@ -21,10 +21,20 @@
 
 #include "etnaviv_flop_reset.h"
 
+static u32 etnaviv_stall_prefetch(struct etnaviv_gpu *gpu)
+{
+	if (gpu->identity.minor_features5 &
+	    chipMinorFeatures5_FE_ALLOW_STALL_PREFETCH_ENG)
+		return 0x3;
+
+	return 0;
+}
+
 static void etnaviv_cmd_select_pipe(struct etnaviv_gpu *gpu,
 	struct etnaviv_cmdbuf *buffer, u8 pipe)
 {
 	u32 flush = 0;
+	u32 stall_prefetch = etnaviv_stall_prefetch(gpu);
 
 	lockdep_assert_held(&gpu->lock);
 
@@ -40,8 +50,8 @@ static void etnaviv_cmd_select_pipe(struct etnaviv_gpu *gpu,
 		flush = VIVS_GL_FLUSH_CACHE_DEPTH | VIVS_GL_FLUSH_CACHE_COLOR;
 
 	CMD_LOAD_STATE(buffer, VIVS_GL_FLUSH_CACHE, flush);
-	CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
-	CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
+	CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
+	CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
 
 	CMD_LOAD_STATE(buffer, VIVS_GL_PIPE_SELECT,
 		       VIVS_GL_PIPE_SELECT_PIPE(pipe));
@@ -118,6 +128,7 @@ u16 etnaviv_buffer_init(struct etnaviv_gpu *gpu)
 u16 etnaviv_buffer_config_mmuv2(struct etnaviv_gpu *gpu, u32 mtlb_addr, u32 safe_addr)
 {
 	struct etnaviv_cmdbuf *buffer = &gpu->buffer;
+	u32 stall_prefetch = etnaviv_stall_prefetch(gpu);
 
 	lockdep_assert_held(&gpu->lock);
 
@@ -129,8 +140,8 @@ u16 etnaviv_buffer_config_mmuv2(struct etnaviv_gpu *gpu, u32 mtlb_addr, u32 safe
 		CMD_LOAD_STATE(buffer, VIVS_MMUv2_CONFIGURATION,
 			mtlb_addr | VIVS_MMUv2_CONFIGURATION_MODE_MODE4_K);
 		CMD_LOAD_STATE(buffer, VIVS_MMUv2_SAFE_ADDRESS, safe_addr);
-		CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
-		CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
+		CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
+		CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
 	}
 
 	if (gpu->identity.features & chipFeatures_PIPE_2D) {
@@ -139,8 +150,8 @@ u16 etnaviv_buffer_config_mmuv2(struct etnaviv_gpu *gpu, u32 mtlb_addr, u32 safe
 		CMD_LOAD_STATE(buffer, VIVS_MMUv2_CONFIGURATION,
 			mtlb_addr | VIVS_MMUv2_CONFIGURATION_MODE_MODE4_K);
 		CMD_LOAD_STATE(buffer, VIVS_MMUv2_SAFE_ADDRESS, safe_addr);
-		CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
-		CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
+		CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
+		CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
 	}
 
 	CMD_END(buffer);
@@ -186,6 +197,7 @@ void etnaviv_buffer_end(struct etnaviv_gpu *gpu)
 	u32 link_target, flush = 0;
 	bool has_blt = !!(gpu->identity.minor_features5 &
 			  chipMinorFeatures5_BLT_ENGINE);
+	u32 stall_prefetch = etnaviv_stall_prefetch(gpu);
 
 	lockdep_assert_held(&gpu->lock);
 
@@ -206,23 +218,23 @@ void etnaviv_buffer_end(struct etnaviv_gpu *gpu)
 
 		link_target = etnaviv_buffer_reserve(gpu, buffer, dwords);
 
-		CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
-		CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
+		CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
+		CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
 		if (has_blt) {
 			CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x1);
-			CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
-			CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
+			CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
+			CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
 			CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x0);
 		}
 		CMD_LOAD_STATE(buffer, VIVS_GL_FLUSH_CACHE, flush);
 		if (gpu->exec_state == ETNA_PIPE_3D)
 			etnaviv_cmd_flush_ts(buffer, has_blt);
-		CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
-		CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
+		CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
+		CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
 		if (has_blt) {
 			CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x1);
-			CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
-			CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
+			CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
+			CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
 			CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x0);
 		}
 		CMD_END(buffer);
@@ -292,6 +304,7 @@ void etnaviv_buffer_queue(struct etnaviv_gpu *gpu, u32 exec_state,
 	bool need_flush = switch_mmu_context || gpu->flush_seq != new_flush_seq;
 	bool has_blt = !!(gpu->identity.minor_features5 &
 			  chipMinorFeatures5_BLT_ENGINE);
+	u32 stall_prefetch = etnaviv_stall_prefetch(gpu);
 
 	lockdep_assert_held(&gpu->lock);
 
@@ -371,9 +384,9 @@ void etnaviv_buffer_queue(struct etnaviv_gpu *gpu, u32 exec_state,
 				CMD_LOAD_STATE(buffer, VIVS_MMUv2_CONFIGURATION,
 					       flush);
 				CMD_SEM(buffer, SYNC_RECIPIENT_FE,
-					SYNC_RECIPIENT_PE);
+					SYNC_RECIPIENT_PE, stall_prefetch);
 				CMD_STALL(buffer, SYNC_RECIPIENT_FE,
-					SYNC_RECIPIENT_PE);
+					SYNC_RECIPIENT_PE, stall_prefetch);
 			}
 
 			gpu->flush_seq = new_flush_seq;
@@ -427,13 +440,13 @@ void etnaviv_buffer_queue(struct etnaviv_gpu *gpu, u32 exec_state,
 				       VIVS_GL_FLUSH_CACHE_SHADER_L1);
 		etnaviv_cmd_flush_ts(buffer, has_blt);
 	}
-	CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
-	CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
+	CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
+	CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
 
 	if (has_blt) {
 		CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x1);
-		CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
-		CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
+		CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
+		CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
 		CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x0);
 	}
 
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_buffer.h b/drivers/gpu/drm/etnaviv/etnaviv_buffer.h
index 4331ca8aac47..48039805f4c5 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_buffer.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_buffer.h
@@ -81,19 +81,23 @@ static inline void CMD_LINK(struct etnaviv_cmdbuf *buffer, u16 prefetch,
 	OUT(buffer, address);
 }
 
-static inline void CMD_STALL(struct etnaviv_cmdbuf *buffer, u32 from, u32 to)
+static inline void CMD_STALL(struct etnaviv_cmdbuf *buffer, u32 from, u32 to,
+			     u32 stall_prefetch)
 {
 	buffer->user_size = ALIGN(buffer->user_size, 8);
 
 	OUT(buffer, VIV_FE_STALL_HEADER_OP_STALL);
-	OUT(buffer, VIV_FE_STALL_TOKEN_FROM(from) | VIV_FE_STALL_TOKEN_TO(to));
+	OUT(buffer, VIV_FE_STALL_TOKEN_FROM(from) | VIV_FE_STALL_TOKEN_TO(to) |
+		    VIV_FE_STALL_TOKEN_UNK28(stall_prefetch));
 }
 
-static inline void CMD_SEM(struct etnaviv_cmdbuf *buffer, u32 from, u32 to)
+static inline void CMD_SEM(struct etnaviv_cmdbuf *buffer, u32 from, u32 to,
+			   u32 stall_prefetch)
 {
 	CMD_LOAD_STATE(buffer, VIVS_GL_SEMAPHORE_TOKEN,
 		       VIVS_GL_SEMAPHORE_TOKEN_FROM(from) |
-			       VIVS_GL_SEMAPHORE_TOKEN_TO(to));
+			       VIVS_GL_SEMAPHORE_TOKEN_TO(to) |
+			       VIVS_GL_SEMAPHORE_TOKEN_UNK28(stall_prefetch));
 }
 
 #endif /* __ETNAVIV_BUFFER_H__ */
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c b/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
index eb4b253ff835..ab9ee66efad2 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
@@ -32,8 +32,8 @@ static void etnaviv_emit_flop_reset_state_ppu(struct etnaviv_cmdbuf *cmdbuf,
 					      u32 shader_register_count)
 {
 	CMD_LOAD_STATE(cmdbuf, VIVS_GL_API_MODE, VIVS_GL_API_MODE_OPENCL);
-	CMD_SEM(cmdbuf, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
-	CMD_STALL(cmdbuf, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
+	CMD_SEM(cmdbuf, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, 0);
+	CMD_STALL(cmdbuf, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, 0);
 
 	CMD_LOAD_STATES_START(cmdbuf, VIVS_SH_HALTI5_UNIFORMS(0), 4);
 

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-etnaviv-stall-prefetch-7f5cf1f68ec1

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>

