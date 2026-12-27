Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF584606A323
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaafLNZJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D03C10E053;
	Sun, 27 Dec 2026 07:16:02 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC0EE10E30A
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:15:49 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so39660835e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 23:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798355748; x=1798960548; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
 b=qaafLNZJse/UYoLnnEfbCDT/71CHirxFXTCmEgTbLI2okYkesx710qAv8FU2kA3Ska
 ZlZTnM2jev5wsgMPmLvoHCpwI1z9kZ//tyySLjKUoKtnoON+h7h71JInmumPxOtIJvYm
 Q7q/oq3qPhRJB4xtQIdsocoSBF+PP8NV2ftdgEeFg7/eU4kVkLCa24x72PlDsvjLu8R6
 MGs7fcwK2MNe+xIpoOgdLkkRuRkAYhqsj/fxs58KONV/vhYR9xNVaK9X+pNIAOpUSx+b
 K8GON+iK4IvIllSsgO8bScH2uHWxXdMw0YMbGFlvsDlnKToUKqQIUgtetJAQvnkW/uz0
 Z07w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798355748; x=1798960548;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
 b=WSmXypQWQQ8HNNS2z94QUcFx9ghMxBRULjXOwAtxETJvKEwjY1LroXbxkfuBwN5arU
 EawGlINyF45up4z5XNSm9hkebu+I2hIzwFdaZVKUkMij1TRooewqTf9Ls9Ew+sKaG7+S
 d7OC90/mFwU2+t+WsoQ6ukqKmBhUXEdGhZgCOoMjBgcx1j55xPQjf2RtdneQz3ZKeEgO
 jD/UxYO6OYACcYfEclOa+tkDEKBD2yW+55kjA9FqDwWfTXHpB3obmhDO8Zm9c31av/Eq
 DmKS2rKD6RZU8ikvV3g4ismll9h9m4jJKFPPj/Z5CAjGm8C0/B+os6sktGqC5Cd6JcLP
 P7sA==
X-Forwarded-Encrypted: i=1;
 AL+hErH5KOrQ1PyGyozseicrDSqJfKSLqIz1Epy2wWikMpcJL9cR//AHZtA9cKlnhSdZY97Bomr1Mp4pL2c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFcVGGkx2+jNWO8E3Lq8jP6Cw6tJDBKGXup7cHQ0yUYXRD6ejyo
 phW1QhN6w4PJxUuwAuclN5cgqmF3tMAfCP/mNSDFCZTnh8j4nSpq6/ga
X-Gm-Gg: AZFdTZcW3qNY1ujHFq2/KvlbnV4sT5lY1KkLY0McvE8b8MHrhD6hY777OEJT+csJ9Gw
 3fpo5oly+txz7TJwszjI7YdKdg5d1D5flROtWYGXwkFraEUgXjSWfhWikh1/9ShubcG9u1C83QN
 8EYx6M5wcwhbKEGI3IAPHxk1hDlKB1NDMlhZcl5hNsjvNviqmNYBmMvxFielna3jUrTPDjdNZjO
 8YwqHJQH2G87tz7bR15kCALfB3qT5UyOXSA1Z/PIzOmy44/WP3Cya66frzCci7SPsF2/ofXRiw/
 h1n+ANQgVwInmnptYM+YQFITB70en75c1EaQys1eTphQtmcE2KCFYG5I1tgQgUx2sTLH4d0jbff
 dXsu2d0F8fVFrZOL3foIqc9urfsoUKGn68vzhvJkhERQnYFrq2zvSUFptMfaLYgMyU2gMmz6BXr
 uBn34SchENylsa10rME09Bv/I89R1ql2HNxJVOtICYJ5amrAY/XB3vLCCMzvtoFtzLPe4PET1Ph
 SzglMlLZwLbph4nsnomACosbE3xpzRlzrQEWg8Xg/q01UFT8OJGSnAoTrZGPRlpRlDaKEfbAwZL
 V3tkfT/vGk46gCU6AH+gzYed6DpG/IQgM62ea1vd3UDD1PE8rDzQZYq3eYhDrYHm8az5cUAppQy
 3840jaNcBJcs6g3rhUVrWTDF00u9LmuZt6jPLVQNnr6Ve
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id
 5b1f17b1804b1-4bdcf8b637bmr243423245e9.25.1798355748167; 
 Sat, 26 Dec 2026 23:15:48 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu.
 [85.67.246.30]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 23:15:47 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Abdur Rofik <rofikcoga@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v10 1/7] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sun, 27 Dec 2026 08:15:38 +0100
Message-Id: <20261227071544.11513-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

