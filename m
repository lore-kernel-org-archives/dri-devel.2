Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7DD606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:04 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C57F10F88D;
	Mon, 14 Dec 2026 17:23:55 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59B8210E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:29 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso36105e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156268; x=1797761068;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
 b=brkZ55HrIKYnm8QWa92GKcS8n2bsQEMh2hkTTksNlIk5nJwVOsUHqJp8JzUO6pQkAD
 JuPiypi757iWIyQPlSgk7VkQJLX6viAaR64WqZSPheXxC57dfpdaCeDDaqXni8H7rRek
 nYs/x/fA2hqeg2tLsCH58tuiN6CCvnfiXimkRmNqozP/3f7s6U+acCuez5ubLqPWX7mY
 OUaNa2wuqHDBNnSjO/nAm0yyMvpw+xscYsWXwZD6mdHXVzvsk4RJ5HiUUgfNsdy0mq9s
 +Fw1bV2dPfIpMG3J6v9dBL1iiblxTaKRdsH+Q5BjuEitjK5VAMR+f1G2azkIusVFK4yt
 5uSA==
X-Forwarded-Encrypted: i=1;
 AL+hErG9ab2sI+qzY8skw8mWXSvRHlEebUBTq5fXemoZd6l4rhsxWbo7caigsnUqNYMqdYIEsFwCP9uQMIg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8ZY5Eq9Pb7YfAivDBtzTPRq2GD3/QuNluvRiPPF65ma9H4YZ1E
 0KeR4D8B3P5Lce5LdT0bVA84D0b6WSYjBu6ZBSiHvHo+nxfgjBDbm1W1jljOwoCn
X-Gm-Gg: AZFdTZf+EBzTYYZl6foasJ0cD4/t4lXV6bXzpQGAu+NILMeu/rP0NSG6w2wlwpE5yFM
 f0Vv2/KrWNKArz45IAnXxWOhMlYswgSuFF164gvh10ShUshFNp9tkbmqsmcLJtprECkbLuNHGmd
 r5ftpkNWw5rkajypkjQOfIGFC8Gz7ArlULuj12VgEeb/PkyAm5j19717aI+/+wJiPXI8raj9X5Q
 qXgOhUPPsCoS+xOjKEdCGyBiLLZmt3LC4ShLlvnv6WMX0gpluxW59SjdPpENY2IDRJYnt0/MPR3
 +ki+erDeXigErxksERhJlEfCue4/mnd+oh0V1Ad/HK1C5jQclDabrjllICFM1/MamOnlraM7013
 kYfzpP4llWq4hmXbWnfXznxZdi8cDJUI1234/7+mAnsgXeYQqafJs8HJfRvg40z9yjpJOdDeljs
 mRdni0njSqiJjmZEVlde8wXndSLcVMTPOG7ke2qFhWnnbsRmWhu6fsJs5uTFUYB1vqQPlNsUOVf
 QNhNAXDEcL5FHLr1rJnzc2kr4IoTXoguzwkhm4ZDsUD9DbBPrESH1PztOc11OhSU/NFyeq1v38c
 c6HL3TdBZMY7GaAJgRQAdo2bzaBQxETW52jyZ94+bFaVXhawcxL1dru7J60y1TGy1S1j6sG+fnD
 7hmoWHUndlGRXU8arLn/5SRbnlSBxQv/MAbtGIqXeK3hK3w==
X-Received: by 2002:a05:600c:870c:b0:4bb:e25c:ea10 with SMTP id
 5b1f17b1804b1-4bc350790a1mr65584685e9.32.1797156267737; 
 Sun, 13 Dec 2026 02:04:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:27 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [RFC PATCH 02/22] dt-bindings: mfd: syscon: add the Amlogic T7 system
 and power controllers
Date: Sun, 13 Dec 2026 10:04:01 +0000
Message-ID: <20261213100421.907799-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Amlogic T7, two small register blocks hold bits that several
drivers need. The system controller holds the secure enable of the VPU
video encoders. The power controller holds the memory power-down bits
of the power domains, which the secure firmware does not switch.

With no binding for these blocks, a driver that needs one of the bits
has to map the whole block itself, and two drivers then own the same
registers. Document both blocks as syscon devices.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..5b811d0fd832 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -41,6 +41,8 @@ properties:
               - amlogic,meson8b-analog-top
               - amlogic,meson8-pmu
               - amlogic,meson8b-pmu
+              - amlogic,t7-pwrctrl
+              - amlogic,t7-sysctrl
               - apm,merlin-poweroff-mailbox
               - apm,mustang-poweroff-mailbox
               - apm,xgene-csw
-- 
2.56.1

