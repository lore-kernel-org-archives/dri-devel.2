Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DBC606A337
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=BwSlOQQG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2467D1138A2;
	Fri, 18 Dec 2026 16:40:05 +0000 (UTC)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDC0711389B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:39:52 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c5990c7b0cdso28414866b.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797611991; x=1798216791; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
 b=BwSlOQQGz0H2GtFhr2Tjuk5mRk951xmvbER+wD7M5hhcdSRh9sIIubIs8vVX4s8OpM
 oznL8poG6N7/9W1GqutseMuPZS3DwNyLmyFKggTQBZhx5sUDSMhJsCWqvozBCTQGTRam
 TSUSL2ydSl85qrLCbBDTArUIo7MUI7fjuPxpUCzrnuWrNwL39DCcFsihJvkVmV9dzdcK
 satlXLRW/K0I4bWz/KoDQk5gPrUePIn0FBm7cfBptJl+4MlOpzVVj4l6rUA7C0WJwhUw
 OiRxq074dArtqoyo6TAqzcyQ7yJvDOY38yV6bX0hKiK9+xe04ohr+FPbNdQXeaVRv5ym
 yq3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611991; x=1798216791;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZjPXWzu8vyReVZzLoNQ6XM/fWVhUYrtT8KhO1YUGF/M=;
 b=jgHXojMAQN6fiDh/79qu4fpakPbhhPuM0Z/kKlI4dnMTer+5pPR3MDl4IJ1NrLRWjt
 q2qOFoCpJV+mu06pFRWQzh/ky1copdNXfhHTof4d3e6FSWJcMITT9UbvFouGupT5W6bF
 OaT7Iy6Sk0JpZTH2J+//+d4/yib8GK+G5EVz/blhZ3C4iRoBIWsINgyuLMrKg4NXlqWJ
 fXvta7tOJhldbsJXOsVUoJmlX6Pd6XU7hwHKI7kRF2uM+XNHAfSZsJ5tdhWBRi+8UULT
 jmJWSoH1fWjeQR2Z64PeRg+yZluKNZEahbTSi+fvTbXLT1hfC7T02qRYQyY0vTWWxZwf
 XofQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFqqMbTLcjARHK6HYl79pPXH+K3vh35jmAMNCXuhrNtgHFTfloEAtXe60pYyHiL0kJkOIzHpSQg5GI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFm/iNcew+UDWbWTLVotTQntsiY5p1VfLUzkv/BWIYGn9rrZGtv
 r2QUghodQ8vOGPvwOQrSdxTEv1v3/MFwBkKXIynZ7W1Kh29s+Kp+xvocHbR6aKzfMSI=
X-Gm-Gg: AZFdTZflyc5D8vG9MQIBaikJuM9Fy966z8IhxrEbub5TkF6eTpDFI6EjuwV/XYLGNac
 qpb6Y+0w5fwT4mbBmOMnX9K/svV/NlkfL9QDSjhHUXxcQp9E5yHBX2R6GjHNG8DuuXzO8vwVGTb
 Z3DNvHYXUtc8KGLpTt6J5/LFHHxj8GkEhlEMEYuDUaOaKrWZ8BhtepXNTLQxCcCTPcmG9kSjkKP
 Vo+NGrdw6xSk0YdZ1D+ogQBH4GCMWtmZ55SuAUZwUCsKV83493LYHr/dYs3UD+wCy3bdv6r79MS
 kYpdkQG+KZjkRclHssVeGvlPTSwtdJk/MThuMA0oHm/oVpDHd/rWW5eJg1Ew5m3vxxS01KMPgXt
 ew3wgIl8nJZJzb8aCvAO4gbYOOJoub6B7r1Ava/5BmzbdHlnbMY+mBbmPxIBbEsEYVWjuwk3NLK
 3nnGk8sDL2K15WDga5hx6eWLu6+Iw1mGck+jZbT/l00JljEAW06GdZroGsyULcUpUhZDy0aKBAc
 2pEgXA1+ljagSIUudpV+7kEVUe57+/FwMNtxApwpwe9RTHAwhWk34ZEuolMW+SNN8cWIz2z5fZR
 z6BYPkgCUKV4cst+weNGt1kUCjJBJ7vG8efrFJ0KFQ9tav7CFLfVs+3xnQ9gir4pGpKxGE4raIq
 FQAo8lYtwB9vkOS0SCSuPN3M1qOoC
X-Received: by 2002:a17:907:3c8f:b0:c55:92a2:9136 with SMTP id
 a640c23a62f3a-c56a37589a8mr451362666b.37.1797611991245; 
 Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:39 +0100
Subject: [PATCH 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller
 to SPMI device types
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-1-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=930;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=ZuvFJ5rE2dsYcoRfIZO+6ep+Vr9H7Q8d6P0f/pKM0yE=;
 b=Y/H6G9mvAHq1MFLcmCSodl5O17zDU2OVi2je2e7bY2Hy5Pjaxocb6dMyOUGYPYZoRM150V6Pv
 Qc42S790btlDO7/MiDurnFU02lfVJE6NaqT8RZlcJWe4FzWv/CtCNxZ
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

Add the clock-controller name for spmi-clkdiv to the allowed subnodes.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..05fe2b7f44f4 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -165,6 +165,10 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pm8941-coincell.yaml#
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
+  "^clock-controller@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/clock/qcom,spmi-clkdiv.yaml#
+
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#

-- 
2.56.1

