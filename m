Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E87606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iPquloeI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9D9F10F8D6;
	Mon, 14 Dec 2026 17:26:04 +0000 (UTC)
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com
 [209.85.218.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4120B10E599
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:26:09 +0000 (UTC)
Received: by mail-ej1-f43.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so408242666b.3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157568; x=1797762368;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
 b=iPquloeIQg6lLAdWRrKcUQ/c3k38qqDgwTFTIyFqbMcmTZUUQahUHUI3r/tAbTa2AY
 CCeQGfUVX+0+K5nXXGru3oNJuJK1WKuYdBrWUzQFyDtTZvoL454AFscDh6xKWmPFAYPA
 7WNdIm+LxbdwcZKIQ1IOSrAV3MJgI2ijNE3nl9y29osJfI/gLejs8cRMB6plgIYilfvc
 NlZ+5NdymRKHSwVq/Rtkgf530Se+3qYhWrAEH6JdRvyUlqs3jiI71zmIO0mT4+w71HZo
 DNUGBg/CMOSOOlQoL7459/2/9X4ex8W0+RpcbYq0XHgMHdreOz3It+3Za02S5fONnuK6
 +lRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797157568; x=1797762368;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
 b=eDjbfdIg1kp2rl5lMSk6kQ7j0UGfW1qQMfY8WL1DR31uA3dMEcBERtPKw/6BP8mj/m
 HTb+9nOeo8X+gdvxxf2j30mMecJlAxnABEy3MV2dxWWwlU2nkm6Ttwcid/+EDHEBGdtf
 vbAChyg2hr5k6vUuJznWgMhnHwb6McCx/UWV71stUTttPsEPr6dllvim6deiuTvMobxi
 hRX/st6vJgUdZ8cYWgl5Fc3DujGL1zckoTbh0fUm0Tfw6y7aV1PVzeX84TWZaO7GPWgE
 QLNiF16Mto2eTjZKsW7FQd6WNNqwIRKJLlMlteP0wqYzvi9JFm8MjPI0B1E8Ad/IgaZy
 H5ew==
X-Forwarded-Encrypted: i=1;
 AL+hErHQ7Ko/lZ2StohA+ethmWNpmWC6X3Ytbehd3kzd3+jTYqJ4+hMjb3LLfb5L4bsjefLgliXh3QC64EI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHianyco1hSBuBeru9KnU1kVxEhU66RiuSJiZci+eghSauk4oYB
 zgguvdMbs8bTh+Od1lQSbC+TR/660LOqkyr1rS6z+XekZgr3DoXCOG9kpAvMFHKv8Pw=
X-Gm-Gg: AZFdTZcZlJ7h4l6LjBrhzIUp2xv4UjrroxPfRVTHysGs1C2uu7VO2UcEnqLmQ0OoXNi
 C9cOPpW8Fu0TC3dJTPoPUFafx0gje3KVdFz0eZPvpUyGlnKRY7+1Zo55wcHObIwAFNo3AXxzZr6
 ihQVCrxsfCoyxDQ6DecG2il19y9/gTikorZvVBmRHKc+MHqSg0qVuWw4gKcES8c2/JV5FUy4PBc
 BSf6dUw+g14chsdMbuEWYs+vt9uop16MlO3utN6sJG3Mg0w3gNSlUfqse4Kc9rmUfYQKNn/1sQi
 Yf6Vd0lgVVmoK5ZeWAPgOrt7AJpm8vLos2O+maCqv3tn3sBiTSPYZstdVpBCA6MYZwE8BM8TmZL
 5C0mOn70tPuX1PsrUTmyWBqWzHT9zPrxU/Au9GfCYDpzku+124wxi1qo6Rr8mq3CjkcmczMao+i
 aXfmnIchJLZ1uR5Z+eKWhHngtx6vMj3emDetqeabRGmlnYEWsvdtu88ktLFJaaJw0H9Vgl7CE7d
 pbWAVEjGfrYz1mnIot+Fp/6c6uEbWkpkDGbGuUh3hkCGV1A/fhass6BI9A/PkZt26pSV0mKbS3w
 oosLB0C1wrYesi+243XRyOUykQ==
X-Received: by 2002:a17:907:d0b:b0:c51:e671:1263 with SMTP id
 a640c23a62f3a-c55edd67c20mr229386666b.14.1797157567587; 
 Sun, 13 Dec 2026 02:26:07 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.26.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:26:06 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, lumag@kernel.org,
 jonathan@marek.ca, freedreno@lists.freedesktop.org,
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
Subject: [PATCH 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Sun, 13 Dec 2026 13:25:48 +0300
Message-ID: <20261213102549.870390-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SC8180X MDSS binding requires the generic 7 nm DSI PHY compatible,
which selects the v4.1 configuration. The downstream SDMshrike display
description identifies both PHYs as v4.0. Using the v4.0 configuration
restored readable scanout on the Huawei MateBook E Go LTE.

Allow the existing SM8150 v4.0 PHY compatible and use it in both
examples. Keep the old value as deprecated for existing device trees.
The generic 7 nm PHY schema already describes both compatibles.

An OpenAI coding assistant compared the sources and prepared this
change after checking the DTS correction against the parent schema.

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
 Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
@@ -78,7 +78,10 @@ patternProperties:
 
     properties:
       compatible:
-        const: qcom,dsi-phy-7nm
+        oneOf:
+          - const: qcom,dsi-phy-7nm-8150
+          - const: qcom,dsi-phy-7nm
+            deprecated: true
 
 unevaluatedProperties: false
 
@@ -267,7 +270,7 @@ examples:
         };
 
         dsi0_phy: phy@ae94400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae94400 0x200>,
                   <0x0ae94600 0x280>,
                   <0x0ae94900 0x260>;
@@ -339,7 +342,7 @@ examples:
         };
 
         dsi1_phy: phy@ae96400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae96400 0x200>,
                   <0x0ae96600 0x280>,
                   <0x0ae96900 0x260>;
