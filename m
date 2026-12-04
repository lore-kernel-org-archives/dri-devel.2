Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BB8606A330
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUIJ26Tu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08895112D33;
	Fri,  4 Dec 2026 07:59:59 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2F0710E198
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:24:34 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so295165f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 22:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796365473; x=1796970273; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
 b=ZUIJ26Tu3k3tZRH2yLZBKt1mHUOUsZDOCKcG6wGMhXEAfJOEwDiW4uBUccleh+8vJq
 /hiWRW+utnVFp05SLLqVmc5eMzF9MTqAvLr1dbpnSahN9fmOZXSej+EgAcrXh0uG+ifE
 qSO3Y+zo2T/5pEAWnyli7VZ8IEMu5F6e1t7p7yH30FYugHsXXEiU802HK9gvzvTzDGWb
 9rYMuOKoqmoVd7LPAPGFMVbh0whxxZwjxrILc2z96cMWGTVtDYZeEed4dES2lo6wttAM
 40P5mqqXJnKsADOE8y+de/bIh6KR9RIeGXAhmt6HDlHSQFQ1eCtNgXy6champfqsPxQF
 Qu3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796365473; x=1796970273;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
 b=g8L7tnp2UdYfIiIhoATLH70bFqKU7RnwY6HTcfZorAWdZIWrbsY2mopSd/v39I5DQI
 g0l31/6LFaEkJjBTYua4FMcIJ0N4tSufR/EZYq9+U/mL8Dk9QD75UeqyypwcgafDPbjF
 /hGFks0mExafIXvuZXzXQqYKdxZaeQSyEmiCol/iueEx6iKZXH/UkQs2xMqAablEauJM
 tGs2ak+j8NuME/GfgA4/6o46sNtwe2NWoebVlmLsMoo47cABQ1UtKwIFmQWMiN1noutq
 X7qGYT4nq4+8/w9VGIiGex1f+sxUfAbOBE9+sFfK59w1iIIFLNa/wUZ0ThrvxWxwUfPn
 qflA==
X-Forwarded-Encrypted: i=1;
 AL+hErGYnkDbK9pHsdf5PM1RWVGyn5XODQoJmbY03I2jRW0N5YgC+W23/ie1TrIUfi7tNJzwGIbiLGduqLg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+zHAiPSZuEjYScq/Ro7JTbZhpnKyBiPnaKL3M/M0ZcrY4HK/iw
 OSQcy+9qRjxgNI9PMBQWWzaT17e0WLVd2vu1Dq7mCyrCiA4eAXdt29c=
X-Gm-Gg: AZFdTZdnYO0wFfE5Xuxi0vGFYj34ZWRj1h9xpPtAgSHXrfhOjtiqtm7W4T+3blqYgcy
 6t+/uTSwnoloopL69WW0LLs6IzFAehdYYPKqMmTOgNYFHU0KnWWTzT6rLAg5oQmC4lnQjmmirVk
 GsxdViuZbCasr5cGOl0asC/daZ/x7LdMtsbBPqo2f/i/yIAtOebniOUOuY7GsFPj5rsaR/va5j5
 KYctJHhtoNAtxZELZrf/Z6OerYlKKJSQRTqxqaJAEo2cmjoh4Qy1HqbPQ73rFNComaUB9kobYgl
 m5c1KdmehQP2UiSJrjNxKAGXXFbfXHLQeTdDHNomo643aX/cYNYGeGWV+PqT89q24mKObQhc3Sx
 OWvvoPdCZd9qjHe8zEXlfi7eK9pv/IgkmnwG7q99ZpyD4Z5GYyJyMqV+8qG1fDdXOH18f4IWzls
 lk8HU2MoEt2gqokqM6B67HnNxmqfrUV7keo3kWKsyAh1EcvSA6lch2se4d2iBX/TZp+CcQdTNw1
 OZ3kKdxM4YN/hf5GWgb6ivqZZ864/bMpl8tjUmRF8XQnYEYej2onIJ4P5V4biMofygL93Bd/8ce
 UJVWkTdHB1tUC80yrsH0YyxcSFBQSWIk4EYbXYsLoAa1v6CE7ftRBNMPdI45hygVw1C9ytm3qGV
 PCWZSKraUbSU=
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id
 ffacd0b85a97d-4d1e86121d4mr1869606f8f.26.1796365472856; 
 Thu, 03 Dec 2026 22:24:32 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.30
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 03 Dec 2026 22:24:32 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jiaxing Hu <gahing@gahingwoo.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 2/3] dt-bindings: display: vop2: Allow memory-region
Date: Fri,  4 Dec 2026 07:24:09 +0100
Message-ID: <6453e078a3d3e8f102a34a48e8bfa98720eca3ed.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

A bootloader that shows a splash screen can leave a VOP2 window
scanning out of its own framebuffer when it starts the kernel.
Describing that buffer as a reserved-memory node with
"iommu-addresses", and pointing the VOP2 at it with "memory-region", is
the generic way to keep it mapped 1:1 behind the IOMMU until the kernel
has taken the display over.

The binding sets additionalProperties to false, so allow the property.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..be75c5ee7042e 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -120,6 +120,12 @@ properties:
   iommus:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      Phandle to a node describing a reserved framebuffer memory region.
+      For example, the splash memory region set up by the bootloader.
+
   power-domains:
     maxItems: 1
 
-- 
2.54.0

