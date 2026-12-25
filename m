Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4841B606A320
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gdEt5Cg6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9FBA10ECD1;
	Fri, 25 Dec 2026 09:33:21 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AD2110E00D
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 05:45:53 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-38abd922fc3so5149533eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 21:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798177553; x=1798782353; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MHW0wV8MsqK5aT3dglvyz54IWCn/FqigwsJOE3zWih4=;
 b=gdEt5Cg6TahSFJmtsOYIgjXKV/3noZQ8qqN9SIwydDbnrd/vTaxqjrim0ErCPBSvpx
 oH0qU6F4lsbmXkTooPrHsRaLmqfPthGhfhOdMsut/+EDRZC3e1Qh50mULsexit6/zVi8
 37TZTzy+kDB5EdRKEg5sta6G2e7TqGhHd3mrQuhJdDYAlMOMIIZ90mYZ6eaA13KunaMv
 U03sI+UCOUT/BWRaVMK7UK4W9X0HVQMOqJh8XsfKz5H9Yb4f4j4K7pLRW9eXMPhomvtn
 Fa14aYkG4aOe+g4k/5ortDSVB15q1VDd875PS8y0cW754D4KGQVzZD3zIotxaF+MGsaq
 xQvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798177553; x=1798782353;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MHW0wV8MsqK5aT3dglvyz54IWCn/FqigwsJOE3zWih4=;
 b=yirQHE/V/mvG98c4z6HZ6zP4BzTqs/IQXi/Y2P4oWxauajit6x6LAdogJQgyESbNe6
 FzFEn9G/+aSxrUQHELPrTDa/1OlvUPRlALQ7wT6n0ceWRUcqkBThar8PZFe/KSGU1fRB
 5hdMKODeFwn43FQE8MWp532o5VF9KYp/tzKAaVVSfSUeLQKs9yjF4UAjnSRGK0Z6nU/P
 uoS2g6Xo4+om+rKPqlHll81c56RzfWIKBJJao20vHXIX/jAEqAyGp+95QWWZS1xgyx25
 Is+PSE0u1ciFlUWAlf/Ei01ioS5yqG/huWr8vZ+F/0asRv0e4031WEoJyJCvTw66O52V
 9HzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGMZydNgbAYwNo79pKKzCacWC32wC1Z4Ly1jIhghBQDzQvaznFvafum5xp0Mx5jfekgL3AXTBXuOPE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFmt9RQI6Iqcq8MWxDxKtaun18VjnF+u4sJhlqHdGRL9Qw9u1Yl
 +PTrUWBP7uI2e9carcEk0pDSNG+w5uNS6OZ+Wo43YsydmMMUB9qnlDTm
X-Gm-Gg: AZFdTZdqPNgGf2Me/QamP9KOeohueyzOfH3LRIYx4M4Oua2kUxN75LmlvW8GFF44ZxH
 OT/S8qPRSyhAc4dJrXL/sY2HkQiRLvQnb865r5jx4/KDJhp3izG1ij0FHqx/rd3Kshd2Xs5RlQr
 nhCik38ZD2iuNNVXmh6xUY1iZvNDRgjSdeyve7Ux2ZRCTuO4l2GmA96x1Nk6giNHd6EH+hCpu4M
 y4kSqs77698ySC8BKvU5BmlQw0ri32kHmr0IPoJAlP9/fxP6hroTeNubGKKsaFGC9b2LHlCrtrR
 iVp6t7PLUC+4Kh45b9TFL/vSZgAMQFNXYQSufOJlzxKxnnA7Aq4YVZnxTC6lFVJa2v9BORXAros
 Yx89LFIi1BWJThmBkDxMtew79qYhCbEmvH/E4mXbqKZJ77I9ev8HtWZMtjtc4VlEIAxhKflly11
 qHbyKpSLXRpqfZQLIh133dXEegnji0Y1sy9ktkFv8+WoQDuf9wBVyaUrBbbnLIYvyZer+KwYeeO
 0ltET/KpwJLXtXO+KOn3v6YqLU3BZTTBEf2kBX3LAj+L65LiJo0djXHmW76DTRi23AFf5e3YIL6
 NPTQkV/54GeHvUViGJmnixHxHUMzryRKuVX3PEh//LfF
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id
 5a478bee46e88-38b27839c19mr14594923eec.11.1798177552600; 
 Thu, 24 Dec 2026 21:45:52 -0800 (PST)
Received: from fedora ([2402:6b00:ff18:fc00:472e:5e51:4ce:61a5])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d11f40658sm20541382eec.28.2026.12.24.21.45.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 21:45:52 -0800 (PST)
From: Hiraku Sato <hirap1939@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: [PATCH] drm/nouveau/disp: program HDMI audio AVAL on MCP89
Date: Fri, 25 Dec 2026 14:45:33 +0900
Message-ID: <20261225054533.203088-1-hirap1939@gmail.com>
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

On the Mac mini 2010 (MCP89, GeForce 320M), HDMI audio playback runs
without errors, but the sink stays silent.  The ELD is read correctly
and the HDA stream is running.

The cause is that the AVAL registers (0x61c470 + soff, one per sample
rate, eight in total), which the SOR uses to generate the CTS of the
HDMI ACR packets, are left at their reset values.  nouveau never
programs them, and the reset values assume a 54MHz clock (54000 for
48kHz), while the HDA audio clock is 24MHz.  The resulting ACR packets
are wrong and the sink mutes the audio.  54000 is also the value that
NVIDIA's published GA102 dev_hdacodec manual lists as the reset value
of AVAL_0480.

Give MCP89 its own HDMI ctrl that writes 24000000 * N / (128 * fs) to
the AVAL register of each rate before enabling HDMI, the same formula
the Tegra HDMI driver uses for its AVAL registers, and otherwise reuses
gt215_sor_hdmi_ctrl.

Only MCP89 is changed, as it is the only chipset this was tested on.
Other GT21x chipsets share gt215_sor_hdmi and may need the same fix,
but were not tested.

AI was also used to investigate the cause.  I reviewed the result and
tested it on real hardware.

Signed-off-by: Hiraku Sato <hirap1939@gmail.com>
---
Tested on:
- Mac mini 2010 (Macmini4,1), Sony TV, direct HDMI connection
- 1920x1080: all seven sample rates from 32 to 192kHz play
- 1280x720 and 1024x768: 48kHz and 44.1kHz play
- Without this patch, no sample rate plays

The 44.1kHz family (44.1k, 88.2k, 176.4k) does not divide evenly at
24MHz (26666.67), so I rounded it to 26667.  Audio plays with the
rounded value, but I am not sure whether this is the right choice, so
feedback would be appreciated.

 .../gpu/drm/nouveau/nvkm/engine/disp/gt215.c  |  6 ++--
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |  3 ++
 .../gpu/drm/nouveau/nvkm/engine/disp/mcp89.c  | 36 ++++++++++++++++++-
 3 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
index 6318721b6..d5bba776c 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gt215.c
@@ -92,7 +92,7 @@ gt215_sor_dp = {
 	.watermark = g94_sor_dp_watermark,
 };
 
-static void
+void
 gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int head, void *data, u32 size)
 {
 	struct nvkm_device *device = ior->disp->engine.subdev.device;
@@ -115,7 +115,7 @@ gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *ior, int head, void *data, u32 siz
 	nvkm_mask(device, 0x61c53c + soff, 0x00010001, 0x00010001);
 }
 
-static void
+void
 gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int head, void *data, u32 size)
 {
 	struct nvkm_device *device = ior->disp->engine.subdev.device;
@@ -137,7 +137,7 @@ gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *ior, int head, void *data, u32 siz
 	nvkm_mask(device, 0x61c520 + soff, 0x00000001, 0x00000001);
 }
 
-static void
+void
 gt215_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8 max_ac_packet, u8 rekey)
 {
 	struct nvkm_device *device = ior->disp->engine.subdev.device;
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
index 5d682a774..95f249b25 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
@@ -150,6 +150,9 @@ void g94_sor_dp_watermark(struct nvkm_ior *, int, u8);
 
 extern const struct nvkm_ior_func_bl gt215_sor_bl;
 extern const struct nvkm_ior_func_hdmi gt215_sor_hdmi;
+void gt215_sor_hdmi_ctrl(struct nvkm_ior *, int, bool, u8, u8);
+void gt215_sor_hdmi_infoframe_avi(struct nvkm_ior *, int, void *, u32);
+void gt215_sor_hdmi_infoframe_vsi(struct nvkm_ior *, int, void *, u32);
 void gt215_sor_dp_audio(struct nvkm_ior *, int, bool);
 extern const struct nvkm_ior_func_hda gt215_sor_hda;
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
index e0c5fb6df..73a539bb9 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/mcp89.c
@@ -26,6 +26,40 @@
 
 #include <nvif/class.h>
 
+/*
+ * Audio clock reference values (AVAL), one per sample rate, in the order
+ * 32k, 44.1k, 88.2k, 176.4k, 48k, 96k, 192k and default.  Their reset
+ * values assume a 54MHz clock, but the HDA audio clock is 24MHz, so each
+ * value here is 24000000 * N / (128 * fs).  With the reset values the
+ * ACR packets are wrong and the sink mutes the audio.
+ */
+static const u32
+mcp89_sor_hdmi_aval[] = {
+	24000, 26667, 26667, 26667, 24000, 24000, 24000, 24000,
+};
+
+static void
+mcp89_sor_hdmi_ctrl(struct nvkm_ior *ior, int head, bool enable, u8 max_ac_packet, u8 rekey)
+{
+	struct nvkm_device *device = ior->disp->engine.subdev.device;
+	const u32 soff = nv50_ior_base(ior);
+	int i;
+
+	if (enable) {
+		for (i = 0; i < ARRAY_SIZE(mcp89_sor_hdmi_aval); i++)
+			nvkm_wr32(device, 0x61c470 + soff + i * 4, mcp89_sor_hdmi_aval[i]);
+	}
+
+	gt215_sor_hdmi_ctrl(ior, head, enable, max_ac_packet, rekey);
+}
+
+static const struct nvkm_ior_func_hdmi
+mcp89_sor_hdmi = {
+	.ctrl = mcp89_sor_hdmi_ctrl,
+	.infoframe_avi = gt215_sor_hdmi_infoframe_avi,
+	.infoframe_vsi = gt215_sor_hdmi_infoframe_vsi,
+};
+
 static const struct nvkm_ior_func_dp
 mcp89_sor_dp = {
 	.lanes = { 3, 2, 1, 0 },
@@ -45,7 +79,7 @@ mcp89_sor = {
 	.power = nv50_sor_power,
 	.clock = nv50_sor_clock,
 	.bl = &gt215_sor_bl,
-	.hdmi = &gt215_sor_hdmi,
+	.hdmi = &mcp89_sor_hdmi,
 	.dp = &mcp89_sor_dp,
 	.hda = &gt215_sor_hda,
 };
-- 
2.56.1

