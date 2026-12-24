Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D548606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=OGeHoxiV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4A9010E655;
	Thu, 24 Dec 2026 13:07:36 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFACD10E655
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 13:07:22 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso2046220f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798117641; x=1798722441; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
 b=OGeHoxiVNCfwN4S6G8BJsdX3zpop7BlEXqcdzy9VUeVU6iNu9oGIPf9g7i3+7sN5RH
 7Dy7N4rO3jje1QJsPDrFQ/Zkemn6r+ICdUUv8sCRtscnnMwzj1EpJhKQOM5XRPK6PIim
 R5bKtlgu/5TnS0C9I0BN3G7SQfnMm7BnYREE7/ykvS7E1LESJpmA2x0TgrMmR/4edTlr
 E1C99Gpp6aOIMvx9SW0nuSpXarHS0aKCfX6eFX0Regsof15YpfwwFA/15hfkjp/LV9oG
 ORDD2zzAo4sKM9BdWxRPqGbZhIvXWSMDbxv2eE5o21kg6j3oQhE3gJdPw2xcYo5MZyB9
 hWRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798117641; x=1798722441;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DABGI8Es1p3JEmP0mtel/5uNRJN1yvvnTI0hWeGhJWQ=;
 b=wA9AYnpCfOrL1nGovm1mYs/zaF0L4E+j/nUM+zTHIjs9q3aICInlQhAthM7BMHrlSv
 AUDg48zn+5WVZadgWE7hud90WZonUtsgnXJIpKikomDBLIEle/plV2mxE5oyjXzG/waI
 WIaxxqNSaST5b4AXf4gbUuRNMqA5ag/hTYbgVcPpwVVughzpdegRtWPPzmbjpoAVzJtA
 gtDNv4gQIHrp/FhbhaKmJEHqPZqP55gsAYZvwDlTjRREVixfndOOTNIjZX9RVXRXdQhK
 1YkQTCg/WeTLsVLvFbz0uMaM1EtyZ8fH3UGRoIYCBCT0WLjfPEWIbMdwqcaAo9bTqO+1
 J7Cw==
X-Forwarded-Encrypted: i=1;
 AL+hErFshjkngiXve9eBwoIc4mi4/dzhf/+Vi6Ld2nbRF2U4fQt2llWrIKXFB32xvDYu/sbntj5VwHw3pkQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHN78LaYxtq1bDy0vc41b8d6QmbrVmyi1z4/59+h0v8Pk9kzEOi
 TJoGp3jGbef4Fb4AvarMAPZIqML0kQFWXU4JIjzS9KchSHC9yyTYe8LY6GcWeMTsee8=
X-Gm-Gg: AZFdTZcnDuWLitAMxwQz2/f49WfUBZU49AVyh0x/A39f8ZDMWIiXh8bFNk4sTmvZvsA
 K1Wpod6CSxb3fQUSGG8phFJXp0Qur5IjDq9tqhOoOQvTcR1NAakj46pdDPrE1/zfNRjcW0awVMj
 88XrjkmBM3y+KTNG1hSC1+bQDvreZt6vAaW6tDWvcDHFFuZ0ovxuL4m4yKOXNu45Ee3cRqQR2Ra
 nWp6SY9/dWt/F1q7UHJbzxbEoUoQGNdQgSQVdl43Mjou0cD0vMXeY9E1Z8r1wECv4hAmivGnqMh
 l9WP75jDzbnSMuDopRuF2UJszquIv4jfppbUg9w2kspJ8IdB4RNY0plIUSgzFEsGzGvLtCITN5Y
 +C7fZwYFMRjwaFfaJiHuwXiEze7qbLJcPrW+kpsGUkcvkHLkdXaQGM//A7fpvjsRUnjGHOu1wB7
 EcgVED1FjArhW98UibiR0Rjn0djHLoYbEaZCwXoSF6z1hjqYYuUGRi7JA1eWwTqAP4l1w20drrG
 5cuBJi0ox264PSGzEK8fQnzADnd/wI472KzRA7NVNjo5OzruEUhZLutQ1hYlMPa+073kGurnM23
 JNNO0cadfQa+JNp+J/tMTorBhmXV/uw39oP0sG32r8D0vVjmS8L2xOZoEeEOQAZZpfp/
X-Received: by 2002:a05:6000:248a:b0:4f1:3f79:2dd0 with SMTP id
 ffacd0b85a97d-4f13f792edamr9923957f8f.18.1798117641284; 
 Thu, 24 Dec 2026 05:07:21 -0800 (PST)
Received: from alchark-surface.localdomain ([5.194.92.14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm15678455f8f.7.2026.12.24.05.07.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 05:07:21 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 24 Dec 2026 17:06:51 +0400
Subject: [PATCH 6/6] arm64: dts: rockchip: Add HDMI PHY supplies to Khadas
 Edge 2L
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rk3576-hdmi-supplies-v1-6-de2670cf7eb9@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=762; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ZiVt8PM/ELqo/w4R1MMCRa8t8E9icAvDhGRzvRZx38M=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTrSrwpTYhsmLD1weX++EC2XQ1nl9Zd6RWQ9audI/5EV
 eDmQ7+1HRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEx1cxsjw6ylq/cXlS85XPkt9acIyyXlzq9VzNnGubPi94UeSXRh/M7IMHnupQX
 Tngo/PHe3QiCtKV7xwtdQkymah/9/Xnm8S/zcKyYA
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

The HDMI/eDP TX PHY on Khadas Edge 2L is powered from vdda0v75_hdmi_s0
(0.75V) and vcca_1v8_s0 (1.8V). Describe these supplies.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts b/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
index 3121a0ba7c7c..41829ccedc7d 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-khadas-edge-2l.dts
@@ -139,6 +139,8 @@ &hdmi_sound {
 };
 
 &hdptxphy {
+	avdd-0v75-supply = <&vdda0v75_hdmi_s0>;
+	vddio-1v8-supply = <&vcca_1v8_s0>;
 	status = "okay";
 };
 

-- 
2.56.1

