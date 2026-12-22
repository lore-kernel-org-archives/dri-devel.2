Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86BF606A697
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=NbdZXnfP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1771F10FB24;
	Tue, 22 Dec 2026 14:32:31 +0000 (UTC)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com
 [209.85.218.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6143610E58A
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:32:24 +0000 (UTC)
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c59a1620ef2so147462566b.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
 b=NbdZXnfPmmvwPIC4LeMGYHU0H1c80idXWtVparq2SjZa0mr6LSqMs2YgjS1Cc1KC6b
 YtKs7pNRwK8OtanwZskOcb/heu3R0THCISFb2SjzSWq2cAZXBTrrbr7PcqDd08rvpn8W
 g6EapIDvI+FxzHRC3zDoIMbFblb8lNIA7+Dp3HzziG+DDXdqXpvNbQrLIG26k8PgR/kg
 5xUaxWa5D+d8DbMdQRLuQfBa6tpTxqkBMAjD+wczlp9/6l3ss8jVWelNzSbbufcnCKUs
 +VAYW3FRVz++21rzZBG0lWdEMf4noyn6sZh6CyaIlHIIh+dcidjolZbMKp6WqxOjlLoz
 qQXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949943; x=1798554743;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
 b=NdjE5tuAvDsLCXhcImJ21w5y4SJRs73gorXl7BUGH8Kt6s8QPRQQ110onxZZZdarx1
 fC5Y2slSfCHH8ezCOSsN+CXnaMf1nS8LwkMLDruy+JJkp81p2C0xo5NuTOc354bZKMM8
 nS/HzZNczsJX3vf4Ft1UMFYpvrc885UsK1Ty+GSYmP198Iu6kwALt6lkCDIzRlR553PW
 iDpDRdZ+xw8HgWBjiqNDZAhSQB/Mrs2E+IQwn+OnMj8oyvsFJiOQsMAmFmrfPQx0mRg6
 S3gNsOME4qJDVkghQKRwh1KdEXYMwlusSGGkm1Doy2mcNWkC6ML2hi9fn+5UbceKMz8M
 8GeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHRR3UQ8P8XXNQsyRrT/kmUvlrnTenJ7r3HO31hj0ijBkRqd7otzStawokKyfLWUJcG4gIu8h+DdxI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGYKHm7u/Yi8buBgLLpNEwBQYNZ1X1571yPl9L4o969UoneMPaS
 8Xx4ZaaQchs0maG9cq6XwP/Wn1HjoKkKadTAg+SoIHihSOS5Xt/vTUeH1qz4ImSWSJc=
X-Gm-Gg: AZFdTZfE8yk22J8nNGl8bfnCDPgYvEUpi0Gy/xHyyu0dsdA1ihqHESoGQB/5pbGRAxu
 2H2O5JHe7r91Y3gKESON4j8m4jLeSWUC2jq4iHrlxKMwx/u1hkK84h74auDYsJ47AFwQsSL3R6c
 ECgtGeQjuzJhEh8XRHeeXDvOpIH+BZFZYUo+UyWFWGb/+wE942CceQ9I1ZbYrgyAHwaFOVDqRp/
 /6F0UUTxCvXyo0tTUfJI05Moc/ZH3VTJHymEqBPWEa8BGRxyyd9pofOSGnvJrlt99PF5uUV1OlF
 aim5N5BBDOx1x8FuGrcBG/gGzPQGVfcuhaZ2wasgfgUxdwQyfoqIvIQgPh7hW5l/upxtGFO5hGm
 XY96OefoZaBVtg8sBWS/IWfRTiRlW+3iMlvrVSzElmdzre2dE8vf48uy8IIuzIHMryr4ccrmM3y
 L5uoALHAADDugHHe02GW3A6MLQaK1iFAPgMwYbi9clUW8tX75MecZowTfgQM2f9Ifa5jwd6lcdN
 0PrIVWp1dOgfy3iL7b/Vb9a7wngXQDCoEPORPsrdH3cBcCyF3o2QnodcM7WjRBn7PqCxehQHuHs
 vitZbnl2wPL2xU3yWMCyxUmdRRoeH1RY6rpbo/KGXNhEStWd4pOXPIeKAULyg15pIzFk2LLjB1B
 dgtZijd/h7mS1unZz9tLiBMa1Qr9l
X-Received: by 2002:a17:906:7305:b0:c56:76f2:efe5 with SMTP id
 a640c23a62f3a-c59ea7c064dmr169980866b.8.1797949942682; 
 Tue, 22 Dec 2026 06:32:22 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:32:22 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v2 0/8] Pixelworks PX8618 bridge support
Date: Tue, 22 Dec 2026 15:32:15 +0100
Message-Id: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OSw6DIBRFt2LeuDRAW6qOuo/GAeCz0kSwgMbGu
 PfiZ9TRzUnub4aA3mCAMpvB42iCcTYBP2WgW2lfSEydGDjlgnGWk37KRRKhaqRaNAW93iGZe4+
 NmbaiZ7VzGNQbdVzTh8PjZ0gLcbeBkgGJdl1nYplZnCI5VgSsFa0J0fnvdm1kW+L/xcgIJajFT
 RQoL4rpRyON71tn8ZyKoVqW5QfIV11H4wAAAA==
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3009;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=yzfPphWQzfA7XrudnysHHhOZFk69M5zrRrcUtfnMy80=;
 b=xHd7RFYGW+kXW9KAWlBgJT0/D+bh2sNnymHmM5OT0jdxScS/7UHJs2vKMF5RKe4HA+kgNnFR7
 1URlgOPqVzUDuFQME/EupxezxLbEdc4WKIMecM9eKkOssEN5s9k0sT2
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
Changes in v2:
- Move clkdiv clock-names to dts (caused dtb validation fail for boards
  where clkdiv stayed disabled) (sashiko)
- Remove | from description field in dt-bindings (Krzysztof)
- Track enabled state in driver, handle failures in pre_enable (sashiko)
- Handle readx_poll_timeout errors better (sashiko)
- Add bridge-supply handles to simple-framebuffer so framebuffer stays
  alive (sashiko)
- Plenty drm_bridge_enter/drm_bridge_exit/devm_*_action resource
  handling, following Luca Ceresoli's ti-sn65dsi83 changes (sashiko)
- Also enable SPMI_PMIC_CLKDIV in defconfig (sashiko)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com

---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge and SPMI CLKDIV

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  12 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 +++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 104 +++++++++-
 arch/arm64/configs/defconfig                       |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 227 +++++++++++++++++++++
 10 files changed, 575 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

