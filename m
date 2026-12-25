Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B94606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 07:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaOXpJOG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43BDE10E341;
	Fri, 25 Dec 2026 07:15:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF89710E2B8
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 07:15:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4B84660D09;
 Fri, 25 Dec 2026 07:15:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798182905;
 b=0lZIe5fVWlc1wQcp/wqqqNGtdIzM9H4KIdFsQTaytLVt1AU/ae8Y9LqpLJF8oyYxrUWG
 7WF4LakcQYcW/iBj4KdUykrt5wq28Ojn89kjTBlz8dH2QTZ+vrfwPExksPXqY2F8sKoR0
 +9V2pJ6lPpLurpqFkjs4aq76+Ldg28Hj5/O5tQg/qsnj1X2GFWKeT5L3h+4vh3BTQVBPi
 R0FYvpgglFvhjZU8SOCfcqpr+XfbNYBTQ0iaGuyi/Ld+UDNATHT3IExJL4qpCV5LnsmIg
 rdgRFSJMyfSZeSdxMS8kXfBNuIa92GrRHha2W17TQXpCnLsF9hA522GTh6clVV+Ww9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798182905;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=vjPDDY7IfzBJ/qBHmlF9DKWaJqyLdV9WmAai6hf/jKU=;
 b=fsb/HQ9ba8S90N2cI93I2ptlyuotrdqDVxOKEcJxQS2x0qQsu6o3m28dTsLs5MWZqOAl
 /4CaVq6Xcx30euOvJsU3YAN+w6o+6osbGRT9S3UgUnHbs7nrvu+GybflLtpOHRxvAo8oG
 5msdl/P8MuhSoUU2h61dtDmTtGs7/feTvacmSOZ9omhsyWfwOAetJ1UhoYVEizRhGEDAi
 qDVdz+4xHlSchV1p9Vmr7SLCTx61G6Twu2X7QKz+ymhxpdmlou1sTeL0pHK1svomxiDEz
 pUC7WZ/gMx8ZUkXwZFAUTnrTDdg1nOaCkRXv7wB353vcFIU0N2MQRYzRMiaZu7atd7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 58E111F000DC;
 Fri, 25 Dec 2026 07:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798182905;
 bh=vjPDDY7IfzBJ/qBHmlF9DKWaJqyLdV9WmAai6hf/jKU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=YaOXpJOGw8ooN2G3+33ZEG7xA2/6eks+nkBdY3xY4XjuUaZstRpA7achK+rGKKbcM
 fCyLw3jM93O8OOZkLL0RFDOVCgIkxwnxUnfGV95zo87EmYFXI/T2UdppSNd3I7Zh7H
 X23N2ddXeDmsmNBSm2S1ILLRUzFXQlGe0kvo2uvKZ79ZLfX46fWR/gVteJyS0CtHZ0
 K/6AumL+UMarap8Eozr8xjbT6glNG/3ewONkyTRRO1IvHSGHlmJx+PJ8WSX+EOnF9R
 6kwWoX3++unLx/ekQ8TiW4mCd2XjefW20txwzLYg3RZJTWDSScekRntB+QlChbc65m
 Mk6K2fyKj1RrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D82615789F;
 Fri, 25 Dec 2026 07:15:03 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 14:15:03 +0700
Subject: [PATCH v3 3/4] ARM: tegra: roth: Add panel reset GPIO and power
 supplies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-lg-lh500wx1-panel-v3-3-bba2e4f7432e@gmail.com>
References: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
In-Reply-To: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798182901; l=1424;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=7bPD/e2H7Nx6Gf+sD2fYS3aJMXcbkjhjtw2QGjV9pzE=;
 b=FJyEhdNbCCzLWYQKawRTuveNe6saDL5O01ugWeqYoqw3npMrEuCHASmwNTCwTTKuuJffodL+2
 mZFvNFCaszNCCglUYVaac+G1BhWa4YAqL/ajrhJsPHNM7YR9wULpwiG
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: azkali.limited@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

Update the LG LH500WX1-SD03 panel node for the dedicated driver: describe
the PH3 reset line from the NVIDIA downstream board file, hook up both
vcc (1.8 V) and vdd (2.8 V) supplies, and drop regulator-always-on from
vdd-2v8-display so it powers down with the panel.

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm/boot/dts/nvidia/tegra114-roth.dts | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
index f48d5c37e848..dcae5bc66911 100644
--- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
+++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
@@ -43,8 +43,11 @@ panel@0 {
 				compatible = "lg,lh500wx1-sd03";
 				reg = <0>;
 
-				power-supply = <&vdd_lcd>;
+				vcc-supply = <&vdd_lcd>;
+				vdd-supply = <&vdd_2v8_display>;
+
 				backlight = <&backlight>;
+				reset-gpios = <&gpio TEGRA_GPIO(H, 3) GPIO_ACTIVE_LOW>;
 			};
 		};
 	};
@@ -876,12 +879,10 @@ smps10_out2 {
 						regulator-boot-on;
 					};
 
-					ldo2 {
+					vdd_2v8_display: ldo2 {
 						regulator-name = "vdd-2v8-display";
 						regulator-min-microvolt = <2800000>;
 						regulator-max-microvolt = <2800000>;
-						regulator-always-on;
-						regulator-boot-on;
 					};
 
 					vdd_1v2_ap: ldo3 {

-- 
2.56.1


