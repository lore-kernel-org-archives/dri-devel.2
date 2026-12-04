Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C6F606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R18dKe2O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F1F310E315;
	Fri,  4 Dec 2026 15:24:38 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37D9E10E315
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 15:24:32 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso1530513f8f.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 07:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796397871; x=1797002671; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/MNFF7r0wvlC+wgJuqGkscnxqLcShKVuAEfP+5RNxJI=;
 b=R18dKe2OsIG+qgOmmtsxyNuaRq0dIcbnUrdZrrLIiKHB4/fBkx41gpJbzP1lwfXf2V
 OM+MiTyxzk19ERrxOEmLv1uYBxXhb081o4sm1AQIPbkJjEB4zTLnsU29lMFuD9l1n8mh
 1La+GiUktSQGf5l1vs5lZ0e3hFdE6uDrTiZNz3oS7nIFI6VXUlIBaB72q199jBp3dnX5
 rhaVV4Z5II02PzVw5mbUDGrt/GgMjPArxiqHQa9/VjsHAOLeH8drYwrXh9CL4rBWaEW5
 KayHa6tiz9QFbLzsZaRWecH6pCL/dW/XbYRFoPwDRgn5Ap36mNx9ybleQqmcntfz0wp8
 bJjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796397871; x=1797002671;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/MNFF7r0wvlC+wgJuqGkscnxqLcShKVuAEfP+5RNxJI=;
 b=1oj6XlIWu6mOF4nRqiXoa+2aoUECzMO3J4oL5ARe8qUh/dL5vC/wpYDKQkVrYwIA7f
 5/aVdVsNitjNl2yKjRTM4kPo9umfjAgcasYwnamgCxSMzPk4Rc3vtvDptf9DRgAVMw3s
 EXXymXNfxqMyfeGX8YUtobEAFwrW6pC58rQQNvbipKYHZvPPka7vkZ+GCiWmwf378mFL
 YqBZejS/CA7rWnycN4v5p/lxpaNwMkDDb1IeYykNWdFGGPXa5jXWnauHbme4Y/REyC9W
 UucLOUTPe0Z7iCdaf+fezPESffq4ZyIVMpsKOJJ6E/HFnDpXUlTSYK4hF0/KMvlOdEQx
 8qhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFicuv3VJO0mhwmVJh5Kh4Kw0MNnYviCFqYdcvUDvyaFWkprQlUN4hRgeobfIPTTPnQexykskBfQWk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHPh6tz5Ys3+s1pMlu6Psq/zzaub5zxK8gb+pGnKR6iUZXVGoy
 l5TPYElM3k1I9MSZJ3VO0PJMKlCdC6Afl7EQHeb3HL+qE9/rHrMEkr0H
X-Gm-Gg: AZFdTZc3Vr1Qdhhuc5/lY9PjxojpC+MaHnMCBzPLcqYD2ZtWE27T9yqsG1ExCLGw2CX
 PS1k+NsgnrPSF7oGHbc8jichOFzvZAv59ofFur2q2bntqZwxJNCnPknVJY3rXpyajrmMW3GkLUV
 rXEu+djQJQsUetjkXxe2udhzBnMvAyEIUOIP3fH7kzLIHdVp+4fXKhTGt+eL2sDv24e6d6SrqzU
 Pq4DrNPh7bGcCRDIgSP/ApAXwaJoPZCMLi/Z6qPVBw4qbnHAl1doZA7PhP+U0nPcHmz4/0MAF7E
 4w6qPzxXSq4y56HzNTdsmgkJhp5S9iTRVhirKMoLiGLMek+psl0l7JJ7hWAuSElyO2CilmEW20X
 IM8xSp4DA38B66Q/t6vcdrYgRSyFooc3Z/rarCl5XpnnYxqGlwzgVCIvDloosxT9O5SeYYxy3Yk
 APB76Dhu4C2nWzbUrhM/R7e56fi73lkg++XGLDedav95jztWc7RIQ09k064viGtGb4INRCc3Jt/
 ct4bLC+JoEKfEzKGu/oQqxAvEb9b6NyNIpF8OLP9BZlGtIstJUmgyeW91X8abgLifwWWWr+VaYj
 T7msiWSDLTuWstpKcyhoMQnlt0q2ZZI1OjtE1q+PBMYWiKV5u2w+tS6UfJ66wzyPrvac8qyJTdQ
 9k5nvPXtZm6Y4XThtIsdsZOH7H6T+
X-Received: by 2002:a05:6000:4510:b0:4a9:6c58:1799 with SMTP id
 ffacd0b85a97d-4cf498ba905mr8454578f8f.13.1796397870445; 
 Fri, 04 Dec 2026 07:24:30 -0800 (PST)
Received: from ernest.hoecke-nb
 (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41d76sm5808420f8f.23.2026.12.04.07.24.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 07:24:29 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Fri, 04 Dec 2026 16:24:19 +0100
Subject: [PATCH] Revert "drm: bridge: ti-sn65dsi83: Remove NO_HFP and
 NO_HBP mode flags for LVDS stability"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-sn65dsi83-revert-v1-1-8c20f86fa254@toradex.com>
X-B4-Tracking: v=1; b=H4sIACLbEmsC/yWMSwqAMAwFryJZW2grfq8iLvykGhdVGhVBvLtRN
 w8G3swFjIGQoYouCHgQ0+IFTBxBP7V+REWDMFhtMyOj2GfpwFQkSu4YNqU73eYmtYUrHYi2BnR
 0fsm6+Zn3bsZ+eztw3w+tkD0pdAAAAA==
X-Change-ID: 20261202-sn65dsi83-revert-0b0a71528f9f
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sudarshan Shetty <tessolveupstream@gmail.com>, 
 Andrej Picej <andrej.picej@norik.com>
Cc: Francesco Dolcini <francesco@dolcini.it>, 
 Marek Vasut <marex@nabladev.com>, 
 Alexander Stein <alexander.stein@ew.tq-group.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 regressions@lists.linux.dev, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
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

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

This reverts commit 4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove
NO_HFP and NO_HBP mode flags for LVDS stability").

Since that commit, the DSI host sends HFP and HBP blanking packets (mode
flags 0x2e3 become 0x283). On a Toradex Verdin iMX8M Plus (LCDIF ->
samsung-dsim, 4 lanes, burst -> SN65DSI83 -> Riverdi RVT101HVLNWC00
1280x800 LVDS panel) this makes the image unstable. Andrej Picej sees
the same on a PHYTEC phyBOARD-Polis i.MX8MM with another panel [1].

Results on drm-misc-fixes (4d6d0a4639a3 ("gpio: tc358762: fix reset gpio
handling")):

  pixel clock  hfp/hsync/hbp  vfp/vsync/vbp  before  reverted
  71.1 MHz     36/24/64       8/8/24         broken  OK
  69.3 MHz     72/32/64       15/8/15        broken  OK

Pixel and DSI clocks are exact, with DSI at 6 x the pixel clock, as read
from the registers. For 71.1 MHz, the video PLL is preset to 1066.5 MHz.
Without that, clk-pll14xx picks a 4.55 GHz VCO, which adds occasional
glitches of its own. The SN65DSI83 reports no errors (0xe5 stays 0). A
longer HSYNC hides the problem. Dropping NO_HSA or zeroing HFP in
samsung-dsim does not fix it, and dropping BURST does not fix Andrej's
board [1].

The root cause is unknown. Andrej found that a faster DSI link works
with the commit applied [1]. Luca noted that the commit did not fix his
or the author's panel either [2]. Restore the previous mode flags until
then.

Fixes: 4af021a97773 ("drm: bridge: ti-sn65dsi83: Remove NO_HFP and NO_HBP mode flags for LVDS stability")
Closes: https://lore.kernel.org/all/3hfae2i2i2toxbo7hg2if6pztaswgnfj65xfm2c4ofljc6jhua@slaqoewn4mxq/
Reported-by: Andrej Picej <andrej.picej@norik.com>
Closes: https://lore.kernel.org/all/20261127124012.3664549-1-andrej.picej@norik.com/ [1]
Link: https://lore.kernel.org/all/DINH3J2SM26P.3KE6GE9VPB1OC@bootlin.com/ [2]
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
Luca asked for a revert with these details in the regression thread:
https://lore.kernel.org/all/DMTXMG427D7Z.MVUAQQE9B08W@bootlin.com/
---
 drivers/gpu/drm/bridge/ti-sn65dsi83.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi83.c b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
index eb5b249cc43c..e802d48c622a 100644
--- a/drivers/gpu/drm/bridge/ti-sn65dsi83.c
+++ b/drivers/gpu/drm/bridge/ti-sn65dsi83.c
@@ -974,6 +974,7 @@ static int sn65dsi83_host_attach(struct sn65dsi83 *ctx)
 	dsi->lanes = dsi_lanes;
 	dsi->format = MIPI_DSI_FMT_RGB888;
 	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+			  MIPI_DSI_MODE_VIDEO_NO_HFP | MIPI_DSI_MODE_VIDEO_NO_HBP |
 			  MIPI_DSI_MODE_VIDEO_NO_HSA | MIPI_DSI_MODE_NO_EOT_PACKET;
 
 	ret = devm_mipi_dsi_attach(dev, dsi);

---
base-commit: 4d6d0a4639a335df10598e6a4373299bc3f167c0
change-id: 20261202-sn65dsi83-revert-0b0a71528f9f

Best regards,
--  
Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

