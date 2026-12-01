Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281A7606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOAz6Qah
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F38910F980;
	Tue,  1 Dec 2026 14:59:12 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6487E10F950
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:59:06 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so10678732f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 06:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137145; x=1796741945; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2nW/F/893Kkv+ll7LjnfcCfJG6PuX6Nd01WSScQQhK0=;
 b=IOAz6QahTGZTCZBFxDIpw2MYT2qbUkm04AcgHJ+xPgTdMDTTXxdhvyOmjZgZsGmrcm
 mKF568HycetU2IOIzoX4ZHTRuIVANrz5Ho2Wk6xTytBTlSXyxj1JLZWBgPbKfgN+lz9e
 A0Gx6S9e3W6LO2eC7MAHE2JXLaHv7jyHyqJstxSgKMmXANT4W7W9+MgjD5cXps4OlAU9
 /tjNn6AwdSGUXHFnyaM4bOqDZXVNKunXxVq2AUoyH+Nsd5b5m0+d7+pOdudZ4BGVO4Ia
 NSdzl3yWiElOkdMdshDZqZba8qfB6ZycNs2UZWwPF2bpm16IxTBSJyOxr9DSSMLA0uVa
 jJjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137145; x=1796741945;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=2nW/F/893Kkv+ll7LjnfcCfJG6PuX6Nd01WSScQQhK0=;
 b=VSGOdvJUx1aU4vRlx89l6sU9NJr9lGZSN5QQWBGdDIkAtLlW6t7tcaNofHOy0El1uf
 xHlDpJdniz4YsLANcfNMasXyP7fTGuNde57Dvc5eiV48YKk/XAX4o5JCkLM6p37HVlwi
 0s54S/nucO9r06BHN6CIlSEWXslMRU8mF0vTFjUTvnKXiwj2d6pdvHKcZq4uhjtosDP5
 FWwRzPZynAKz2t5YK8oAm+wTvVEfX58Xux0+D7oLgpfYPqQ29jpXxh5hrwJPQr0yYBrG
 Tf2V20rqO3P2JSNFfssfTR/mgYX2nfnZUbFFiZKmz1tD5ySLr4xi+ob13KYI667GlaIU
 RG/w==
X-Forwarded-Encrypted: i=1;
 AL+hErERwpKZjrB1LsqPK5/pb3yKkn11xEyVmLmZFZzJMMPUz35z4lHOx7dxi4by5K9LlwrNQy9fE5kgYiw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9tnzaOg+sRZDf8pbAlLeXzFt8MeD6+DUq0ecl59dw5YvcqHiUC
 pC2u4B8GWDd+UopkspsPKwGVPAmgpSYduTOOZXLfw5DzfLXilpAoSC+Z
X-Gm-Gg: AZFdTZffEBVIP0Pgmm1jNpNyQXxBESb5a8kJQIoEjIYekvjOakXfC4A13xSkOfP9NJD
 +2GfQvNMYyb2f3Oh6SiZMKAaoi031YfELNQYknlblSn4Tqc+w3S+SgsMAUwt17WbmNbIk2o/N4O
 Q/yTCaiHtGZqFfiVBhSJRQ5wnMdSgB1kNsrNWXSHrssm/gIIvrc7b8SRiJ4s1SchGcZr5NltByf
 KXIp0mXFrBywA59i7UFcJIxK4iu4jjBOxUnYShMNcwbuNwBQl0xn2JcdfZh9XeNEwrZprxPKyzi
 +ztx0lcmnNU51JCDtCU8bpKm+HFH9K4dQYIDUTv4RnwoLph1tCv12cHtfYIOQgPFnFFw2q2Ezo9
 yP3alkNyA4uZjiNzZLJiwgWznxfAOfHg/qe9oFjjv6CjlFl8hBLVaJbapEHrtCOyIKkXSqxmm36
 nlC6NyP7ba2dN/LiM3iBbA6jdaUi0Hy3KAqN6aALRIGMcNkE0dkzaYJ9IUNstaVO9V71KCebiuT
 GjZKjfFOaRtMNp0mepDfCtmFL3tMBzbQOQpVT6loL+0LKl58rg+ZvXsOe6TYhORhC8sXC/6O+E6
 7gB6Q+FyJOA8AmsoLl9OmXqBWRx5a29bf5L6wDPKzE0oGMti14ZyhpW5+dGs7ofowb7Ynxuo5aa
 4iIiSXI54uxOlTEP4dYNfCSDDtTQvvIxhS4JXloFlNt1lJdbgJkY=
X-Received: by 2002:a05:6000:4545:b0:492:dddc:64df with SMTP id
 ffacd0b85a97d-4abb400bcbemr46223297f8f.16.1796137144495; 
 Tue, 01 Dec 2026 06:59:04 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b205443sm75691388f8f.39.2026.12.01.06.59.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:59:03 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Tue, 01 Dec 2026 15:58:54 +0100
Subject: [PATCH] drm/etnaviv: Stall the FE prefetch on MMUv2 flush
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-etnaviv-stall-fe-prefetch-v1-1-baead7d1f432@igalia.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqEMBAEvyJzdiAZ1INfEQ8htuuAZJckBEHyd
 +Mei6LqpoSoSDR3N0UUTfoNDWzfkT9c+IB1a0xiZLJiLCMHV7Rwyu48eQf/InZkf/Bg/GZGGWS
 Co9a/Qq//e1lrfQArbE8oawAAAA==
X-Change-ID: 20261201-etnaviv-stall-fe-prefetch-40cd052426ea
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Daniel Drake <ddrake@baylibre.com>, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, Christian Gmeiner <cgmeiner@igalia.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christian Gmeiner <cgmeiner@igalia.com>

The FE prefetch engine can run ahead of an MMUv2 flush and use stale
translations. This shows up as a spurious MMU fault. Stall the prefetch
with the flush, like gckHARDWARE_FlushMMU(..) in galcore.

Fixes: 2e145a224866 ("drm/etnaviv: add flushing logic for MMUv2")
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
Daniel Drake posted a fix for the same problem on a VIP9000 NPU [1]. I
found the same root cause earlier this year on a GC7000L with softpin,
where parallel dEQP runs end in MMU faults on pages that are mapped.

Daniel's patch sets the stall prefetch bits on every semaphore and stall
token. galcore sets them only in its MMU sequences:
gckHARDWARE_FlushMMU(..), gckHARDWARE_FlushAsyncMMU(..) and
gckHARDWARE_SwitchSecurityMode(..). This patch follows galcore and sets
them only for the MMUv2 flush in etnaviv_buffer_queue(..). An MMU
context switch goes through the same flush.

[1] https://lore.kernel.org/all/20261201-etnaviv-stall-prefetch-v1-1-1e384b2325a8@baylibre.com/
---
 drivers/gpu/drm/etnaviv/etnaviv_buffer.c | 10 ++++++----
 drivers/gpu/drm/etnaviv/etnaviv_buffer.h | 31 ++++++++++++++++++++++++++-----
 2 files changed, 32 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_buffer.c b/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
index 99c91a9eecf1..162c98e903e4 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
@@ -292,6 +292,8 @@ void etnaviv_buffer_queue(struct etnaviv_gpu *gpu, u32 exec_state,
 	bool need_flush = switch_mmu_context || gpu->flush_seq != new_flush_seq;
 	bool has_blt = !!(gpu->identity.minor_features5 &
 			  chipMinorFeatures5_BLT_ENGINE);
+	bool stall_fe_prefetch = !!(gpu->identity.minor_features5 &
+				    chipMinorFeatures5_FE_ALLOW_STALL_PREFETCH_ENG);
 
 	lockdep_assert_held(&gpu->lock);
 
@@ -370,10 +372,10 @@ void etnaviv_buffer_queue(struct etnaviv_gpu *gpu, u32 exec_state,
 
 				CMD_LOAD_STATE(buffer, VIVS_MMUv2_CONFIGURATION,
 					       flush);
-				CMD_SEM(buffer, SYNC_RECIPIENT_FE,
-					SYNC_RECIPIENT_PE);
-				CMD_STALL(buffer, SYNC_RECIPIENT_FE,
-					SYNC_RECIPIENT_PE);
+				__CMD_SEM(buffer, SYNC_RECIPIENT_FE,
+					  SYNC_RECIPIENT_PE, stall_fe_prefetch);
+				__CMD_STALL(buffer, SYNC_RECIPIENT_FE,
+					    SYNC_RECIPIENT_PE, stall_fe_prefetch);
 			}
 
 			gpu->flush_seq = new_flush_seq;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_buffer.h b/drivers/gpu/drm/etnaviv/etnaviv_buffer.h
index 4331ca8aac47..9b5e2c4ae2af 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_buffer.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_buffer.h
@@ -81,19 +81,40 @@ static inline void CMD_LINK(struct etnaviv_cmdbuf *buffer, u16 prefetch,
 	OUT(buffer, address);
 }
 
-static inline void CMD_STALL(struct etnaviv_cmdbuf *buffer, u32 from, u32 to)
+static inline void __CMD_STALL(struct etnaviv_cmdbuf *buffer, u32 from, u32 to,
+			       bool stall_prefetch)
 {
+	u32 token = VIV_FE_STALL_TOKEN_FROM(from) | VIV_FE_STALL_TOKEN_TO(to);
+
+	if (stall_prefetch)
+		token |= VIV_FE_STALL_TOKEN_UNK28__MASK;
+
 	buffer->user_size = ALIGN(buffer->user_size, 8);
 
 	OUT(buffer, VIV_FE_STALL_HEADER_OP_STALL);
-	OUT(buffer, VIV_FE_STALL_TOKEN_FROM(from) | VIV_FE_STALL_TOKEN_TO(to));
+	OUT(buffer, token);
+}
+
+static inline void CMD_STALL(struct etnaviv_cmdbuf *buffer, u32 from, u32 to)
+{
+	__CMD_STALL(buffer, from, to, false);
+}
+
+static inline void __CMD_SEM(struct etnaviv_cmdbuf *buffer, u32 from, u32 to,
+			     bool stall_prefetch)
+{
+	u32 token = VIVS_GL_SEMAPHORE_TOKEN_FROM(from) |
+		    VIVS_GL_SEMAPHORE_TOKEN_TO(to);
+
+	if (stall_prefetch)
+		token |= VIVS_GL_SEMAPHORE_TOKEN_UNK28__MASK;
+
+	CMD_LOAD_STATE(buffer, VIVS_GL_SEMAPHORE_TOKEN, token);
 }
 
 static inline void CMD_SEM(struct etnaviv_cmdbuf *buffer, u32 from, u32 to)
 {
-	CMD_LOAD_STATE(buffer, VIVS_GL_SEMAPHORE_TOKEN,
-		       VIVS_GL_SEMAPHORE_TOKEN_FROM(from) |
-			       VIVS_GL_SEMAPHORE_TOKEN_TO(to));
+	__CMD_SEM(buffer, from, to, false);
 }
 
 #endif /* __ETNAVIV_BUFFER_H__ */

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-etnaviv-stall-fe-prefetch-40cd052426ea

Best regards,
-- 
Christian Gmeiner <cgmeiner@igalia.com>

