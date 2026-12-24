Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C87606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=3AGuKx61
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9237E10E216;
	Thu, 24 Dec 2026 13:07:03 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 041DC10E216
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 13:06:58 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4f137ad46d4so1093826f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798117616; x=1798722416; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9DA/IWCO/qlshMsJuv55GQGkuOukPTXTzJcA+6uyTgY=;
 b=3AGuKx61YiNQ6f4hy40VpP/CasIsQszIEo56B9Tfd7MqC8rW1Om6tW1HPX8hxcMQnC
 fElKskZTVrXuRWSMWGpwScGjIxYM7Xm9hEX01sAJWgHoYw90o7PlkrCF7arNARtftDpN
 zrMl8QcvQ0ZI7H/rtsHDeI2W5SDHU2xjrniD5hiiJrXRuGPDOgGVvvmt4EImNkm0rxPa
 3pXy0b9f8Dt5cfp2y9vi20jU51zgE52Rc6iXUYI7N4MrSy/js2PKRA6M6Y+9uQRs5dV3
 xfy4krCccgluzz28Oz4ka6mb0q+/MThfMrAImANmYDAkXF3S5WZyYVBzJRSHyGK0g+KQ
 nXiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798117616; x=1798722416;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9DA/IWCO/qlshMsJuv55GQGkuOukPTXTzJcA+6uyTgY=;
 b=p589Tv7PXZF0k0iFDDotMqVLUBTvmi8BefxkjbFTyHji/Qz1TRdHvvm0Q1P0FRXS8a
 /R5NICiLPxLfVS8MxUqeH0N3k/E9VusBU4dVV2xiodPk8uzpOzCLy2pM8kJzDEYqSVZm
 g2LVcWJWbwe5gC800oogAFafq2Y4mAx1fvLnYBxwJESx23eNGTfNe64KhkdSNIoSsCjb
 GjlN0i6QNYrCEGqzCRtcTVDrqZPKvBiNaE49OAiIV8LwXSmWICrO3Hs4cSOcVGGMgQzp
 /YxNmqu8w/NJ+pOcaGOKCEQTAqvqqq8iTKYvN9Fk1zU2qxIe6neB9b9pynlZkjDZK/Wi
 i3bA==
X-Forwarded-Encrypted: i=1;
 AL+hErHc9NMVWY79yrOxtBbUAprbUl3c7SiSo7HIt71fnOzDmJ4jkmQTcjk9lSJ3zoFL/OSHnbQ54POuC0A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uERiQNhkYY2fzYYP175KcvuDYW0wxVq7VoBEbA/M5IiY3+7pm+c
 wnhJ4Pux5qQkFhDcYfRjJ9yScR0zt50EYaEg9jBwYf/nwFOmRfQDP6zlgV0E4n7Ls6k=
X-Gm-Gg: AZFdTZdW8hrzCPi2HaZ0agIzKJTH0MDxSTZkqgZAAgCFsV8opu4EZ57MN30AFPuYOyw
 eYvWA+Mwju4/i6HUCDXRQ/FUsRQ/1HCoXnuFPB3YneezKk9wr48/TUVpYTkpWiicQ193Twsi/RQ
 FZJsO4L+J0lYqN0dXa4sUtqQyh2tw62ZntASvkyD7EYU83sLxUvrEhyiHc+S24BwN4/OrnvvW4q
 cDIAuKZ4NcAkYl1KJpvgovEYPQ5IBwiFLsWEWBBuVAQVP60/9arpq3qEpIhnfZBvBNjfH6+gJ6N
 EdXuhPzsbj3cW7AXDpyrBs84TxE+aJYgaZSbzlMKEkLKyCpG8uZVf1PsUzrMD+LGD+cLhnd7Z3x
 ODJjkN0Tz8sIVlNRahyudFYEDn9Gu3NN08+LxzUIslg1hqsdXImOgm8sXrun0kGvzKQAjmsMVfU
 re3EYf8ZVNlRx48eR0LAMHOSJ6TP36Gq8cdvY3GemDIEOF0uPrdBz7XojpbnLMXXZtTdAsoE8RE
 C9fsNzX8i6T/3U5FrGVoy/pB8fHnOk/LFeb9Yr9LeFA3eII0Xth5nGZf+HOOwMv9wmKbzuyevfL
 9FKptmgzmEU93QmSeP6SUnuwI+/yUPu6kkIPS7V9fQny3wHpmuujI791Mm/svFQnU4U=
X-Received: by 2002:a05:6000:4283:b0:4f1:5210:8d0a with SMTP id
 ffacd0b85a97d-4f152108ea2mr2161513f8f.2.1798117616304; 
 Thu, 24 Dec 2026 05:06:56 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.06.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 05:06:56 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 0/6] phy: rockchip: samsung-hdptx: Describe and manage the
 PHY supplies
Date: Thu, 24 Dec 2026 17:06:45 +0400
Message-Id: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTNJO9gavQphAWWUUcCmY40J4
 e5WXb7F/xsoJ2GFc7VB4peoPNYCW1cQpn69MspYDGTIW6IDpnvjjh6ncRHUHONcamzMifzALvT
 WQElj4ou8f9u2+1vzcOPw/L5g3z9rRNTCeAAAAA==
X-Change-ID: 20261224-rk3576-hdmi-supplies-30926be5ca10
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2915; i=alchark@flipper.net;
 h=from:subject:message-id; bh=G8iBAw8wb4LFGWgBymDzVhW5ZOAcn+oYV64XduN+hww=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSryWTC/4YW6UGLo7+oyJ7f2oLVl2ay79FpOcFdL+7
 Kv5HcuGjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY6l5GR4dlTHQmFyRsbH0/6a//Mc55v4A+mNRvuegm98n3z0y8yQI+Rocvtxbz
 Tix2/xSxcd8vypV7Twpe1G6P1uL13TtydNaf4CgsA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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

The HDMI/eDP TX PHY on RK3588 and RK3576 is powered from a 0.75V and a
1.8V rail, which neither the binding nor the driver know about. The rails
have only stayed on because most boards mark them as always-on, or, on the
remaining ones, because the RK806 regulator driver always reports its LDOs
as disabled, so they escape the cleanup of unused regulators.

Three boards depend on the latter: RK3576 EVB1, RK3576 EVB2 and Khadas
Edge 2L. Their 0.75V rail is not marked as always-on and has no consumer.
Once the regulator driver reads the LDO state correctly, the cleanup
switches the rail off under an active HDMI link. On RK3576 EVB1 the
display then loses its signal for good, and the system locks up once the
display gets switched off.

Describe the supplies, make the PHY driver request them, keep them enabled
for as long as the HDMI controller is bound, as its registers and DDC
depend on them too, and add them to the three affected boards.

All other RK3576 and RK3588 boards with an RK806 PMIC mark these rails as
always-on, so they are not affected.

The patches do not depend on each other at build time, and nothing changes
for boards without the new properties. The RK806 regulator fix will be
sent separately once these changes have landed.

Tested on RK3576 EVB1 on top of next-20261221 with the regulator fix
applied: the 0.75V rail stays on through the cleanup of unused regulators
and while the display is off, the EDID remains readable with the PHY
suspended, and the picture returns after hotplug and after switching the
display off and on. Unbinding and rebinding the display and PHY drivers
works too. With the supplies removed from the device tree, the same kernel
fails as described above. The RK3576 EVB2 and Khadas Edge 2L changes are
only build-tested.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Alexey Charkov (6):
      dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add supplies
      phy: rockchip: samsung-hdptx: Manage the PHY supplies
      drm/rockchip: dw_hdmi_qp: Keep the PHY initialized while bound
      arm64: dts: rockchip: Add HDMI PHY supplies to RK3576 EVB1
      arm64: dts: rockchip: Add HDMI PHY supplies to RK3576 EVB2
      arm64: dts: rockchip: Add HDMI PHY supplies to Khadas Edge 2L

 .../bindings/phy/rockchip,rk3588-hdptx-phy.yaml    | 13 ++++++
 arch/arm64/boot/dts/rockchip/rk3576-evb1-v10.dts   |  2 +
 arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts   |  2 +
 .../boot/dts/rockchip/rk3576-khadas-edge-2l.dts    |  2 +
 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c     | 21 ++++++++++
 drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c  | 47 +++++++++++++++++++++-
 6 files changed, 86 insertions(+), 1 deletion(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-rk3576-hdmi-supplies-30926be5ca10

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

