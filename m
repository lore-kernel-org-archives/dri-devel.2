Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD38606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ny7TecbX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53B80112748;
	Wed, 16 Dec 2026 10:43:11 +0000 (UTC)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com
 [209.85.208.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73431112712
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:32:53 +0000 (UTC)
Received: by mail-ed1-f48.google.com with SMTP id
 4fb4d7f45d1cf-6b88d143160so2028692a12.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417171; x=1798021971;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
 b=Ny7TecbXLcDch3vcwJa4zabal0ryRuW33tFDdvRVFUvWGIvJZsI7Ibn6xEL+J8Xg0A
 G/q4sOjLeB86O91RKHjlAnzXVb41SxGVcKVohmHxicanxFm55i4edp08/TAAoQAmvpbx
 iV4CMXP3PUFQJatgQftXiH4mL/XEVJyH4QFOA7BvSQntJ2NB+/PG1iGWrDht6/Z6eLaB
 LRXrTC8F8/el6eM7VU8865r44Rl50zjGi6Uh9vF52jnOjHYSMN8pniQJRM8FlmaO50HV
 A8WQQGEbyjSHITo/k2pvn/yE9TnvhMcfDRutz5h0Wespe1JsoHzvQNo4KCKdY7nspirg
 DDaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417171; x=1798021971;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
 b=KEnUTuvNZDWJXza1ELC5+Xw3/gTvAIh7RWyLegx2vhWhD8ZNjsBjlxAWXOl8LUsdx5
 yzx3WZ/f1PK+cmnxRDGKYdrZq8FYJFmxJdnHUx05kHUWFSg3WbrD/rncdq3gar2ekXb2
 3JK9xqZkpEn93FtwRCYWTKSdr0aslrZW79Qq1ZB5r/jmUpEUBGBAJt9gGp+lRxEFHQcG
 q4JRuAjnZ1w38N5WaSXYaNUdgBZXHJiYrqQ5FMLkIcEtWCBHPhtvzurgdXtOZ38UKLoR
 2jSuSwkqB//fBhlVPC8nIsO7aYeGe9Mv2nqeCyd4tks7vPWeLayDWIsWBi79t6tBxrh4
 joFw==
X-Forwarded-Encrypted: i=1;
 AL+hErGVdL6GpdxbqMkIBJPNpQGDkqtOVzRD1pXj9F99/cQ0WmIZvDg6/y94HgYmqrGz947KyJ/m0y/GzCY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEnudEiCCV//KB4btEVa/gbjHQigsFinG6BZvk/PlA34ZQJAcoi
 GR2aegw+L4oRSoG9+WMbAxFR3LMMi+asi+0zIkHkCbR4+HKLL2kyBRhUYHcZt33W/8Y=
X-Gm-Gg: AZFdTZcHTQufOzlr9Nimr7vLeGaQCjUQDLJAIoceQB6a60eu//RZLPUPPjHjxpY3RKN
 Xt498uip5F0wFSLfpPvQqQIggBn0LpZk6m6RFxHo2SU8CpTREUku18hrf48adog7w8khqCS1hRv
 ZrVNbKQnILMIIGwGQg7go56Egl1m7hj3+zuo0CJNIYB0DJxqjJcZ8VZlaRRKueeds2Z9/BkOElV
 ERog0hNoHArS7JjggMpZGCidZeZgrfm/gb8xqkPoSPsEd5c9HhJXSs6a+fpLWRWaGBHW47ypvvw
 ac4FUsSRjHzBTgwH5FuhrRJhy9oXXAE41GCkMtOfzdC3IIZXD0T8Euz7phuFIUtyR96d4HQNkbs
 myu4/6/VEemVtpY/D5G2fu+biTdE42OsuITH8Ytvw/NrhT0imoh7YD5fUHokTGYIFShMdHpkaSO
 B6++gzcw86bOw72ywkM7RacF9lAmN2JPpya4obM3xibj8++///imAqXrq9G7fbPtiqxt6woLv7W
 CO/0bZ6fNMAajmWKIgm7f0IFuVgNDdgC8/Vb0GeLtEyEUjkIkbHM1I7T54t6THyI/GO/pEAlt6S
 aJbeOEVDiVuCldJXoCx4CZAUsPIVB4ZGrJrTrw==
X-Received: by 2002:a05:6402:13cd:b0:6bc:703f:63d3 with SMTP id
 4fb4d7f45d1cf-6c95af41628mr1171385a12.0.1797417171137; 
 Wed, 16 Dec 2026 02:32:51 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:32:50 -0800 (PST)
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
Subject: [PATCH v3 1/3] dt-bindings: phy: qcom,dsi-phy-7nm: Add SC8180X
Date: Wed, 16 Dec 2026 13:32:41 +0300
Message-ID: <20261216103243.345527-2-admin@mswin.me>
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

SC8180X has two 7 nm DSI PHYs. The downstream SDMshrike device tree
identifies both as v4.0, the same revision as on SM8150. Using the
SM8150 PHY configuration restored readable output on the Huawei
MateBook E Go LTE.

Document the SC8180X compatible with qcom,dsi-phy-7nm-8150 as its
fallback.

Suggested-by: Krzysztof Kozlowski <krzk@kernel.org>
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
New in v3. An OpenAI coding assistant compared the PHY descriptions,
prepared this patch and message, and ran the host checks.

 Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml b/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
index f397ba3f..d6358daf 100644
--- a/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
@@ -39,6 +39,10 @@ properties:
               - qcom,qcs8300-dsi-phy-5nm
               - qcom,sc8280xp-dsi-phy-5nm
           - const: qcom,sa8775p-dsi-phy-5nm
+      - items:
+          - enum:
+              - qcom,sc8180x-dsi-phy-7nm
+          - const: qcom,dsi-phy-7nm-8150
 
   reg:
     items:
