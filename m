Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824AB606A68A
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i33sGstk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8152110FC3A;
	Tue,  8 Dec 2026 15:44:24 +0000 (UTC)
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com
 [209.85.208.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D68910F0A0
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:03:06 +0000 (UTC)
Received: by mail-lj1-f179.google.com with SMTP id
 38308e7fff4ca-3b00804c30aso22383841fa.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 01:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796634184; x=1797238984;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XNR9HVoY4qzcFaE45CIJcnpnMlj13vSafXQNupvMS8c=;
 b=i33sGstko8e9iz+ukawDdGrFDHVVQ+ywKdWr0CooBaFXBG7qqf40Rs7IpgwfOzvtcz
 nDQ9kv41sbaFc20dOx+Rf9GJRSIfRfRXclpnhdyXit3jojYxTIvHo43Hthpkn5wC9Uey
 yik7h2luWz+hOGvdT1sDplhpRU4Ig4YaUVtdu5WiOPVB8vmWv+YCFUL5sootJjo9a9G3
 tYO40/iZIAFcNpB4hUCol/hNp3Kre8fi4f6poMaujMou7PW3xbIK4sBbCY0HeGdoDjnt
 r+zZ66mxiKaybT5INwEHiCuN1xsA1Y4vdAi58wyK1KeRT8TuqAJHjJTQs6TORVkZ6uw3
 RkCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634184; x=1797238984;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XNR9HVoY4qzcFaE45CIJcnpnMlj13vSafXQNupvMS8c=;
 b=CktfP0gkrml8U9M68PJq6tgQocieTcsrUAvAJRk3Ub19OcsJVKvipqimysg9kmxVKs
 LHTMrqcVZMSTKGGklcxpSoqt+RSlOT99KzJ9zguqSyz9gh5LXpRg+7RdRwu3LFQqvRan
 7PbcTHKIlpeVbRaeNjgmde9SAiVDtY6cyI6boYKfzrBIi/0KfLWy3qdC46u+uHqkFmJU
 d2E6wO/JPuHgp+9pmZUKvB3kT0DNljB4uszn1MnobnKuE/D6RjxbtlSXhh9CTwLbSHuy
 g37Pe32XoH3XlneS/aznMMFuRUXdSMbObfA78CEcelE76Bdh9iPQiJWH1WsUTez2cXUs
 kLww==
X-Gm-Message-State: AB4q+uGkFUpJEtv5YJcuVD8DU/uyjI0yIA5ivz2b1BKBYjS4PGCPylEy
 4wAZS8+1NPx9m3sbLB9BukaWPk23MHfRrUVBjyglIPHyw/k1ETm7EfCYaf9K0TNzy+8=
X-Gm-Gg: AZFdTZed0lpEvVob4Mo7eFT2KNVsSddEehF/AlKlEPZVzgSku4HaB+AXULA0pweZwZ6
 V+pfybXOsx12/cYFWjfOvA5QYwY5cpaGGb/iq3yWOAU2gZtvOyMEshEsIg5H5LgTIKrRHW2wQ2Z
 bUP/nqrctJK7AQ9OVqq9yY7LrveL9dwkuAQpCUeiTKsQ0ABbWZ6q/Sqr0lAH+0M8OotDLQP55H0
 YRnMSifWJDpZmWdXWaPKyno+T5lz/FrIsJnZ3ORajPqNbC6bElSjTNAggsxNAGAa2bb8nOVsddv
 kKtCj8MLRggBl78avxuQYdASdPrAD/qtkiYm5Vrop8f75gStXcBvLd3N73IJFvEcqz3FV8FSUmI
 uGGITjY9P82vwXwmXCLm6d8VEgcXOifJ/u40Gg+klZbITki2gkOYdv7PIWfxBsfKHIsXCnqT28m
 fNZjEoZRjgT9EDzaMXoJ69/KMuSpxBU5yalBWyzZCxW/2zIxh0bHahPZVE4mJ9H5udrx+Px3xdn
 RI7P4CTgD3HBPfLsVqVrU8jRHZQ5UoA0R5+ocGru01+DYZgIpPCsghCcdxkRTl/Ngzueig4COQd
 P6y0Eo0J/FPsJkLqE6fsJ5W3uUlcDQsPbIYMSSzdY3dQCXy0RdbZgELhP4Dgcw2JFozv1Qb55QU
 cGtFdlXO29A==
X-Received: by 2002:a05:6512:a512:b0:5c3:a0f1:c2d with SMTP id
 2adb3069b0e04-5c3a0f10dd4mr311415e87.34.1796634184420; 
 Mon, 07 Dec 2026 01:03:04 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net.
 [83.150.40.162]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e06sm22654124f8f.24.2026.12.07.01.03.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 01:03:03 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH 1/2] dt-bindings: display: panel: Add youritech ET050WV05 5"
 LVDS Panel
Date: Mon,  7 Dec 2026 10:02:41 +0100
Message-ID: <20261207090242.410114-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
References: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible string for the Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 Documentation/devicetree/bindings/vendor-prefixes.yaml          | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecd..c3ba098486c5 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -389,6 +389,8 @@ properties:
       - winstar,wf35ltiacd
         # Yes Optoelectronics YTC700TLAG-05-201C 7" TFT LCD panel
       - yes-optoelectronics,ytc700tlag-05-201c
+        # Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel
+      - youritech,et050wv05
 
 if:
   not:
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a75a0130c4c7..d241b4d4e3bc 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -2007,6 +2007,8 @@ patternProperties:
     description: YSH & ATIL
   "^yones-toptech,.*":
     description: Yones Toptech Co., Ltd.
+  "^youritech,.*":
+    description: Shenzhen Youritech Co., Ltd.
   "^youyeetoo,.*":
     description: Hong Kong Cybodev Tech Limited (youyeetoo)
   "^ys,.*":
-- 
2.47.3

