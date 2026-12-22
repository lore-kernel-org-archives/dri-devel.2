Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C51606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ZSGr6ksY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23EA710EFCB;
	Tue, 22 Dec 2026 14:32:37 +0000 (UTC)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CBDB10EFCB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:32:25 +0000 (UTC)
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c598f0c533fso133484466b.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
 b=ZSGr6ksY5GmzmkSwrSIRospBYwCbSIe4fDrOUI8Wl5E3TieV0dxjfm9nIrVudXK7c0
 Yf4mE0FodxuWh1qHqottKNYrISfnJ2nAqxza53jpbLwbNAiPLsrPZQkLsHwald8mW6Ey
 mLachDWm8GbMa7HHTwIAEdPUi5DWQdCmWLJG1Qb8SE1CYDfG5bfPW5oYInlsWgYM3Zkv
 OupSabdnqn0JUfH6mXUmJMyUe+EncuxHOxMazy/zoUNZlMj94CMrX3fekCeOo2oCVTMW
 TjZlgfNqX3PDJi2QANeHvgS3pHdIEcGaIdlmhr0QZOG/yu2kl3g/Mk0epdcLG3Vekfcn
 4s5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949943; x=1798554743;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QK5ExwTnaUXHo8Mqh93q2VqnLtDY4eh+SLodHzFtS5k=;
 b=QEUI2eJcs0CzyehK2RF/shJAXIMjvOkA8juCnphrJ2XqeZeScesNHGaQb3rPANh6K+
 VcPtnz20kzPOh3Mk7yIqnndagywrVvBAWhqnMdq+p7e3O5vvFrC3RVhTY2Xg0R2EnZcL
 B1im/UKxndsxZ2J/JHg3UnR9PgdxIcbKI9PycgBo0SWPHGgDp9TIok2Cv923HrjAAYdH
 7wUTShP3PsXoliT6RK7ca/vm2dsCa3vDOU62otlzZoGjQXwlOMMNkpwwB95UlUKDmkwg
 Hfx55k5GT3NkTjCHDxLE50fvtFSWN/j4WZG/HCuvvCRK+UjXAdXm6w4A4vYniIdu/f+H
 8Ddg==
X-Forwarded-Encrypted: i=1;
 AL+hErFLXK4r2ABHW3fOelffK+gjKeieiCPUajU6E13JlCzDFLbZLqQhtsUotlh8ANGKYqSU7WjGTxuWFuI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHKywtCDUQogqWeX4r0aCoNu8UpSYtsBA81obDckA5wLYzSyFjn
 W6RIhrmGxskQFEICUq6IUwZ08hjPZ5p/oszYeY4tILnKihGgSyMrfLcWcs+r5/LZnpo=
X-Gm-Gg: AZFdTZdYfqa++DDIpZIM2IXS3DhiSrVTHfvdpg5074a7nYqQm6tiUtrFFCY/1+fsilp
 lG4f8mOfcvgfIgrJtry+z0z39nJvAF/IFXQLCIZ+mYweoS4TgZ3sybd6XsIyiDsfR9e4RcAHvR6
 8drskSf/Mncvro45hspnYVusqKKmwOQSr/r13xnZqK2rdAOkf8qa4ZR+gDq+4IfZgc5N3RhYBMp
 zUPH3sXYJeu8DmgW6YG7FQ+OPRgisn+GE7eltOO/W0GaIL+yQLETtKuzTgrvRy8gARXNsfXTbgT
 p6C2w+qpLGD5fKBYGt13u03Y4nlvdnWp6UNsTWx50AiY9gDG1k0MkM1YoNlpu+nZ+E/1YofBszl
 QResLwL3nPXT2NjniXwXdpiosEhITUrZuBBUz28ioBF5i5qo3eMtg1ia6wy6InYWGZSCWzV4awR
 cbp5XL9Pc6xJ5X1vXSqQ0ZvJu2ZaDnDFhI+MVdgYGl6VfbeHCbSMC/UQd0DFLDQHYiOpX01gCOe
 ouYdmttdwO/BLvo7clTcHj0ADTUXIutmN1kIMRdeUj/m7fmZKF7wkJ6TmshGJnu5qNnfHsCgBJc
 VQm3MqgumnnvQfbzq/dJv6RguQIFjgUzqOBr5FW4sySU+aKbcJ4cN5OGJG4hgCE7Rl9mokdTI0n
 VW56aWJ7EUzXkytRydT6lgW4SOrxz
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id
 a640c23a62f3a-c59ea937367mr155251466b.39.1797949943429; 
 Tue, 22 Dec 2026 06:32:23 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:32:23 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:16 +0100
Subject: [PATCH v2 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-1-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=eFtROkGJrJ794WR+ES7p5UCq2S8V+n2kTJmxSRUDtoQ=;
 b=mAwadMA5Bn+aSYRwPVK7/VYCObpZssfbz6K3GwhH5pAo/KvnApgg7YRYSTrUu5uQUZTn+8Mb7
 IXXSPtHU9tLDNvdhAHmXbFgWAsr9lCXtkONHU8DMojsPqCiRCYqaBo9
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

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

