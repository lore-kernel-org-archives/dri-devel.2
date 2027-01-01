Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846D3606A683
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvdXZoYP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99A2310EA45;
	Sat,  2 Jan 2027 10:50:07 +0000 (UTC)
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com
 [209.85.208.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5DC810E308
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 08:00:09 +0000 (UTC)
Received: by mail-lj1-f178.google.com with SMTP id
 38308e7fff4ca-3c9deb9c5ccso34480561fa.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 00:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798790408; x=1799395208; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yruD551Ice4Ld6UWXffuPtkdfZB3DZhCo3xQk9K+FWo=;
 b=cvdXZoYP2qZzzfxP8HXchmPdXxPEoc+PKfVqEuohcs49GgE3TzrL2Dw2gs3kIxN8C0
 FQzjd7BApSW58XlwyhnSFibw09TICd/jwLOOiZJK1O2xBccg3RJIurWNyjcQU7BDJ6Oa
 BMdSJQpLXi1eh6xHPfIudkP+M1pgnzn1F5/B5uexks7nFT8+g0d0CY5uXaGuzJ9M3oUP
 kdAzbZw2/ABRCTSOUBABchq18MagsmMWXWfmtX+MO1nmulmAob8+UHQrGoGrtuNejZCG
 MRyLSoj4zibF77nRBlps5AhNaEs+4Ixw8r0hH1JtpkoSVH0XXa0/jGT2W9FZ/NxYXdEV
 3fvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798790408; x=1799395208;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yruD551Ice4Ld6UWXffuPtkdfZB3DZhCo3xQk9K+FWo=;
 b=v+vzEd0VV1x2S/gYgnCUFkgZ8HKHctQx838GOWfHgkZS7lfT8SYUESv2QS/q1nNIha
 Chljke1PQ7jXuHdwpNE119NEaB0hbCdqPr8M1LzwvGUTO80baxB3ZxSE2cMqSOL3efTD
 NU5NNUp1SxJU6e4z+V7DFU6L0n3YAgYhisMG3CMp68HGZZkI02Uuuy0CNZNhboTTrgN9
 d7EldIJ3AnItU4A4MWbwMh+cONeOX3tUNV8i9cdZWCbCMMvUSn/T/h0HfyosZO/0LXA+
 PUHX+kyeJDj58sfoPYJKHnmddTVBAqpYp1/hmUHrApuUBvLV/oENfpUMUlW5Nzi2tHCt
 SE5w==
X-Forwarded-Encrypted: i=1;
 AL+hErEjA+NTwMMjuKyhOz9d4AS6Bk52PeIvk2TWxEyU4FWsB+vfz2HnMSirahyC6xv7/2RBLrcNxIhqLPo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGymBfe6Bzp3+o5eNR/QN0uwpG4zCfraO0p4HEpSWLHVde4ULnu
 DXMB9T+Xc1zQdu/vu2832W3M1FBnQOCRCQcNamlhAU+Ha50MBN0U5r2u
X-Gm-Gg: AZFdTZfDcqisN+Aj1txAXVIwyHF3TiwP0DWxKCeEa1lKoY8KR7S83LzOlJfPqSQs1s3
 oaeh1imtif2QV0jYCR5EL/PfRl3KiBSrHnlGoSiSduAhOxkb7s3JfXtMJzCD8CPYEJIx0+zBl1x
 tE2FvaXx5rnezN2ctdyOj9pnpVYjVCxFW5/xYN66tRp3//PatgO05+uZnkTVMXNSGGy3R3Fbebm
 Mq2ylTXZZgh9A8BE6VJocA6wlrhWuanRtM8A9ov9geHV1GqRc/8bl+suAAqRd3tUO0XZ+LB9nC+
 6ve/QbfBbAVmEV/OBgKHrNrHDiZPP1SPCK5I63cZa8L5QlO5p3xGKCVRd6fZY0DQrXnYsi+8bdK
 YHhxDn0dY5gNddCjYmMEJXA0NwaOsnwGVKpKh3a4GD5IIAEw2dja4nWgInK7C7hvmcIAEYvb7kD
 vSf5iacs/UrmX8iRtjjhL7CNqNsuegbZ2YTD0ZIATgOeENQOOhkDbg2nitYOeIIW9bcMM8NKMLM
 zoyEVRDUmrPRVEkEc0iIJ779cNVG5UOiKK4yVZhkDEnQN1sWB/oxTVFPopCtyK0wAOwYdHTp33a
 wlhbC1EeEGh58UWt8XngNNF2JjqT8i74dYNU0QNQ43dHfWXqkPlJ9+49bxfr6zjsE8ZXbCER
X-Received: by 2002:a05:6512:104b:b0:5c5:bf85:2221 with SMTP id
 2adb3069b0e04-5c5bf85238amr4799036e87.35.1798790407940; 
 Fri, 01 Jan 2027 00:00:07 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.00.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 00:00:07 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/bridge: adv7511: Drop CEC frames with I2C read errors
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.352-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ADV7511 CEC receive path checks the frame length read but not the
following byte reads. If a byte read fails, val can still hold the
previous byte and a corrupted frame can reach the CEC core.

Drop that frame. Attempt both writes that clear the RX ready flag even
after a read error, and attempt the second write if the first reports
an error: the first may have reached the device despite a lost reply.
Report a frame only if its reads and both clear writes succeeded.

AI helped review and draft the changes. QEMU/KUnit injected byte-read
and ready-clear errors into the callback.

Fixes: 3b1b975003e4 ("drm: adv7511/33: add HDMI CEC support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 CEC object and R-Car Stout DTB; QEMU/KUnit read/clear
failure injection. No ADV7511W board test.

diff --git a/drivers/gpu/drm/bridge/adv7511/adv7511_cec.c b/drivers/gpu/drm/bridge/adv7511/adv7511_cec.c
index 8ecbc25dc647..a0c812609302 100644
--- a/drivers/gpu/drm/bridge/adv7511/adv7511_cec.c
+++ b/drivers/gpu/drm/bridge/adv7511/adv7511_cec.c
@@ -92,11 +92,14 @@ static void adv7511_cec_rx(struct adv7511 *adv7511, int rx_buf)
 	struct cec_msg msg = {};
 	unsigned int len;
 	unsigned int val;
+	bool valid = false;
+	int ret, clear_ret;
 	u8 i;
 
-	if (regmap_read(adv7511->regmap_cec,
-			ADV7511_REG_CEC_RX_FRAME_LEN[rx_buf] + offset, &len))
-		return;
+	ret = regmap_read(adv7511->regmap_cec,
+			  ADV7511_REG_CEC_RX_FRAME_LEN[rx_buf] + offset, &len);
+	if (ret)
+		goto clear_rx;
 
 	msg.len = len & 0x1f;
 
@@ -104,21 +107,31 @@ static void adv7511_cec_rx(struct adv7511 *adv7511, int rx_buf)
 		msg.len = 16;
 
 	if (!msg.len)
-		return;
+		goto clear_rx;
 
 	for (i = 0; i < msg.len; i++) {
-		regmap_read(adv7511->regmap_cec,
-			    i + ADV7511_REG_CEC_RX_FRAME_HDR[rx_buf] + offset,
-			    &val);
+		ret = regmap_read(adv7511->regmap_cec,
+				  i + ADV7511_REG_CEC_RX_FRAME_HDR[rx_buf] + offset,
+				  &val);
+		if (ret)
+			goto clear_rx;
 		msg.msg[i] = val;
 	}
+	valid = true;
+
+clear_rx:
+	if (ret)
+		dev_warn_ratelimited(&adv7511->i2c_main->dev,
+				     "CEC RX read failed: %d\n", ret);
 
 	/* Toggle RX Ready Clear bit to re-enable this RX buffer */
-	regmap_update_bits(adv7511->regmap_cec,
-			   ADV7511_REG_CEC_RX_BUFFERS + offset, BIT(rx_buf),
-			   BIT(rx_buf));
-	regmap_update_bits(adv7511->regmap_cec,
-			   ADV7511_REG_CEC_RX_BUFFERS + offset, BIT(rx_buf), 0);
+	ret = regmap_update_bits(adv7511->regmap_cec,
+				 ADV7511_REG_CEC_RX_BUFFERS + offset, BIT(rx_buf),
+				 BIT(rx_buf));
+	clear_ret = regmap_update_bits(adv7511->regmap_cec,
+				 ADV7511_REG_CEC_RX_BUFFERS + offset, BIT(rx_buf), 0);
+	if (ret || clear_ret || !valid)
+		return;
 
 	drm_connector_hdmi_cec_received_msg(adv7511->cec_connector, &msg);
 }

