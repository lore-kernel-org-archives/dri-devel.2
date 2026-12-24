Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC16606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=ccnpxxV4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8C4D10F010;
	Thu, 24 Dec 2026 13:07:12 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 177DF10E655
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 13:07:02 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso24972405e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798117620; x=1798722420; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Shrsb6ttcAlgZtZK0VBAnvj/jFVDKrn8g8fAYSfeHr4=;
 b=ccnpxxV44+odSjAetOcAnFYdpPxlwu9AIVqHkj19q9X4iJgQVsgyWXvP6xW5PoRf0A
 bnvUBhkWsANWeC/tggQJKq055DYhYweyWTHQ5lNZxysQp962vuBBbnXMAx7RjKQlJFGH
 JQdJMD9TOY5RcDY6AgG1c4m5PuanbgqiUfI56nEdK20SRQhshH77mVOPexAxSQT4k71z
 lAhVl3snHmDGcfZUUWyHmm+hEIVliGIGj5EjK2MxVdCGJlFc0snUpjhQ9ADAvU+A1p+N
 gemQsEAaUx/5EOEiYiFYaof7FDc11c/Z7ovYL3/4r83HFbpTeo6CUnuC5olh/MyHYIZS
 0WAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798117620; x=1798722420;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Shrsb6ttcAlgZtZK0VBAnvj/jFVDKrn8g8fAYSfeHr4=;
 b=YXpcqBwiXV5Bzk6jK+U9wJRMoeUmHM9XW+a7NNQCdeUS+uEmJ3wAt3VWE93oM0+ixH
 bTgIbQ3oIRkUHtn/dcjE6Uu1KYmnhy6yUyrcN8017u7Kiuzl2qApsUBaPFP+A61d6+J6
 IzfXUHDm/GfZFcvE7IqWdTlAvTeP6GO+WDa4V0HWNrLYWUM+ES8r849S18i7XnRIoFin
 jB9Lp8sCaMmW/ErRMsuy6YCEjsglvXkAKeY4w82lClfxqKJgiaQz3SFGD71oQI/KkVD1
 ClGu16Y47RX7ihTyti61JaVXHhzqQN3h+CfnNlfJFfQrE2d9ZPBfTi/IDZ3eqAmHzNKg
 Yg4w==
X-Forwarded-Encrypted: i=1;
 AL+hErGiGKVqxgx4N3CbgGsLj0BAkqfegXDCghq4KXQZPQWpZVsg2t7y36poJwbaZ1zaYLRy3592YzCvX8k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE2KHPVS5Lz6vvsfxrDzt3X5RLkO0Qkece+bi6I7LRI6zCGgi2I
 3pL5+GroNlOtU1WH6tRPuIIeUYcyEVXV+ho48cPupWQopTZt6vz48LgLjrwhYQb4tPk=
X-Gm-Gg: AZFdTZffEgwcVNL0ZsmMn1SbispGTlkVkdltSVZ5uKLm8Y/63IYF8qYr0ea2m/tsvYq
 i3a0cjAuBY9zZu+eJo7ibg1PKY0/4+7A8YW7UW+77PQ5opwt5zSIVodTfvKoznr1VN1IPCJP+Dh
 z3yxk72vxPCRtrNg3PLOoYaAlNysfb58ivndb0tJQmNusQKdciDLHwhmK/5+6PDoy4PNccf1ggQ
 NVNUEq+viM+isSEYxCYTosWeOhRNjbSs8QK37fAEDoogUlbZ21n33QhURh5k88nXZCL9tINqxum
 CintjkYfSWY2Vn0/WpmVBk4KXt9dN1ITFBhnIR8BGPRuhEu+6rCN6n6RrF1jMr8gAM5HxLfDw0R
 8T5mIKNygHGp9IzIUhQbWz3Xdnp7c+jA+ZQZ7chPsVRJBkV8sQYEICB5hVNGGVleTQBHw1VcpEy
 DsFOEkR2qNmPUCikQ03X7HSDGtq8BYd1BcJXb+j4jJVxlqvtu4jX+Ll7xuhOVqk+xjzC9t5CUNN
 spYmTxzTdwRp+Uyle0lz+WtV9V8VndWbTZvQhJDncNXOMas5Ago+r4G6ewRVIspXqzVT/AzGeQQ
 ZDK/FFgPe8r1ZVpEm0JWhtMVU/VTqosbH+1TRuit7xfmeDg87sJrzdDLcxdRLxhyRlw=
X-Received: by 2002:a05:600c:a114:b0:4bd:97b4:bf3c with SMTP id
 5b1f17b1804b1-4bdcce21d0dmr157789905e9.1.1798117620423; 
 Thu, 24 Dec 2026 05:07:00 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.06.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 05:07:00 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:46 +0400
Subject: [PATCH 1/6] dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add supplies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1827; i=alchark@flipper.net;
 h=from:subject:message-id; bh=PRtOLUds8f+0KMTfQkSnEGkmgdszyI1pUUxCTRzZ1HI=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrxm5/a/8OHDcf0Upe7jTNkd52qiX3DwCwbt3s4ks
 PGt8PPejoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY68yXDX/EtSS/Zv+6NEKj4oB6jKlfZEJostajtwYaMHoZXJk/UzRn+cGxTEjT
 gic/m8DezXvPrfYdVWKyGG4/qd9WlXqJtZ4w4AQ==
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

The HDMI/eDP TX PHY on RK3588 and RK3576 has two supply domains: a 0.75V
one feeding its digital and analog parts, and a 1.8V one feeding its
common and I/O parts. Boards typically power them from switchable PMIC
regulators, so they can be controlled at runtime.

Describe both supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 .../devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml  | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
index 7a307f45cdec..70233e923d1d 100644
--- a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
@@ -46,6 +46,17 @@ properties:
     minItems: 4
     maxItems: 7
 
+  avdd-0v75-supply:
+    description:
+      Supply for the 0.75V digital and analog power pins of the PHY, i.e.
+      VDD_0V75 and AVDD_0V75 on RK3588, AVDDD0V75 and AVDDC0V75 on RK3576.
+
+  vddio-1v8-supply:
+    description:
+      Supply for the 1.8V common and I/O power pins of the PHY, i.e.
+      VDD_CMN_1V8 and VDD_IO_1V8 on RK3588, AVDDCMN1V8 and AVDDIO1V8 on
+      RK3576.
+
   rockchip,grf:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: Some PHY related data is accessed through GRF regs.
@@ -115,6 +126,8 @@ examples:
                  <&cru SRST_HDPTX0_LANE>, <&cru SRST_HDPTX0_ROPLL>,
                  <&cru SRST_HDPTX0_LCPLL>;
         reset-names = "phy", "apb", "init", "cmn", "lane", "ropll", "lcpll";
+        avdd-0v75-supply = <&avdd_0v75_s0>;
+        vddio-1v8-supply = <&avcc_1v8_s0>;
         rockchip,grf = <&hdptxphy_grf>;
       };
     };

-- 
2.56.1

