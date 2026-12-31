Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D474E606A6AE
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=3zW6dLKp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3616810F27C;
	Thu, 31 Dec 2026 08:14:14 +0000 (UTC)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com
 [209.85.208.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1DE010E012
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:14:07 +0000 (UTC)
Received: by mail-ed1-f41.google.com with SMTP id
 4fb4d7f45d1cf-6d27e65e629so12523031a12.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1798704846; x=1799309646; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
 b=3zW6dLKp8TcY7O+rPiNVvkaHvsZTs7rJTCO9f1qXCVOxWnfqAX9vwR0i6INK22bSlN
 OkqTY1tXLW49UgljuTmCK7Vf86rrOWiWhUIcEMhPMYeC6DNdmpjqOhbgoyicFmyEjaVx
 7pl9EAMa7HV1i5RMquUbxf0CIfehs0vMrwiaP9v593hF2erm6DtqGRJzOnqLBIX/CA91
 wMk0waUtDBE1QveE/9qVC1D3jFgIMjb62in69JjSWZkDeDgHTRJ4bIlM7/mHyUHktAvm
 Drib6s24bIsp6YpuioA6DZ3G05ksX1PIgq3RVrXAR8yW7q1YA1x0IvXz4Cmq8CkcgqQK
 jRkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798704846; x=1799309646;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
 b=r+LMVqyDfTd7CCIUmaXADNmF8mE9mCGon2rVa6hkJPChqMAv8hxoRRxggyDSKaOtWz
 VfyUo/JMim6wmwD8RHcCOOIWnmOtSqVDY6y2WOWVwErzZh+Vk1qT5cKpTYZiHcBW5hzX
 6WSQBosp/TqUqAVjWnC15vgSeVv1/ag4pTe5HJX58wncSbqxZIOcDrOQ+csE0tJ6cjsn
 e69wFJDFn8nqzgmU35x6I6EKjcoVPoM0ScnAS67ceU+fIa37G6TfjvA4+SEbEVru28/d
 v5k2txGK0bsQBA0LJ0s85+Cis/XA3OLlVq7DkyXPHPDu2TNE80hHeTOoB+SceWcPc3f9
 oerw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZue6z+cKs0hUgXpfUmnqHHCSDZYqtyRC9m2okYNfoKvzzycXPwmz8pHeMaQaeJfiCYVS+f7vO6Rc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH4vcxA6hDI7rwYQjSCTP9GE5UCWzmjAfmff/vo/lqB+Iq8AxTC
 njwxEavw3nqF4/I5x5WkxN3Uy58TSRMwsatMRbuwUhJI/zHPGXrKvXnVrcMngmelar8=
X-Gm-Gg: AZFdTZepHUuCIyfeXKDRGlsDqBY4A3OpZPJV234a6IiMne9Up7z40GCicBevJklbSLk
 d8O0mWQzbFLatee5FRY+YrXXagtErislb3/GM4IszVGmmi+nyOUeiOE3lXOcMXoraEScFJE1vsD
 4p9wIWSWrloAHMPH7dHEYI0dxd7T4cUEj7LYelNz6JVrkYP+w2tU4iA3xfRtVJnijgw1OoWIknD
 Zb9h0IuQN/H0r3vHMiH1MagskMY2jCXnM50cUFb4DuX/RrTAO5zUZNpCEqh/6O9XcFaW13J/yKW
 wmJ1hk1lPckvhbGxLTXBfbEgH693/zHAJTF2AaYO8TG93kxNFtePnAF8hFrEzF7R3tBP7gOStjE
 u/6u9OX0K7l0MTGjO0rIlkUW/yrDjrA3lRaj5Duiimwefrq4rJQ1UWjzhpXZbjkAtyOhFFy24ib
 ozuuJQQfsjGuri+sy8n+bEKWdQeGpSRKeCSbg3D1fw2vk5+4w+5CFlYlYEfDKtL9zgIOMoU2XJX
 U0GyFTfpjO3AFF0E2XoCDlZ/AFm6TgR6kdZGGWSb577e/bwHKTk5kVlS2PrYnqLdfXMvyDapZnw
 tHY8l66bGb4drLQfx+2KPGifIh7WWuhsH1hMWjStc8iMv7I4wewi8WktU9h6f7QkAjaD6JdBfNM
 VO+cdagLPNYBmxvloxv/E8ekh5+A/WU7RAxp7G26wcuXEAR6Wzxbtwg6mNSYmuuP2T5f7KsrmyW
 Apcif/lqtvZxPQDf/B
X-Received: by 2002:a05:6402:2343:b0:6d0:e305:8582 with SMTP id
 4fb4d7f45d1cf-6d2ffabc00fmr13821922a12.12.1798704846122; 
 Thu, 31 Dec 2026 00:14:06 -0800 (PST)
Received: from [192.168.178.182]
 (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl.
 [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 00:14:05 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v3 0/8] Pixelworks PX8618 bridge support
Date: Thu, 31 Dec 2026 09:13:58 +0100
Message-Id: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OyQ6CMBRFf4V0bU0HKcPK/zAuaHlITaTYlgZD+
 HfLEGNYvdzknnPfhBxYDQ6VyYQsBO206WLgpwSptuoegHUdM2KECcpojvsxF/EIWQNRoinIJUO
 x3Fto9LiKbvctu0E+QfmF3hsW3kNc8FsNycoBVub10r5MOhg93lcEWhStdt7Yz/paoCtx/CJQT
 DAokYoCKi6pujaVtn1rOjhH8aoJ7A9l7IeyiKYyJymrScZ5cUTnef4C6qE5hR4BAAA=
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3236;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TVZYQlRvWqbWgFPXnilZXMQ5RCCcdPM2i9dm1CcB+JU=;
 b=0AV8OOl7Wzu8RXAJw5OUxuEnZNQf5nAKVWapFNnblvYTNkRzm2LbBU0ksWibYrmP7yb/eX9lY
 QhRNecGzh6qCwTbQiFa/TPWuuQtglcgenxcpq8AdZzhGFIZw3rk1m3v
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Changes in v3:
- Use drm_bridge_add() instead of devm_drm_bridge_add() to avoid double
  drm_bridge_remove() (Sashiko)
- Pick up tags
- Link to v2: https://patch.msgid.link/20261222-px8618-v2-0-5b8052d07339@fairphone.com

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
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 104 +++++++++-
 arch/arm64/configs/defconfig                       |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 229 +++++++++++++++++++++
 10 files changed, 577 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

