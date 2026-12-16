Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45544606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EsjzzhHp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E0FB11273D;
	Wed, 16 Dec 2026 10:42:53 +0000 (UTC)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3795C10F565
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:32:56 +0000 (UTC)
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c5588e01920so378284266b.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417174; x=1798021974;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
 b=EsjzzhHpgDLG0Yu3sxlPvZ75FGmqov1pA3t3eqO2J+UyPmhfy5+34R8NJ+9zWWx9aY
 7bbAzW4C1c6nyNOfDifLjCFp51mp/bTZpaR8bYXYhn97IehYbqUakGrPNA5MhR80UWGd
 e10qV7/T9ez4BEJGIgRcCs7MBKa4WVTj/YMLFjPE0sTRacYHcKTxGZr4HCnK1aWhUsrD
 FyowgI/T5ndJYL04arMgyVNUusGCOhbCRu7L6OCQ2knZZNbBzGUjlkH8AOYn1tsKdpgR
 S5R6X3pUhxf1plHa378aS4Z+x/ljBIVlMZDJSTt+YAis8FgKclbVpNJ7mkIYEXiG3OPV
 flWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417174; x=1798021974;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
 b=uRK8nm7JvNPMKgCs4Hsx2M4G0uVoGg1ZW6wdu3OGnFaTaH2VhyPbreR3PnUFVVS+fy
 ERlllqL0qOXGlxOoj9s00DfGll0DPvOo6URhOaAwksmYVXG8C5Z/3NcSclNk8JXDWLAE
 W4l8bQkp8+IU2eVhAjKw8HKP6i8jV+RNFzQ+3Y8xwH3+0WijGfHZMaBJUlSHqqTOY/FA
 V7ZzqKilD6Uyy4U3nqqZfK5jNIsJCDlw/+sQRcHGU5b0ydTF692WbpngPeiwLjW376tQ
 UmR8G93nvhr/qCHSBYD/xnQiHilViuOGwPi1Cvd3/sTEWOmYvOlDC+FVzMtEzdavzRsb
 fWCA==
X-Forwarded-Encrypted: i=1;
 AL+hErGWn/vbxf7a+jIjCTBF4Qgh35jDC1l/nRnRZh3dEJX+ebvcibs4KIohBCL75bIE2OPHl2CE8rfOLkI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGEcGbjmHMQ2f9D2fv1WV6ufuKEz9LmOR+BAXC43zwmy+Tot5bj
 1fgxBszkunCD9yqUKWB6qdr9Htt7AysDI6KFkX0W2F77vycR2FuwN8ePGlh5x+Afzes=
X-Gm-Gg: AZFdTZcqwJMs4/Bi3fXBI0kbZykX/MnSSnUJFweUkglSc7p8uw1OFkxhi+IIiyb96n4
 vHJaVTz1RdukXIp5r1L5HjgBNRDXVNG6XEMmvtcyvuxC7x83SIrh7tsS7fRP030nIOBuP/bAuAM
 B0XaAXneFDaCpxqfY+q36s9OGfV/+EOw/tR/g8x1jBq37D73AP9Rak+kBx8oVa5EPneUwW6HyOR
 9AkJfCXc4SnUY+61O0JFN999ekHXN32vDzaAvK5hGHlVJLXGX0vnwn77nZrgviGBwWncW6dd2eH
 kAQkoq1J9kX5Fpv6YsXRpqMyVEI3tS/jR88DBkobdtLE4mIjxNOLBSS+RAaiKB1QgAoklVkem6x
 3WFqlbR3rq/NxYlRFv74BhaJxx8gUu38zKGUlNqu9YMuA2YXhiLNYnZEIrgKyfulIpLFwaNuyqP
 HtZ4+H/Hgw6pvSg2dDekTA06U0vZtuJeo9l+usL+suejSeV82+EDgXkQ4h5ZWbfYtd8k2uWMJjm
 hiNDVk4AQ21Ea4pQy8hfyKhmacCVKWHpRr4Snqr6t2d9Y1zxGgDY24xneevKRhLLGedhP4iJLIX
 Wo9BlnKmkuWW9FVyCvzWZVSjF7ru0lT1yHifpI4=
X-Received: by 2002:a17:907:7287:b0:c56:752e:9229 with SMTP id
 a640c23a62f3a-c56752e949dmr126108166b.20.1797417174364; 
 Wed, 16 Dec 2026 02:32:54 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:32:53 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, vkoul@kernel.org,
 neil.armstrong@linaro.org, mani@kernel.org, linux-phy@lists.infradead.org,
 jonathan@marek.ca, lumag@kernel.org, freedreno@lists.freedesktop.org,
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
Subject: [PATCH v3 2/3] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Wed, 16 Dec 2026 13:32:42 +0300
Message-ID: <20261216103243.345527-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 10:42:52 +0000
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

The SC8180X MDSS binding requires qcom,dsi-phy-7nm, which selects
v4.1 PLL and lane settings. Both PHYs are v4.0. With the v4.1 settings
the Huawei MateBook E Go LTE displays noise instead of a readable
image. Neither in-tree SC8180X board enables DSI: Qualcomm Primus and
Lenovo Flex 5G both use eDP.

Require the SC8180X PHY compatible and update both examples. The PHY
binding specifies the SM8150 fallback.

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Require the SoC-specific compatible instead of retaining the old
    value as deprecated. Explain the impact on existing boards.

An OpenAI coding assistant checked the in-tree users, prepared this
patch and message, and ran the host checks.

 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml   | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
index 00e82bdb..d4645c59 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
@@ -78,7 +78,8 @@ patternProperties:
 
     properties:
       compatible:
-        const: qcom,dsi-phy-7nm
+        contains:
+          const: qcom,sc8180x-dsi-phy-7nm
 
 unevaluatedProperties: false
 
@@ -267,7 +268,8 @@ examples:
         };
 
         dsi0_phy: phy@ae94400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,sc8180x-dsi-phy-7nm",
+                         "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae94400 0x200>,
                   <0x0ae94600 0x280>,
                   <0x0ae94900 0x260>;
@@ -339,7 +341,8 @@ examples:
         };
 
         dsi1_phy: phy@ae96400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,sc8180x-dsi-phy-7nm",
+                         "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae96400 0x200>,
                   <0x0ae96600 0x280>,
                   <0x0ae96900 0x260>;
