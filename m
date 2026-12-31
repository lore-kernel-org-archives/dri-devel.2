Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D55606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=NEreXXb1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5F6210F322;
	Thu, 31 Dec 2026 08:15:12 +0000 (UTC)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com
 [209.85.208.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36FF010E069
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:14:09 +0000 (UTC)
Received: by mail-ed1-f46.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so11082368a12.2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1798704847; x=1799309647; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
 b=NEreXXb1h/ln5OL56nBMGkowp02I096q4Ki/j+eI9DDnBNWoi8CEZHlDnm0/SOpz7P
 cv9fmPefQAbsqO4usCER6VTKwroV8LFLmHRny6f2fvc8gpfEcXsEZZgh77zz57VjkR6k
 qTakCMKqBWzVxgexapZQj9mmK0MV2ucYIiXmXd41V/+BYpK979BqGASjrI3UrYeuMZJf
 O5XAqAIcIa1FTCj4TdRaDbxcgNACJz2XHxKjaRYxwUh3bW5Ua4F/nFEooZnxiY5/QgIC
 tq50B5zvjQDFzWObe8TLSLfeLFe/JcUzGWhvqE1nJZHepUk9P1aNKJw3Uey+kSfQUqtN
 RETg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798704847; x=1799309647;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X1tRbfXf+I13YJ4/UjnJu65KDROTqEts6levmeSJuLY=;
 b=HXU77hJbTurwEQeI+GP072QRk4OihLjFZlqCo0zPlXVV9Ar+619hEGGbjkI+B8manO
 L74CoJ+A6uUG+FFvQTolwXJVte1GGTMCeJ2hhpt5TT29sUVOHGbBXf3HL3WAj6/CS96o
 4q/yJrRCfb+Upa+UeHz0ukpYFh9GqLqccIeECTdtJlswpjdcyoqwI+2hMabxhHuW2VKE
 uaLH5VGJVT3RHFDsJ0j8xACgJZcxp42MwOAeq4hSDL/oRgUG4X3psrnO5DV70ruiXK3t
 veFlWxvHaLe5bw/n43BLOjVfaUarCBRPJR5ujrGj1TYH6SFutrp1GrjA4oXE1HP+67JM
 vJdg==
X-Forwarded-Encrypted: i=1;
 AL+hErGg0jQWxvANWLxjnS6T3JyMvgpWJxkT5ESa1p0zg2GGiDQbABx8Z1b9iyOluCDJSyLvvIqhQOagD7M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHgIIGHWeFdnWlhmchcarRwjp5lfmwRA7MgHi4XOR60VYOynQAz
 qSFSIe7RicmrMtA3zNrR7VTdXjB2tC+8tFvhpoGatwZqX9O32pBKkfnRjwjPOTE45RQ=
X-Gm-Gg: AZFdTZfp7KOYaM9ma/G2teUjAaefJlVU64zVA+xwnoP05ola9XsehiVUh8p45LAh0Tr
 8mzzj50VXls3cKIlbausvJbbyG82y7E7m/o9p/EFLRn14lztIczSk/DU3V1qkG9NnNIgaNEtJlW
 woMPWAuKaXXIXV3bqTDjqxVCbHu7G4reieEZDcxvhlFBSTx+Wlbrmdf57qnaaIKmOH4xz2K3q4N
 SZ9AZpKvl/E03L4vvApuDV+8J2uLsc/uo4MYjPVEgScyhvpeFbN2skL9nCq5vQ50VhfZyFz6uTv
 wDQW2DSTTEEJ+SC3CiyNeFOHYaYAa3KTl3lGOq8F2Di02p7peeNXLLvkkaIX2i+rigzWSWVnsXF
 eIuaU8pjkVVIktoEO399p08DFeEujGRLJZzul7SQwNJYoU9O+HA0po78D/6SoSRJPqVuc/Ag/Qt
 6k0U4UvEjXWq79FkYn8xReOh7NqbGIy9kczaWz6g94AMBMHMOpRGz11nEw8S85ralZliiDlCgcs
 ibjn1CLQp9iI7zJ2Q1IquuCgC1tmgDh7H/b3M+x9J1YLnsum2CUUxHj29gi5T3ylBfBzUSdplvS
 M/fvdLrctDSYjyPUDeFJz1GpeLNDq+4Mg3PyHdui+MwOUEO0otp2VwUbpNEMMOp54W5eLWVKUN+
 qndbL6yYEiUYK7btDMd3FrwhO98m9KSnAxl2R56mtih5IHt09e5Pi4r8sY8DU05TQPkNL8JI=
X-Received: by 2002:a05:6402:3991:b0:6bb:6ef:49e with SMTP id
 4fb4d7f45d1cf-6d2ffda3506mr12934778a12.39.1798704847622; 
 Thu, 31 Dec 2026 00:14:07 -0800 (PST)
Received: from [192.168.178.182]
 (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl.
 [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 00:14:07 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:13:59 +0100
Subject: [PATCH v3 1/8] dt-bindings: mfd: qcom,spmi-pmic: Add
 clock-controller to SPMI device types
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-1-6d62359c07c0@fairphone.com>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1003;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=rCTHwOlMD2x7VRKTRLBmQS5jfqxBPJKUzU3nbqseqCQ=;
 b=gVl0+cQ1PY+QcwUGCfIUNai93FdqtsdHWl3O9GAJnYRavw+CLSFsUEIDq7kYOkhOb+gmphL0T
 e0voCJJY7A0CEcy1AxsoVCBCu/MmQwHBPcBUXWfWOl9g9t6yQB4T/fB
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
2.98.0

