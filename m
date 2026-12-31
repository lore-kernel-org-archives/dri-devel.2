Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA0C606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=XwmdXEob
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DABE10E069;
	Thu, 31 Dec 2026 08:14:23 +0000 (UTC)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com
 [209.85.208.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0070710E146
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:14:10 +0000 (UTC)
Received: by mail-ed1-f50.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fd5so8498635a12.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1798704849; x=1799309649; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
 b=XwmdXEobghJ1UDiSLCf7tsdG+49iVX84za5eYH0KF7dYK4SIEy5QoS2vd5qtlBk0kT
 nOkdzsY4r6bjnkI0cjhXcCBulK7Gt1LjdtKLVtlWvJY6JLkj64rShUd79EjiIsMrLhZo
 1YSoyGdFcFzCVpXLdSbEB2lF1yVl5Z2APelFDZhCjXT7OzmrpDNXQjxaU6/BskZUhSA1
 mSvwD67VQoM7J9iOQsXQd2kkFAeAVNRPnTGAqLzBcWz0HEUrq4m2bNCTUW/U0QEOgYMn
 M3nXNc5x3U3AaugLhn2UT0JUeDi2yyJ7UBlyqAepDek4iieLNSbxA806mLmtOH1Aa9vh
 4Iew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798704849; x=1799309649;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
 b=EYKFnzxM6Qsg2pXJLs90/kHmGjjtbkBy/igY27S3J8x6mzNFzlwTB/75ZYjP0bZoGq
 NGfZk67K9p6SacjlkXIx7AXoSQ6RoHf2SiYbW6+sLUJIynyPtWY6r9PW5g3IOLAmIFpc
 5ERGeQcnkcPsHbVA/7rkX3DPk2SSF6VPPjU5c/sElj0i/qFsfCGIhagr7RR4WoNYrSX9
 9VegZQfIdDQMyT4xw3LmIL/IuJlneQX84XXVT34ldb32hiEdbWAIp3s0yi/kbYzrx1k5
 uktgUS6yBdLLyJdPH+B4RQuxQCUZWV0nGUDAZp9mru5YJlim9SO+7ks+9iRTL1hhC2Kd
 2lfA==
X-Forwarded-Encrypted: i=1;
 AL+hErGPKDreCefhu5eRTbJFeJ8OohRnYcMOi88HhEXUQVTY/F7Q+nmFlYEclRxLWbu6V7npbx3vBpjwMnw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEbl4WxUnMY49fPsRJuAnXHjvXdsYJyfNndaVYZh9pJCiZiUiPP
 6yCgerUSHwZKkQePjVToS5VExEeOf+IPqsQhq17ESu0yKu1rgZP6666nGLA0T6csxhw=
X-Gm-Gg: AZFdTZeuqCZNTFmGcY//PSWNJUjTihSSFLY35AE4ukCKBE9pGaxJshp2Zil4gcYr9fq
 R5J6p+ftAmixCofC9pgR4QY8/8xA/5E/lrMsOQb1/MMd7kupLsqw//8vOS8cY+5taIzoCjeWe9s
 UeD5H7AedV31aAXnUZI26GuFtjSRMchFAaWyionnVODVP+lsrXdYpIoYpSY7xHUTto6G798ZxWe
 DLux3jPLlpeIz47fFmX1MxGC4avnC0gaByNVGJihHJB6qst/b3PS3qwE3UCdLvgtSpXileDl4Al
 Is02YVeRGmtBWNQlpr4VEUtPNpymwxFa7JMZvT+vaxIEFyIuYCaqxi4W8RJ8qiLr7VGuQ5D/ve2
 mLjy4TEUyR+CMmxgvmok871VpojznfdeQay5iWLTFvC+lYiETCaa7ewrtV+Qn0jJbSS/+NYd1zy
 IgKl6fDYt2jwRyTEEbrf0grLTtO4JCLyLTEP0Tk55UkZeej7gfhq9MfGu+46qL7/GYkIOUhBDzK
 N0viMDvl9QciKJXJUMfvP+GWVlcuq8DiInWK7f+Icz8wogUEqB6wGODi83raOwO3OaMl2wpyHdc
 XEtjW2NY/XoChZ+abx1l/sxwQA10MOQjTooki2ox8y7/qeauQxHnCpdoOXq2zsphjCCKdWDXNXW
 iGJW+0FzyiXUk7o4jabiugRC8VysiijHpSawt4zSSLCXxP2PJhEGvg8seExQI3OE/9xNfhy0=
X-Received: by 2002:a05:6402:4596:b0:6d1:f290:a8f6 with SMTP id
 4fb4d7f45d1cf-6d2ff8cab69mr14485428a12.20.1798704849365; 
 Thu, 31 Dec 2026 00:14:09 -0800 (PST)
Received: from [192.168.178.182]
 (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl.
 [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 00:14:08 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:00 +0100
Subject: [PATCH v3 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-2-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1106;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TX7immCEvbwRovhLq8JdGFH9KVesF8Uz0Uq3jT5mXe4=;
 b=rQQmzgE1m6OaNwp02AUAddAmOebKZ55kL/CmsQAtUTh/yGVnL7YE9IrBd9lE9epfi4Fzt0r4o
 FrdoukQuoSKAb6eGvfrJy742cPGVJDuRkjD0gC15a+4VBe99GS5iGNw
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

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..2baaaf05e016 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,18 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/*
+			 * 'clocks' and 'clock-names' need to be set to XO
+			 * (rpmcc/rpmhcc) in the consumer.
+			 */
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.98.0

