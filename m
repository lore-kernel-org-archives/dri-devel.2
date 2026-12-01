Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE341606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Uvs3fdOW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 944B910FFE0;
	Wed,  2 Dec 2026 09:30:32 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85B7510E0FF
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 13:12:29 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so149848805e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 05:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=arduino.cc; s=google; t=1796130748; x=1796735548; darn=lists.freedesktop.org;
 h=content-type:mime-version:references:in-reply-to:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CCeGKVbd8SpTwi8Fn+wNzWTt5NekAM4K4eiwHzMFPl0=;
 b=Uvs3fdOWgFphPfFV791vUEG42j3SxsPFrOoeQ/42qWla3PFg+rzd3P3DgulENgm8gt
 wu8opW5jUYrokFlVY/t8uqGcaiQqKgBvO8cvyJRQN7RjxXMS2ezWF8bh5fTX9ocgRMm1
 Q6wForLlaoJavoIG/0hRbQ64tLR68XDvM0bqA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130748; x=1796735548;
 h=content-type:mime-version:references:in-reply-to:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CCeGKVbd8SpTwi8Fn+wNzWTt5NekAM4K4eiwHzMFPl0=;
 b=I9sGhj2lykrAXX0SIeuLZqh0qNKZ+uxXGPblQ0TvcWTHHzXV85tp1tGnUO5VGw2mvq
 QdsblbxSpyiaJMA033WtS2Plpq0NDQj46gjhWNiCLpBTf2Mic2JdVaN5vCZL5CGO77Nj
 pUzskdS9UwGHNcLd5Ugt68A+mUYOSI9jsszlqnt+cONG+dkWcKXVwUlU6pjyLnJaKvrn
 xkdkd3sfggqCrdFfrHhTlYHfPFe6gfOhHNrwDQeNbEQRbdepNKaep9R3cJRr3er8UoWv
 VlRV8ooypKjgbB6gSh6kDGva66mwcwj46XPVC0HSI3ye/BdPDe4YSDhpSZsZesW4KNL3
 CYiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH7tpJ78QRLaBaaJ8O8NZIaD1V3KMawGe8SRME9/+Vqk9AeGqBzgxHeB+/Cmmw4SFfhnxWjWMxfpg0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/O7DRZlXPgIN0w6geQgWg5t6eeagAs3XaWyvo6Q1Zv7sWu/ex9
 J/9tlrAz97L0fhzjkFMJ6auiWZdKzysv4ns7eCBk1IiQ8hh/DzDQ7a7xHQUedkDC+j/APv2eEHh
 Umkyvjx9wUb32QvCWpFtWPEsn/qhGWwS/iDLulxLC8SYo5ICkoe2w27egDPsnrYI=
X-Gm-Gg: AZFdTZcFSEjHu7dxahQ4wPDYBkMwGHpZRX4NxAxHbnYifxK1b3ar7ExEDE28K2H+I/p
 Evo6LhPzhcufcuGIz+VSXNNIy/2wqd0dZiOsmte4TZkSzs6tz2+/PVInEJYMJaWI9PJ4C9CwmPG
 xKjfgOS4Jyoh9L1OLWRcs+8/VDrQ0kqW7txLQu4L9zckxssLy6bpcEoOZLIiG5booK1XRa230z5
 9hnVKgFwAbZbpHmX0/4/fXcF5bEsiJRIYOsN5+OXrXgo04poQdhQH04BddBVi+MKKHqdFWiLlrc
 GqaZbZ3B0PoxYG5DpTsf7Ry/4Z59ZT/GXwtdw4mXr3mK+jYA6V8MzWKmYVjC/xFeIAd1QK8V1VX
 g/gIY3VqzUM8bCyyXJXJgwxwhobwPqKCpnqpuHLhC3nK+f1Lgl4249hz16YixHLFElOfaD51X+J
 gpWZ0k2fG8ocyAu+14NgTw2sqaH8lDQxdQj6yrLOqX1QXDZEaEWHaTJrqwTd6yxe4gsMZ+rm9AL
 L19wxrL1XrRT0BXr6rIn6xRIFt65Wo5xqQJLcKqrrPG5sGIrv9NMSD7A8uRrR/6P0pPDJd9h6Ds
 YpUGUrSGaAhUfo0yjpQI/nYG0lIl4FQA6aVj91Pgv1EP4sYuwz8VKw2+DRIdMw==
X-Received: by 2002:a05:600c:80c1:b0:4a2:10d:5e0d with SMTP id
 5b1f17b1804b1-4bb8615a739mr550965045e9.14.1796130747830; 
 Tue, 01 Dec 2026 05:12:27 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:12:27 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 3/6] ASoC: qcom: sm8250: support 32-bit MI2S slots
Date: Tue,  1 Dec 2026 14:12:06 +0100
Message-ID: <20261201131212.161224-4-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Riccardo Mereu <r.mereu@arduino.cc>

The MI2S backends always run at S16_LE with the bit clock fixed at
MI2S_BCLK_RATE (1.536 MHz), which only fits 48 kHz, 2 channels and
16-bit slots. That does not work for every codec: the ANX7625 DP bridge
on QRB2210 boards has its I2S channel length fixed to 32 bits, so it
needs 32-bit slots and twice the bit clock.

Board compatibles cannot carry this: the Qualcomm RB1 uses the same
qcom,qrb2210-sndcard with an LT9611 HDMI bridge on the same port, at
S16_LE. Take the setting from the dai-link node instead: with
dai-tdm-slot-width = <32> in the cpu node, the backend runs at S32_LE.
The DSP sizes the slots from the sample width, so this gives 32-bit
slots. An S16_LE front end goes out MSB first at the top of each slot,
which is the standard I2S layout.

Set the bit clock in hw_params from the rate, the physical sample width
and the channel count, instead of the fixed value at startup, and map
each MI2S DAI to its IBIT clock in one helper, so startup does not
repeat the same block for every port. Without the property, every
current user still runs at S16_LE and 1.536 MHz.

Co-developed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 sound/soc/qcom/sm8250.c | 114 ++++++++++++++++++++--------------------
 1 file changed, 56 insertions(+), 58 deletions(-)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index d0015e5f5257..c4edceb71443 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -16,8 +16,6 @@
 #include "usb_offload_utils.h"
 #include "sdw.h"
 
-#define MI2S_BCLK_RATE		1536000
-
 struct sm8250_snd_data {
 	bool stream_prepared[AFE_PORT_MAX];
 	struct snd_soc_card *card;
@@ -65,6 +63,28 @@ static void sm8250_snd_exit(struct snd_soc_pcm_runtime *rtd)
 
 }
 
+static int sm8250_mi2s_bclk_id(int dai_id)
+{
+	switch (dai_id) {
+	case PRIMARY_MI2S_RX:
+		return Q6AFE_LPASS_CLK_ID_PRI_MI2S_IBIT;
+	case SECONDARY_MI2S_RX:
+		return Q6AFE_LPASS_CLK_ID_SEC_MI2S_IBIT;
+	case TERTIARY_MI2S_RX:
+		return Q6AFE_LPASS_CLK_ID_TER_MI2S_IBIT;
+	case QUINARY_MI2S_RX:
+		return Q6AFE_LPASS_CLK_ID_QUI_MI2S_IBIT;
+	case SENARY_MI2S_RX:
+		return Q6AFE_LPASS_CLK_ID_SEN_MI2S_IBIT;
+	case LPI_MI2S_RX_0:
+		return Q6AFE_LPASS_CLK_ID_INT0_MI2S_IBIT;
+	case LPI_MI2S_TX_3:
+		return Q6AFE_LPASS_CLK_ID_INT3_MI2S_IBIT;
+	default:
+		return -EINVAL;
+	}
+}
+
 static int sm8250_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 				     struct snd_pcm_hw_params *params)
 {
@@ -73,11 +93,24 @@ static int sm8250_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 	struct snd_interval *channels = hw_param_interval(params,
 					SNDRV_PCM_HW_PARAM_CHANNELS);
 	struct snd_mask *fmt = hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct qcom_snd_tdm_slot_cfg cpu_cfg, codec_cfg;
 
 	rate->min = rate->max = 48000;
 	channels->min = channels->max = 2;
 	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S16_LE);
 
+	/*
+	 * The DSP sizes the MI2S slots from the sample width, so run the
+	 * backend at S32_LE when the board asks for 32-bit slots.
+	 */
+	if (sm8250_mi2s_bclk_id(cpu_dai->id) >= 0 &&
+	    !qcom_snd_get_dai_tdm_slots(rtd, &cpu_cfg, &codec_cfg) &&
+	    cpu_cfg.slot_width == 32) {
+		snd_mask_none(fmt);
+		snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S32_LE);
+	}
+
 	return 0;
 }
 
@@ -89,70 +122,34 @@ static int sm8250_snd_startup(struct snd_pcm_substream *substream)
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 
-	switch (cpu_dai->id) {
-	case PRIMARY_MI2S_RX:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_PRI_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case SECONDARY_MI2S_RX:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_SEC_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case TERTIARY_MI2S_RX:
+	if (sm8250_mi2s_bclk_id(cpu_dai->id) >= 0) {
 		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_TER_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
 		snd_soc_dai_set_fmt(cpu_dai, fmt);
 		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case QUINARY_MI2S_RX:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_QUI_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case SENARY_MI2S_RX:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_SEN_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case LPI_MI2S_RX_0:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_INT0_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_PLAYBACK);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	case LPI_MI2S_TX_3:
-		codec_dai_fmt |= SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S;
-		snd_soc_dai_set_sysclk(cpu_dai,
-			Q6AFE_LPASS_CLK_ID_INT3_MI2S_IBIT,
-			MI2S_BCLK_RATE, SNDRV_PCM_STREAM_CAPTURE);
-		snd_soc_dai_set_fmt(cpu_dai, fmt);
-		snd_soc_dai_set_fmt(codec_dai, codec_dai_fmt);
-		break;
-	default:
-		break;
 	}
 
 	return qcom_snd_sdw_startup(substream);
 }
 
+static int sm8250_snd_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params)
+{
+	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	int clk_id, bclk;
+
+	clk_id = sm8250_mi2s_bclk_id(cpu_dai->id);
+	if (clk_id < 0)
+		return 0;
+
+	/* The DSP clocks out whole slots, so use the physical sample width */
+	bclk = snd_soc_calc_bclk(params_rate(params),
+				 params_physical_width(params),
+				 params_channels(params), 1);
+
+	return snd_soc_dai_set_sysclk(cpu_dai, clk_id, bclk, substream->stream);
+}
+
 static int sm8250_snd_prepare(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
@@ -173,6 +170,7 @@ static int sm8250_snd_hw_free(struct snd_pcm_substream *substream)
 
 static const struct snd_soc_ops sm8250_be_ops = {
 	.startup = sm8250_snd_startup,
+	.hw_params = sm8250_snd_hw_params,
 	.shutdown = qcom_snd_sdw_shutdown,
 	.hw_free = sm8250_snd_hw_free,
 	.prepare = sm8250_snd_prepare,
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
