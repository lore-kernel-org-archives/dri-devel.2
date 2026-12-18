Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05597606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=fsE7MD1G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2AE811389E;
	Fri, 18 Dec 2026 16:40:04 +0000 (UTC)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9813D11389D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:39:53 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c526cd606f0so332414066b.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797611992; x=1798216792; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
 b=fsE7MD1GHG7uCppF1ZxmQ1OUSdNwCU35oFC1JCorDNyAZY9SkuYO6CPSjFKWv6mI2e
 kObyaIoXws/ApImdqg27eFU2Mj6LT17R7VienI9FHdGsqKxvMD+VaeT3AVEveSfOXYzk
 vrunuIYl9LBwScLbhUlwD0mjaH+gXkNm0P/traWq1YdUao8CnXBFxSC7ZX9CI+kNEjhn
 xRG3WvIPA4SXl4edO1rhJb8f/HC3TvWpv/VCy5ifEFI7RpxB1sJOH/Q7dEBVOgBNr+nv
 HkJvuwI9+t9n9WAhchSYWvxw969me5kSQnPGfDjoemzA0QyuPj/Uj0WfcbnFoIUZdHQK
 BLEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611992; x=1798216792;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
 b=cMSO3NVWmyNd6Rd+BlIACsIjmygMQA4QtiSkxTlt7d8RXDnyoPXd7P90XQ0mQAuGKj
 qOAhgIQJALiBqA0zCX0kM3uA2AHzcxT0N6GYFAwRjMW0jsYwqwHIu08rim5e4Dy3Xt9l
 FVqLMQ2L/VvDbG+8k8IG9nF/1gaoQa6fkzexpsoGZdCBYPRWfJ7EWUX2/kVd/HWGNfG1
 Gh19ogJbL+eaO+AuLiXz/0TAC4pA1yZuTqIt3KX5VjdRc/R3E6QcQ0rgp1WL7oHr9C1m
 aqTVdeGLgBD30HlaFQVMx0rNPkdEfv+TWUqHVc6gms2EePwwymOneQk1JvHUcXflbzqA
 7MbA==
X-Forwarded-Encrypted: i=1;
 AL+hErHsOrneOMD8esbOC+LJ94y5eDIm23tC8wteQ7xVcxaSq5yJhI3IzQvZFYN+B2z//YktpmGlJfhrU88=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGvTVHnKS+UNaLCIYpgenmAJuW3OnGa4t3eUg4nBIiny3ChUTkH
 56v3gRj8ZwdjYyFgCTUbKLOazG68F0v0yPotaQoZAFTKQO3y4q1FssaK99JFkMt2Hjw=
X-Gm-Gg: AZFdTZeMlw+lKQ+w1ywU82iqx0ub6lXou/+lRNKYUh6lwgFIPO5SMYGDU2LvwFa4cvg
 0YSHS0j0hBVtryMcSkULNPGOqxcIN9MAhuZwVlL2ECGcn9K5+4apTDd8W6Fma7Trn2SBx8dEPRn
 JHWwQPGcyVRVujexg9YtgdTrf0Csqz8PPdfMotQOYKwplipiPSxj5VgoIVY6GTUT/I+HiZdu+J3
 qYb1Jo1vpkkeDMJMGEwzQiq9TAECUXCazeNzZmeGuLD3uALeMUdA78lnheqOpUO76fb9uXp7XQG
 UKmkJWE3s9WNLP7CnIKnR5HNPR7DPcJJMXFBAm+qt2lGcYO9bBb/xjtidYxThP0DEGkx0V9Cl8y
 FObtOqS6Jnz1lj4BhIoPjEd07YcxCIQ5LyOQN7J+/rlQHqQuN5bcxee5E4y48oKlhxhnAJ09GJ9
 jVjU2eSGgkP8CTCm5HlVvQIwFuGCa5E6ScXvAYRPhQQLHY9mcyHvbm8eiF2WeM9qKTBaE+qVVlb
 +ibPh6yUBAPBAE8DyD+2lG+mBGsh/TRrFkMsSwDaGZy9272747i9L8/WjjVhufFZSIuK6Tp8fKI
 dNM5wcgdg/0xzbPv+N4ayDl001XU8BQQeTo27YYoi8fTS/PQ+M9fM68Rhc1of45xTJVkF4ZbW12
 ufDCUczyJLQg2pnUlvK6WeYe51FEr
X-Received: by 2002:a17:907:2d26:b0:c33:ca5e:8ddb with SMTP id
 a640c23a62f3a-c56a35bfe27mr433025966b.28.1797611991996; 
 Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:40 +0100
Subject: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=1021;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=OHIEN6dGdrq60E+yQElIjU75pcOY3kq1OLACBGPV4ok=;
 b=zrcxvVU2LPo6ajnM2ir67LfveYIEN6hjfVIXsjILgJN6W2RxBHz7TkM/EffDDScCqM4DFLoDI
 K1T7OjZw1KIAg7TdxDgACi74bQRv1+VSWK8Y1QTDJAQvMdhDXqKu9w/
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

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..b846af3f5ec3 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
+			clock-names = "xo";
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

