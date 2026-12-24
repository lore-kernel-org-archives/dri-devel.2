Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C697606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=b71xRnGP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E03F710F261;
	Thu, 24 Dec 2026 13:07:24 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE58510F261
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 13:07:18 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so1767473f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798117637; x=1798722437; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UOrNUSTakEp1KF6V5LxLDZgcBiYkn+M/757M5VubhLs=;
 b=b71xRnGPWFUVsSgWAiQ+TGiufrUsV3cvmQ+QcWy6RkTTBFzZ1agEfzw+g8mjlzj86E
 K3GA0hc6k6f+9+P2clcqKTu12mKHs6wqTBQ/cRd+MSv/PzGY63ZAvErQ8ZyvJUWJtmFI
 sfCQlAqRRnklAf458gnj/nbkM64l//xOO9ati27tqPBQnZ80Vz7HMVsxwpaxxA0jfgTz
 4R8npYVWaN2JFgFnKHKLuKlj1S/QLHpNbjjOtzsbW/obBaSKr89uqF8HsLGjGRIWxyeZ
 JP6J0eE2EI2osQnJTHL883LMKNFfAQhz3yVgHII0kCdmTCP6c+nrd0YikeU+rbEQ9Q6M
 rO6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798117637; x=1798722437;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UOrNUSTakEp1KF6V5LxLDZgcBiYkn+M/757M5VubhLs=;
 b=GmBzagiQUPgyTx5rWyqzdGcL75cgjKe7RG6VqR27z/Ziyz6ZgVXdM0vb83a7MRiB59
 Sa/QgAG/u2oq4HWDGTU9Ge2nLCg9bDd6mr/Z6L8/tfZFxvFt6b/DuB+rG5XjQHAPNRAt
 RPSb9NaJQ6WRUOpBwsafhzpwKBsA67idow65PzLtIeTqggWbZhNHiX3GS2DqtKKBpQKl
 DOBoo0SBsTuAqCpMGVSA7tqjal0sdjeSRZq/rKadQc4y7T33Nfr1G4lBaVH3ahtOVM5p
 swLRwTywDaP+6PKSOJqOlbkBspC/fTs4JGpECt3MQ9mPUktlRmWrcpykkOw1U2AUleJ9
 CcIw==
X-Forwarded-Encrypted: i=1;
 AL+hErFGqhhedfMLOYT6rUOyTbd4k8DBBpS0apmCh8s+TskQpCKqIS3Nu+BziZAH7noLDKhGAdI0nJDwTLA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGbe7AK2hUDTFRMXRN9Kca1smo22bdD5iR2DpYelANCbGtvpJdq
 d16sb2vJpPqOCcL25VvuCrnnGTEsVVSwTYXHeUBicsLypY5F7DKZKM6yLBFxSeXq4xs=
X-Gm-Gg: AZFdTZckoOKhCz20yYDCjOi1QQlq7UnzAtS0R3wgKvgc6Ial/Dpm00R5gIUY52j+Rtb
 jsaq4Vojzt/YNBPADPJM8P5Ip2T8mwvy24Le2dxAXPPUgw0/p8opVnXLyhy6zhn1VefrQ3dC8on
 kov1q0kOgq6MA7o9Eb7J7o+d+HZxpxzD0OWARkA+gT4sfrs75T3rIYN+2D0KZHDOQIPknXIegHa
 Ma2chEudJ2st+PYuxSptlpKajar9D2YjLERvRK0R6DkS0qvYnFA9LHl3pg9VWqtWAum+h4mP5Ht
 be5ZCSnhjnMDkKSoKsL62xiJMmbhJ7kadSZ1fB/ez/zlXAL2ktaCAgSmQ7m4SEaeZmrhZFlzGH2
 u6ng6QgwHjcwl01HFxZ0diz9x1qaEg4j6mmMeoZNs+/meIZCDuyRjZ4+JRgecYDwsTarYPPvigK
 zuG6CEIIKM4mYLOIdwt00QCmcBM1ADuhvC1Czw6J0Ch5m2USs0aQOkR3Hw6qhrnMcum8n0qIsRB
 oxwEMdFGNRyzw0HJnTrBX5MHo418OXb/rKgxwmaW3pJTS36murvl4gnud1aRKxY4HFRY1DumUsf
 9EYiejVKL9fQW/0slYdj4xuvyhBaRFm6jClKOabquYY24Fri43WCGBNPFfTsMMA06HfQRuTA+D9
 sJW7cepWSHz92
X-Received: by 2002:a05:6000:4283:b0:4e9:2d8a:31ff with SMTP id
 ffacd0b85a97d-4effbcc8640mr14498160f8f.25.1798117637290; 
 Thu, 24 Dec 2026 05:07:17 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 05:07:17 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:50 +0400
Subject: [PATCH 5/6] arm64: dts: rockchip: Add HDMI PHY supplies to RK3576 EVB2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-5-de2670cf7eb9@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=729; i=alchark@flipper.net;
 h=from:subject:message-id; bh=d21QaPM3uPRoqI4HQvIXbsgxVEz2xpUmDZzxU3Z3nsY=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSryZ9KDSK0krL/Zwy5/4x/dn+Tw802IvVWKx1Smf9
 ZbkmjLDjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKY6pZ3hv/9a/s7ft3sPb3A3+aXd96/8XfhR9Tm9SseufC0XW2yQO4OR4W2PUWy
 t3dfpF5kc2I2VOxnatul7be8KsHrawJ+luPEKAwA=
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

The HDMI/eDP TX PHY on RK3576 EVB2 is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts b/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
index dfc756d5ec5e..ecd55c5d93c1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-evb2-v10.dts
@@ -398,6 +398,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1

