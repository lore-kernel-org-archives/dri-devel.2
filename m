Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42BC606A6A9
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=pwhqJ3eC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 370CB11389B;
	Fri, 18 Dec 2026 16:39:58 +0000 (UTC)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com
 [209.85.218.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68AE411389A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:39:52 +0000 (UTC)
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c5588e01920so155248566b.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797611990; x=1798216790; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
 b=pwhqJ3eCv7I+meYXgSGjkwwZ3Bpr+R56dxNBygaiAuTwH0y1ylgmtAiX2+3nVU4BdN
 NxZTRPvsTJ9s4MUUn6aFbnuj6cHLkNWBSVNydDQ9lP7wrr/A5QJ74SLtMPC/dn8N58sc
 CdqXqNKwuirgDClIZnlWCASur3NoFWvYfWzLwVPooK4OmhlfF9F74YCudZOdgDuAhNRn
 bLUw5oOpNTXw9wulMALWgLgeOTi7r21SQxzzPCjXk7K6Iv9ocIGXoIZrFw3huNEIiJZp
 vkf90vokXPiocvNl3Ies3PDhl4V3fp84Xcl+40dMpqAgFxYllxmeSjyhFqPx6kkZgxLC
 FNbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611990; x=1798216790;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
 b=gYQk7YHVz/bI5NuK43OSRssWUcaurBz3RbA7yZEHzHbJDvta3UfkujxFBR4zcPQAVG
 Ga+K6I3KmtAXvhPGhIKULkN5pUOCKm/9fF23faMo1SmQzBPvsR0QJpn14LBt3bCi9wPg
 3IlMUUjVMzxY1UVXk8gWl+IutHXeh9eKv8Ghuny2jxFVULfTH6HqkGG1YSiTLeeH6Jlt
 wKK7acvJ9WeqVse5i+ywTZMlP4dRpkfU0oXXL0EmW/1e1AOMV0edhrsSh+OC1G08v/k4
 lrlMYxr+07pYZe2pW10sQaTPcTtpQYTtIKDgzzsfzN4zy6b/g/523UOZ4dpR9hNdNWBl
 GqXg==
X-Forwarded-Encrypted: i=1;
 AL+hErF/kjpvINurk46sSezb3SPRHciaHQQfo5ppKy1STYK9UfDN0E6guo1CIuM+CxEQzkFAiGSRh4ivTF8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGLXzADxQqgEv9V3F9hBfLZ+P5ISxIXZLBzcPJqHsppDNkeh7jg
 3wobLRpqAYCBKG7BNesU0XMQ432OFHatGluU3Z4C9Poc6tuWQBgHRaLVH2efw/B/2z8=
X-Gm-Gg: AZFdTZdwG/p2qIjtuw1CXZM54DNoEhPFCjkhfDQfV5486t69Ouuh0yTkYM4kldegnmB
 B2PaXA4kMm+dRe+86e4m8SooKDu1eAfN0IFMpQl+3YzYU5t7IdRZonAII9JwoyT8Ox+iq1Evzxb
 BnkLKttTtqj0mggC6Nj2L8rL0ST3G4pxpAneJZLraF4n+YqSwj5d40f38FL1abNjN2AT2WYwjC3
 otHnVmSB7EBEAJvIuk5Eu6oKACiv0iaB0Mkmt2FQYiyE20o4Xz9Zj+iDtBzlJCnbcIk3sVYjwYH
 jk4uGDm79DIF48TA4F374xq4MaYJ8Nw1aD99zAAwdXIvYbFbm4TQE6nku0l1tvRygVuVR9arMUw
 HxqsMITRoR5HvDDBpWBHgsDq8HpR+OeOdumyS41KnD+5MXflbOgi9jeXTj60L7cOxm8MW6Vsz/V
 qU+P6iIQlp2DXcX0nRJJGKUH08EmPbS1He8TYaArOYl5IyPO93iWgtoNJ6Hx1f7gfYQ76toTxjd
 pKpAs4WL3jlMlckegjQaiM/3Kcs8NIn5qVaXYGb3FRV4IjPeUDRlWCr7cxVoF3pYjL0V1FUqXBs
 zZmNbtCMw9q9fDg1ncjbeF601Q04oFb3pY7++YxNkPSsKFU2i5MSDSr9wjxYiJ7/qRpy4p+HN6m
 c7kUeUqDsVGC1UyYp+agR7fFbkdDD7BYhuruUvLKc0BUqkjbCxA==
X-Received: by 2002:a17:907:d2a:b0:c51:34ae:dd7 with SMTP id
 a640c23a62f3a-c599146fe93mr40043066b.17.1797611990483; 
 Fri, 18 Dec 2026 08:39:50 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:39:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH 0/8] Pixelworks PX8618 bridge support
Date: Fri, 18 Dec 2026 17:39:38 +0100
Message-Id: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2N2wqDMBBEfyXscwNJKKn1V4oPJq7tFow2GyUg/
 nvj5Wk4cGZmBcZIyFCLFSIuxDSGAvomwH/a8EZJXWEwylhtdCWnXNkS1nWovO2f6v6AIk8Re8r
 H0Ks5mWf3RZ/29mVE/M3lIZ0auJZR+nEYKNUiYE7yerHQbNsf/kFmVpsAAAA=
X-Change-ID: 20261218-px8618-6bde0c6f9047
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=2289;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vqnFWe8rEtYn56oRK2W82PIneWf8jDAbdA7djRA7uEs=;
 b=Cy1u6s3psKEV6R5KssR70PvooPNpuEDNw/Sbgso+7s9J4lOF+zcEUonFO/M86J6tUJvBg/3JY
 Vb0RnLZS+jECLjeltR9tmjCYvriNQBXGdn1ZuKwKcccGwZhptA67WDU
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

The Pixelworks PX8618 IC sits between the SoC and the display panel. It
can support lots of functionality for various kinds of 'display
enhancements' and can be controlled via a one-wire protocol (via the
'wakeup' GPIO) and via I2C for different functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Worth mentioning, the bindings rightfully define it as a i2c device, but
the current driver doesn't use any of the i2c functionality and is
of type i2c_driver. Comments around this are welcome what I should do!

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  10 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 101 ++++++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 102 ++++++++++++-
 arch/arm64/configs/defconfig                       |   1 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 163 +++++++++++++++++++++
 10 files changed, 504 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

