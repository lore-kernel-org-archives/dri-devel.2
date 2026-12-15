Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE60606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ALvuxWMP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 344C5112532;
	Wed, 16 Dec 2026 08:34:39 +0000 (UTC)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com
 [209.85.218.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B385B10FE25
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:58:35 +0000 (UTC)
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so120554766b.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335914; x=1797940714;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
 b=ALvuxWMPKQuVmQiftXTQUYTMCITmfGnHc/J2ZoKcU8QVDXO3yD2JCOj9tbns9Olzh1
 ul5MXCEWodrTsKFNOurFjQlka9wI7lreWlpvGbNiNAEJWRODvBzLuhDJXlQpRKvQ5ozK
 f/2TWQxTOY3etGWFr7DPKIvxJtnSvDY81T4ubR3RAoK+rd1ksQgmlh/fzhpe8zy5rYXV
 rWYqoisPpppHaPBEVRa16cVf1+NFZGR7HPmRrPQIdOb0QdP3y/t52een/SjPwcI7JzcO
 4CXJUlAuVobxIJ9oZcoPCFNXahgiwLEaO1pDQcDJ7EIZ7woaOSmBrdoq/do9CDn5Hzb7
 YqiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797335914; x=1797940714;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
 b=s+UQtpzNpikWbPI6w+egFSukDX106CH2SxiAXTSBkdwDWEM+bwnJWpxJd4BXU0z3DG
 LjWDE77kyMXyQ5wgklUF2Z+yb2tIQIgVI2dR0TPT8rMac2QMD+PRCj8ujqFKgTZLole7
 aZn64iENTvr9rjkClyhFg8LsP3Zvg8HrAbzUxmucJxBaKGy7YbKCE9G4XHHXikLHn4Oq
 v5TFFk8SCgjgqluCFZzd0AF3pmossLtbCo6QIXCat/mnNqF14pZG0l3IiUnHjJf4Rb1V
 Z8CcCn4+dgQ6leM6eDY6CaNEvbdLBGM6HAKFl58xmynjeV7cAIbwVCLyPF9A7GUGZHRY
 JTsw==
X-Forwarded-Encrypted: i=1;
 AL+hErEOpQtnyryYmT3DOrh6pc4/tWp3/OzA4oHniSe2m/9Ref1TXx2E+OzEaom76/px47xsteIYH0MOie0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGXGwGPh+YAxvCOu8UmzYkGYUo4JeozINvweNLeGRTXgQphXTuB
 gcEptMT6tifkwXGuUz8MV7UpGY9ySm2Eog2ZKyCW4NA1XoChsZpzlVclqAI2zgafUD0=
X-Gm-Gg: AZFdTZfaEGA+oKoPBIB+zb+tbiHW+tXwDxkhW47ZbUlAVEh2t8V660Qadx6M4WRUW2E
 FCt/m7Zxc4t9uTH+ni0XNsN73do/7hJgKAPv5GqATnj5epfNSRYRNFdOPbR0zLxbtpRxbcx9ABb
 9txYl/PYOfS5i5WskF4B3IYi84C74U9lqgVj61SRK7G/ZduY1WwxPQsZDRPCvf8fbHdNSDYuepV
 yv1QimwsZd5B163IvXGPKhzOvCx0INsDU0LiPp05A4aVX0k1SSLuYgop474Hn9aoMHCVClZLGRe
 BGemrBbtpJHS9flyDYkiSSBC9jT5zSNvdSLk0i09cwRb/YozCBWG3Q3TBpQwF0NVoFe53PBUDbj
 r7T99SPOPaPNILiFPPfb7YJsGaN2WwhvD0e4wF5cMdRKQntUio4zRkLOLlnFISloixRsnlUAwXU
 X7ylfiosKdQSENvTgCQt4FVSVVUq61uJxheM6Q12ndNYCaUeNWRsY7PN9oZqSqMlSGxe2iEkzJC
 /DYp91nzIMqY4Y4mKs4T6/QdsHR1efzNlUP3i1IDosd/T3hifh1zmi1xKeJNUEBRVrIJ2l/Ys1A
 5KxAgEBWkMxBFJar
X-Received: by 2002:a17:907:1a88:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c55f39b0810mr603486066b.37.1797335913366; 
 Tue, 15 Dec 2026 03:58:33 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:58:33 -0800 (PST)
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
Subject: [PATCH v2 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Tue, 15 Dec 2026 14:58:26 +0300
Message-ID: <20261215115827.1302369-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215115827.1302369-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
An OpenAI coding assistant compared the sources and prepared this
change after checking the DTS correction against the parent schema.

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
