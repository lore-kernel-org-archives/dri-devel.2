Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD18E606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 01:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvEfdo1+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E63E10E831;
	Sat, 19 Dec 2026 01:54:53 +0000 (UTC)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C9E310E831
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 01:54:46 +0000 (UTC)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso1349772a91.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797645286; x=1798250086; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=;
 b=CvEfdo1+xSuU5dNiIMhgga/t0bPN/JqGJeFwznJYtT03qDXd+K0rCd7XKe/k/Dn74Z
 W9LH/aZAqhzHjOg8rOGaup/K7p/CQaw5OFuMpE6iEijjjci59gddrh8qanJKfiHJZUbx
 ZLMf0oDZqUWpL5zBPIAgooohPmmARme0X0CbsM2N0lVsVBZ43CrI8HYJbkd0Rxruquo8
 ly/mP1JrF3z75jjJSza3IRH4shJV0j9mEQc17+NDl5EorCIvUkRjbRGAvm8gaD8IrTdG
 0WO8DFlcskZSe8jeAugkSuQqPYjdp1i+5VXGOXjuCrIbBNoT3BFKiky0qly+gSP3Amrf
 2bXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797645286; x=1798250086;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=;
 b=v0ubem7FKEbKvoZunu770PVvQFtKZeFLISAQKZ7t7Fc3nFE95sUKqhJ+1qI9Uods8l
 gYXNaxZvIAQgo7ABFDHXwChO+kbqwTcXyzY/RyIUtoCIp482Hchli5FLJejway+pZO/O
 z9ZnEsA3/q7X+HJf9zuBMV+EDmaSfh9XlrhpCt4QBVCHiERWvgLPRlPB+SXRiM4RjpYo
 zRiTwQAUSIVX9SAgSTIxlf083Ob5V10ED31UMlRTtcIb2O+G9Lu9azGqcuMiM+EnxVoB
 fGhEe+4KzFGQ7qRTHhly3kilmDS7nAA251LYxE7evuNVe6dCo/nW0j4cJTxBf4BCI54M
 wV1g==
X-Forwarded-Encrypted: i=1;
 AL+hErFSAog2Xg5KuDyz0kQC8rTsCu4jdnTEVxO36M6t02X5BF5QnYhlGv78vasfcpcUuckjiMD7cwaOTgQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEU7ml7BnNWL08gALwggpc6nie8DH92ofbqUGlPS4zfFRGimLSb
 bbyYe/ZtbM5FA5u9OYwWgi0M98A50JNt6fihZxA2fQSR5LbT1IXGkM2z
X-Gm-Gg: AZFdTZdBHwg2H4w/+F2fFloiYgWEdnfVuN4IwaHl0pMg7KY8CcWkAhcG2CuKMg4UOru
 E/3L1V1M6MjkLIA0Qsw2iihHTjvmgHjJI716NwsyZAhYYP3iBud4Gpv1vW8fnCB6LfFVOReDmx7
 739wqFKK/u//k4maeWcti8HqGGoRPFjCzReT3lLRrlkEMjM+kpAdit5EamL7iEf/GokWn0/Ve/f
 zutwwhDYdDSHH7O83jfXJirMJqc7k9BR2zxzuucRcYefrsyTeW6tHX2Bnif012xS6IXeQLfk+FY
 1KVc9MDqy0ZcpiGkIqgRu0yPEgmDcArW0InLxiXMqTX+tLn6WQZKDKS/vHoDpK2IUZs95S4GLt7
 nXZKl25kr0eDSy+CA4Es83Jsj6FNpcmZ9bmBxHO1G+32Xk56PcdfU6pPdnVNh5TK4n31eji5Phc
 aowIjBveg+ZIQ/jNPE1hX5Oz2pEX/FlMOv4WiM7A4uveuaq23jfeYUsMAi4mq1WCGoZk9dy/oTr
 Zw+ySXxsIWfu8eju3emUM+7QOh77uPdxctu4bAQsuvTglawAPZZislfQx3PfIa/FfubOwJ0F+oY
 LLQP48fJsHn+va/XmoicSu85qGZBldQ/FKmy51wFz6OaOcPfWZx8MPrmnXiTUT6L4wV4
X-Received: by 2002:a17:90b:5343:b0:3ab:3437:554f with SMTP id
 98e67ed59e1d1-3b9b691616fmr166026a91.29.1797645286379; 
 Fri, 18 Dec 2026 17:54:46 -0800 (PST)
Received: from MacBookAir.realtek ([175.142.72.21])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b5f6cfsm1599325a91.17.2026.12.18.17.54.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 17:54:45 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Dracen W <dracen1111@gmail.com>
Subject: [PATCH] drm/mediatek: gamma: Disable LUT when gamma_lut is NULL
Date: Sat, 19 Dec 2026 09:53:24 +0800
Message-ID: <20261219015324.18783-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When userspace clears the CRTC GAMMA_LUT property (setting state->gamma_lut
to NULL, e.g. when resetting software dimming or night light back to 100%),
mtk_gamma_set() currently returns early without updating DISP_GAMMA_CFG.
As a result, GAMMA_LUT_EN remains set and the previously programmed LUT
stays active in hardware indefinitely.

Clear GAMMA_LUT_EN when state->gamma_lut is NULL, and re-enable
GAMMA_RELAY_MODE unless dithering is active in the same block (MT8173,
where BIT(2) is GAMMA_DITHERING and setting GAMMA_RELAY_MODE would bypass
dithering as well). On SoCs without integrated dithering, also clear
GAMMA_LUT_TYPE so DISP_GAMMA_CFG returns cleanly to relay mode.

Fixes: 2f3f4dda747c ("drm/mediatek: Add gamma correction.")
Signed-off-by: Dracen W <dracen1111@gmail.com>
---
Tested on MediaTek MT6768 (compatible = "mediatek,mt8183-disp-gamma",
!has_dither path): dimming via GAMMA_LUT and resetting back to 100%
(GAMMA_LUT = 0) now immediately restores full brightness, including
across DPMS off/on cycles, with no dmesg errors.

Note: I do not have MT8173 hardware locally, so the has_dither guard
preserving GAMMA_DITHERING is based on mtk_gamma_config() /
mtk_dither_set_common() inspection. mtk_aal_gamma_set() in
mtk_disp_aal.c appears to have a similar early return when
state->gamma_lut is NULL, left untouched here as I cannot test it on
MT8173 hardware.

 drivers/gpu/drm/mediatek/mtk_disp_gamma.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_disp_gamma.c b/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
index 787f68e..51937b7 100644
--- a/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
+++ b/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
@@ -124,9 +124,18 @@ void mtk_gamma_set(struct device *dev, struct drm_crtc_state *state)
 	struct drm_color_lut *lut;
 	unsigned int i;
 
-	/* If there's no gamma lut there's nothing to do here. */
-	if (!state->gamma_lut)
+	if (!state->gamma_lut) {
+		cfg_val = readl(gamma->regs + DISP_GAMMA_CFG);
+		cfg_val &= ~GAMMA_LUT_EN;
+		if (!gamma->data->has_dither) {
+			cfg_val &= ~GAMMA_LUT_TYPE;
+			cfg_val |= GAMMA_RELAY_MODE;
+		} else if (!(cfg_val & GAMMA_DITHERING)) {
+			cfg_val |= GAMMA_RELAY_MODE;
+		}
+		writel(cfg_val, gamma->regs + DISP_GAMMA_CFG);
 		return;
+	}
 
 	num_lut_banks = gamma->data->lut_size / gamma->data->lut_bank_size;
 	lut = (struct drm_color_lut *)state->gamma_lut->data;
-- 
2.54.0 (Apple Git-157)

