Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52062606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=KE9Oq3SV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 577AB10F802;
	Tue, 22 Dec 2026 14:32:37 +0000 (UTC)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E53910F802
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:32:26 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c59b602888cso134861666b.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797949945; x=1798554745; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
 b=KE9Oq3SVrfFDvXrXPT4rgJHCLD/c4a47woxIxeSbC7SF8uV+HB5FKHzwjbTAwbCb/z
 l6LFZHP2mN/Hzy3MaAHk7LSgW6GcIXdSsFRbYSS/mZoJw3r7RiOxmwTvGrKbjf4nro2j
 ztGUOFB+iWMNNk1wIVJcIFeLhtBIt1K+Y9du5bs50y3rFbIBbl6h9taop/3U44/4pCtZ
 gCLHtcZYLOafQ8v0hfNAFrj9+KK7MmiyvcJ442lHYS5I2yaIHVVbTsuypkVtfmaaRx1X
 KPU5rgvTDkbQkI9ZaS9n0UPasT6TdO9lepjdtI4K81z7W3SfK8iHl8hEkIlWWrzQGE4B
 cSTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949945; x=1798554745;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EyMfN6W5bjfM1C7xidJw4ZqSAgz/9KDgZc0umWbAbKs=;
 b=Vali6Sf/76SYAguCR15Zsj/ikKhDz6mIJXJOiUFwtWui05QbXSw/Ql3d+bfbxzWO4t
 tPVu8d2cgW9V8v6GUQ1MF8OATdHAhkwZcyiFLwdP3v1oUeeKI8gBJkGrQf2Pwr18Vh7a
 QkuM7GmglRLCwfqLFEeHqOU2Z9bF3vjrWtVzWozn4AGNQtwH/2Or01TqCPjqn3UP1reY
 p1FrQtYeHyC80gsYUfCS9jdpVMJrMWmc1ixtVJ2624HAxew22AQiwabCzjrMF9g0mNjy
 rEpEcpzrUqjJZ9kvg4HWv+oY+wsppaBsX5Zng9B8Sgk+Ub7NRlja9WrP1LPe/ZVIz2bO
 jQXg==
X-Forwarded-Encrypted: i=1;
 AL+hErEyz0L27aS9+k1qWV0ZSqgvIOGlvkWFDo/XAQgvB2E5WjPYm1jabXb21AAJV2XdeDZoHo72z/g1O9U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEqEfHxn+xxkUC25rHWrYJAsatMZZZ+2XBSO0HOL59esPaNID46
 BW4Sbp2p3hGCSzCHut8eN51A5TZWmK9Iz91ftuz84AZ448aDGvJzV0dS69sXYGn5yE0=
X-Gm-Gg: AZFdTZdYZVZqvCsnG/39T9h4aA2XEfQOaOf12OzXU899OYlmeskTGNNtSnKebKvsWFy
 VSA7VPvLlyotLyevDGoS+jjfVnLQkF17+La/0r3NyuY25vqGLPYb34xKpPI9iRX5Ml8Sn7gMMhf
 jF6ZXp8MAjab+9fqpda+onyVQbauMucK8CeFn1MoxA/ZYlpNI+XrzZisEKXuXsLeO9ez01J2JVH
 jlxuE278Bve9VUwkBU2h39k9bI2pFBdjiLbFlsYJubSn5MQPFMRsXVfUt3W63egmPNVh3kT88Yb
 9xxWJZyex0fLtfWdjMQ0IsqVuge5xcfjWZsanTtlZEBGYvUiRFMDZdXrRnL3nvMvF24iTxEOrQI
 NMYLcmT98yuGD5FieRWTliwT0GwRYM9dbR39KjctabZ//fA7h6W9gRGQ6kzJZ3WfeRCx9XWo22G
 Avk7Q4qHA9xShut5hy3w4XtPf9qENfGfKonmzrQFcRFBSDXKKayRg2WqO/uvXvbweEL7EHibFN7
 FcfJmrRZPwxnqrRVufMRt0AyxuzRG4jlKoJiKoKQCeUss61b6PygRreKDocGq2RAIxDDXfWGnLS
 Sc+HkRW+kuhODS0vJeqho1LBL38bY5dr5flgOoLhWwsoA3RryO3tGkn0CxbAzk12nwTaC+YG7oL
 OHWjWbY1aVfNL0ZJdN5KZDcxE5aP/
X-Received: by 2002:a17:907:c1e:b0:c59:890d:92cb with SMTP id
 a640c23a62f3a-c59ea828400mr147042266b.37.1797949944981; 
 Tue, 22 Dec 2026 06:32:24 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:32:24 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:18 +0100
Subject: [PATCH v2 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-3-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=b9fEIpiwXuSFE2n0kGYPtpm9jQaMza/PX3pICfbtwOw=;
 b=01aT5kZEfdUVelPTV31ShmNr9DQ/ojQndPypawkHawTr+lehJRgYlIaYLqcMI7o2k6TfdbBqN
 hfxDISKQXIBBBsuFW1A+8G64IHaELcx7Fc3KF51EOONpU2zGeVBL2yN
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

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.56.1

