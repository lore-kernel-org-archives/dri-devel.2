Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E23606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1W4orw/z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9A6211374B;
	Fri, 18 Dec 2026 14:52:01 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9A3F113766
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:50 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so115995466b.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797605509; x=1798210309; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IngcDAmLtlEj56bGcNY3RpKMzucBNirLY8C2bJLoVnQ=;
 b=1W4orw/z2OjyKzl8wsmFZ9PDGDOhAgp/e4sS/s2F6FV8iTSDpVZFW/sb1dv1ltY8Lh
 fAFNW/yY/6ffc81P849jatvAkQl7UiokVnCdQ85CwZBQhrkz0ac7D1DwKMkJ8ndiOYMm
 OkgiKKLzpUtBHb4qxTXIsxf/hqF+dY1pldQXatGKEuL5yVqgTI740Z0MkFDwoINamLMv
 8lxoAukduVtMmRcJNg2T3uU+vyvOgpBiak4AcHC2Og+UktGpCmRsp5HdxiJJXdoS0Ukc
 hWz1qoQmug6FsF92dHjBtHu3CoBZ1e+47clhFMU46aCPDIffvML04o6q3NNafWgOqAQL
 +4Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605509; x=1798210309;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IngcDAmLtlEj56bGcNY3RpKMzucBNirLY8C2bJLoVnQ=;
 b=xAfJ8OJhVdW6kEBhtAcnKoriQe6TwPy96I/MKgOB0pvjAeqopw5R4tDPgT3+2h5J9Z
 Srb6tKs5YdznnBsBS4RQD3iaJDES7APu9So6rsVjprPaAgD8pY271yULuusah7haEROA
 81hVAQeWrmSAPS5zK5ALHgCqoeYEz6vM0TsX4n0wZwIL2qEyvo9QVEQ/OGY4SShsHecL
 envtMi2bxm6SIFpmkXFZllip4lmSsJKMeMeS2zkHztcWDH3T53/hWimw8M8/SjXi50sj
 yH+G3CfpiocygqkePZvMdEL+e9JLZpAv85V6zefrI9w++nDGRzVQw7Du9LVte1B3nZ3B
 bIkA==
X-Forwarded-Encrypted: i=1;
 AL+hErE/j7m7vPY7gaI32isNKAoDIUMlNbi4dtfCxK3/SakLVn4YSsZ97pD1PVytlrQpc49unDhXHvY/e3U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF9yj6vwQMR9jY/0yTNsfUQ+sc67hwGoVGfgdHAMHbC/2HTdTXo
 CxQf7ljB2hNzshyg6HoLVgsyFnH2wmDnyX5s6aehGiFbYTdAxpuVksoYCY5wwC/3+YfySRX3qX9
 sARakQqAktg==
X-Gm-Gg: AZFdTZe01YfxTmMka0NtmUHJkyVyOHUkaxOB5dcOnOetGeNh/KLWFqNPBU/Q6CfRF1v
 9fjiE2kyjNipqNt6z0bbbbTqh8KZgxwWl4idFf4KIP7wsTp2F0gPwQWQW8Fk7AE5XGIZN+efGK7
 +wLNzs1oYCLF+LUsqDpDvsm1gG/WJ+0O3Ax65ush5z8d9vE4yvk7kaqybIxiDWN2Ckau36ZHq6B
 e1JkkCr6N2YylWmtJueoOVeHgLtplJPAST4OWMaMv4bsGhC7OPN9CkSJba6cjKendrWFctMt/2b
 fGyfhKLFTSjiWpeOkvgBatRt2QbrcLn/Dr1GuJwx8bYx3rZP3nSajEN1BRGkuX7d0/LPjjM3QWQ
 /2tPsm5aqqkwsDQvLLedVhDi4Xi0KHf3U4Mfy9aZw9ySqryx8zJi7d0awGk2rmVC4B0tt2S7lrg
 NkuyrKmVr5YZDqS4evwJkmP8gAq31dQ+GkpL+/ziZ1LJWoNssQ4G3tkzkwZ7V/jRtojtl2kxU5w
 60ZSViOt5LTlIsTgpv5lJspJDZrrVqs85FMqFXtHcxbwb0MMTAwCgVY7F0Yi7+kJCtSnZ0oylhj
 MHfK4STy00F0iZTktR1phMkszigKVeTICfMdaPnk4mbhbiNNkcCYAm6kYRI820BZBG6GxchC7KG
 LfV6wkA+ps969IVCWvv09wjA2InWC
X-Received: by 2002:a17:906:e10a:10b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c5991236552mr5444666b.21.1797605509216; 
 Fri, 18 Dec 2026 06:51:49 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 06:51:48 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:47 +0100
Subject: [PATCH 1/8] drm/msm/dsi/phy: Hold runtime PM reference during
 pll_init()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-10nm-phy-fixes-v1-1-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
In-Reply-To: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2504;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=HW2xbLE9YCUzAK+tqH8SWljRGttZB7IrOOnMq4+kya8=;
 b=m2gIy3l403IbddaToCPmImBeFKW2ZqWsSWlTT0eb/SgD78CtGVrJf3YSeiK9CIg2GYKDEMJ+m
 Wxs9yKuqmd0DzgZy4HIgsj2+YuWO8vDP9aKP7XZhIIzfryrcroVTh0H
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
moved the DSI PHY AHB ("iface") clock to pm_clk runtime PM and dropped
the dsi_phy_enable_resource() / dsi_phy_disable_resource() calls around
phy->cfg->ops.pll_init().

Although the Common Clock Framework holds a runtime PM reference while
registering the PLL clocks, ops.pll_init() implementations (such as
dsi_pll_10nm_init()) also perform direct MMIO register accesses after
clock registration returns, including msm_dsi_phy_pll_save_state() and
dsi_pll_10nm_vco_recalc_rate(). Once CCF finishes registering the clocks
and drops its runtime PM reference, those accesses run while the PHY is
runtime-suspended with the iface clock gated and read back all zeroes.

On 10nm DSI PHY (observed on Fairphone 4), dsi_10nm_pll_save_state()
then caches zero divisors for bit_clk_div and pix_clk_div. When
msm_dsi_phy_enable() later calls dsi_10nm_pll_restore_state(), it
overwrites REG_DSI_10nm_PHY_CMN_CLK_CFG0 with 0x00, triggering warnings
when clk_set_rate() walks the clock subtree:

  dsi0_pll_bit_clk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set
  WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8
  dsi0_phy_pll_out_dsiclk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set
  WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8

Hold a runtime PM reference across phy->cfg->ops.pll_init() using
pm_runtime_resume_and_get() and pm_runtime_put() so the AHB clock stays
enabled for all register accesses during PLL initialization.

Fixes: 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Debugged and commit drafted with LLM assistance.
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
index 300b4a37e598..f46a44ea0eff 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
@@ -808,7 +808,12 @@ static int dsi_phy_driver_probe(struct platform_device *pdev)
 		return ret;
 
 	if (phy->cfg->ops.pll_init) {
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret)
+			return dev_err_probe(dev, ret, "resume failed\n");
+
 		ret = phy->cfg->ops.pll_init(phy);
+		pm_runtime_put(dev);
 		if (ret)
 			return dev_err_probe(dev, ret,
 					     "PLL init failed; need separate clk driver\n");

-- 
2.56.1

