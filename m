Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAF0606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=SGpD4hWx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4C0010F305;
	Thu, 31 Dec 2026 08:14:57 +0000 (UTC)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com
 [209.85.208.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9007710E012
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:14:19 +0000 (UTC)
Received: by mail-ed1-f47.google.com with SMTP id
 4fb4d7f45d1cf-6d0207e15b8so10322785a12.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1798704858; x=1799309658; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
 b=SGpD4hWx7dluDaBtXfgbm45PU9XWy61nsKNb3tzvZi4yO3DjJ5mxLQSKmgVMAAWI0b
 iKqw3wYmzo9cUtjOL1guhlY/Od4bw0QTDXzdQIIBAdewRQ/M/OepF7+LWRop4I8AkmtE
 RJEAGAS1v6a1OFduuA9Ye6yXjeOdmZunFfpPlVseJcDF9opBnxb5+75YoJ6qeDr8Chg1
 cjDGAcc+5ByeXrWiQu1lXyQ/NniPjSVY3Xkj/DhDYg8TBvwEsj5kR4ErM6uV3XwRNvEm
 5M9G8/V0EHyb/Aff538nO21HANX/YDA69mcyh1dvXbtPr5ByOUqsqMgJGBhoUHCjL/hk
 Sg1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798704858; x=1799309658;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Hf5SdkZ/qpzUfAtn0ytmoIe1zJArvmYYI1MGBD58/+4=;
 b=PUjga73ejuCYwTxJ86xgXzLf/UJtzqn8VH/M16dU6xzNodksPKJykh+dSWS3Ga84dB
 jJam0RmasKfBdSGp0Sr7FjoXFnzlh2YEuAKqB/FTOnpKWYMHmYRP2TwId1o42NLsDzn7
 KUqLxSmwNxL4w1tzH+THr++ET071/tYIYrDOHcsG5Uy4j92qKdpUG8mCj7PMbzvrX3U0
 3ylTH4wH1bo6BBCOAknAr5RzVDC5AoU+fAAn8B++zHLFaFpRSBhhcoHe76ftbGizhCzK
 mbggiWTX/3Pkw8diVgeoeobmAU4tWaEuj1Mva1ETbV0UdoTZA61gYk7LMTK4Zg2f+YLl
 UOAA==
X-Forwarded-Encrypted: i=1;
 AL+hErEjuTjjQ+CLa9uqVa+y/LsAKt59hMj2X9ADFUyIbCUowrkTPYQp8DDI7Idqxu8Bv0hPaSjzHWvoY3M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGmaKw+2DDVzAJSHIXinfLp8/IWR3F9iiBdA/WD+wZU/m5CteQO
 Ssq0rfQQUugxY3jkt0Q3fmeOydemJ5jyBFSynugkNW9JvqPy3OKTWsbkp00yD9tSNzM=
X-Gm-Gg: AZFdTZfcrK0OgFwCE5rUufnx7hZXPfnAWCrHgRN13AnimlZdKsV/Hhzr3LaeXMZzAnM
 xiT3X2lAXy34fE1+4PXF1EJuNHhFvkOP0DtD4ILVEjLoH0fNbO+foP4lwMh92i/9wYpOZXBLb7F
 ActkdwGEuFbvnjHjl8GdWxakGjVWx+AnIadTsE5kHhGc+gMp6L1jTu2ZbixiRj/mJJOEsmnruWW
 iOIda1DugvsPUWvGZfLzVHBmv+bv/khuRCKGHz6vs3qdjqkS7wyA1PbCtFGhxdvDtnyBE0d4HVP
 m+BEbFldRoazxpmNzr+TGXIXLRAiLO/1Z7i2MKi6+/TmZyxnE2oMXHyQF0p4hi+jPr539XXrzGC
 Ws4rDA0/24WutWFJmMAXDPKcY513wDOoLH8INdgG/QYD39FcfHfeiGZzXVMcSSRUG+fVE729vcp
 fUm1jYJZuJcquO4IHeVL+M3pl/nMIkeFs2VJKAs78Qjhb7mn4rXEVb0BSDaQCIeQPcSZ+YFwoTu
 LoR53yk2LCgrLAv08hAsP8MpQTlH1bZ8GI6Pc4cVxDp2Ex3zhRCR+w8RcvTdSGp9VCPjtnx2oyl
 4/YRRBKw3fzAsVNjb925xb/ObH4ANvbD/cTHi2rPaL4R1Y0necCJczQNA/jJRl35mxetj8sGCct
 61gQggTmdqcpKZzp1fDh5Ca3r6hXHarCMNRwHLykJ9sY4klwvXNf00Ngql7QVeD7puF8RYqY=
X-Received: by 2002:a05:6402:1953:b0:6d3:12f:305a with SMTP id
 4fb4d7f45d1cf-6d3012f3095mr13901728a12.12.1798704858049; 
 Thu, 31 Dec 2026 00:14:18 -0800 (PST)
Received: from [192.168.178.182]
 (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl.
 [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 00:14:17 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:06 +0100
Subject: [PATCH v3 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM
 bridge and SPMI CLKDIV
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-8-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1110;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=hLclEfgBGChRC5ZlMolWbL5r1rtVaD96ikC/8rXcP/s=;
 b=xu4VXZtNgUlzGusBPi3G1on1L800ecZAyQVhGlgUR2vN7R7UElLEL6CtVkRGK8FMjYV6Sn9SG
 GM7iFTmiMEHBNJCie3My7n9qs3mn3m2leUUDJ/foRYwUFvJyy6k1R64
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe. On both phones we also need the clkdiv driver which supplies
the input clock to the bridge.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5d5be8e01110 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m
@@ -1506,6 +1507,7 @@ CONFIG_COMMON_CLK_MT8192_SCP_ADSP=y
 CONFIG_COMMON_CLK_MT8192_VDECSYS=y
 CONFIG_COMMON_CLK_MT8192_VENCSYS=y
 CONFIG_COMMON_CLK_QCOM=y
+CONFIG_SPMI_PMIC_CLKDIV=m
 CONFIG_QCOM_HFPLL=y
 CONFIG_CLK_RCAR_USB2_CLOCK_SEL=y
 CONFIG_CLK_RENESAS_VBATTB=m

-- 
2.98.0

