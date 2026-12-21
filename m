Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F84606A6B5
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuuQ0HNk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CB1310F962;
	Mon, 21 Dec 2026 17:54:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B18B10ED53
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:54:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DD92D45A91;
 Mon, 21 Dec 2026 17:54:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797875646;
 b=3GbqoDVD+b0HKReLx2A8ff8SKblssEFAVORmCcBRlfmSvkNGetwHHhADjppViKOQsP+j
 UFDcO0Qbv/9/J3EB5ff7QR2+yiu4UNoE3F/vghNFB6/wGrXl4Wg8hk8PxirlYVC3rHac/
 ehIB5pBk8J2+d07+68kiTT9vW5M1CaeaT+puPDhQwL64KxXaccDUDaIDyd12a9tgY9Kib
 Xdcaahvse6ohRo+XFjpVVMUIud0/MoJv24xJAxRZ3up4ipFtg29zbWDhOR7PWFN7Liyii
 PSY/q+i23qcu9+NZ+VgW2mjhqVo4gh57Ie29duEdOc3d6Km55iCPIja2tb+HJRDMAMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797875646;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=mSkzZEI/KAuZ3WkOtJZwPYSm9Btba0wPQcVrzyvcbC4=;
 b=vfH1o9b3V4m/npquEuzy5AFS+ERWxHfZh9FB3haEoDvZZXZ5gdaTDiIstja9vy0rG2EX
 Idf9EYJztUYZtU2wynEgcNNnjRmSUYZLivp8c7qKkuetU3A1TyE/8LTWoq8oWKFQc1IxJ
 4y2zhUEqDibj3jX0o6RWOEYqTBoaY7xE9/Vv6R5e3EezlrqjL8jMiAKqESaMxFqUpjUJr
 dKKCQDsoEjvbjTKWO6Tqtq7qrNaSPtonvk7WvBDKTVhLCLLZaSe1kC0809DvCyAgwmDQy
 M73AvX4Icwj1QcsVZDDVZGbpvHYpSv0uXHJWDQpOIBXuQmrxZgmItGcQvhFdUz3gZKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 281391F00AFC;
 Mon, 21 Dec 2026 17:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875646;
 bh=mSkzZEI/KAuZ3WkOtJZwPYSm9Btba0wPQcVrzyvcbC4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=SuuQ0HNkA2Un/+ntp0XZUeFYOrzr06338jSSVuDxBBIFdlEANl109/BrZZ/t1WM8v
 nkz9dvdMgdhCVPXFFU/HcpVqLLeVUDNBZhuUM/lCvyppbDdQH0/wFfuPIHmbsNAX37
 pFtHxLfzupvRrgn1shy+LPYYdUBYOK+WogWDAvQOCyFOxeWxdM6sRdRMxyyKCrDKMM
 g+rrcEOYsxiokkQ9Xtga9byBDWTs6gg1V4fjSuw0WBnvvQpOgXsDO3hqghxytYWEUZ
 jXND/vJosqJeZ/se4Pal4DHTOZ9Wfbtze5jYJRhH/oVhcB5FQh3UicQem43WlG3Viz
 ucxYPfRjMHbBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A08D6563E5;
 Mon, 21 Dec 2026 17:54:05 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 00:54:07 +0700
Subject: [PATCH v2 4/4] ARM: tegra: roth: Add simple-framebuffer node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-lg-lh500wx1-panel-v2-4-6d3c57df97a5@gmail.com>
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797875643; l=2052;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=H0RBDdH1u/15wjFLP2OWvp5+NrIghK0/vUEjG4lNfzM=;
 b=AnaTZscBLAtqyY4fnDUK70/3N88r8V54dRL9k84f1CDMB1T7fZarXO8+hRVCzfzD91He38+h3
 8s/gBKE138ZAL8b2f49okG3OjOe2TqF/j0bN7NzlqDbmeybjNvexaJ9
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

Describe the bootloader-initialized 720x1280 a8r8g8b8 framebuffer at
0xace23000 with a matching no-map reserved-memory region, along with
its display clocks, power domain, and panel supplies so simpledrm can
keep the display active until tegra-drm takes over.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm/boot/dts/nvidia/tegra114-roth.dts | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
index dcae5bc66911..12ae1a658d42 100644
--- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
+++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
@@ -9,11 +9,33 @@ / {
 	compatible = "nvidia,roth", "nvidia,tegra114";
 
 	chosen {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges;
+
 		/* SHIELD's bootloader's arguments need to be overridden */
 		bootargs = "console=ttyS0,115200n8 console=tty1 gpt fbcon=rotate:1";
 		/* SHIELD's bootloader will place initrd at this address */
 		linux,initrd-start = <0x82000000>;
 		linux,initrd-end = <0x82800000>;
+
+		framebuffer@ace23000 {
+			compatible = "simple-framebuffer";
+			reg = <0xace23000 0x713400>;
+			memory-region = <&framebuffer_reserved>;
+			width = <720>;
+			height = <1280>;
+			stride = <(720 * 4)>;
+			format = "a8r8g8b8";
+			clocks = <&tegra_car TEGRA114_CLK_DISP1>,
+				 <&tegra_car TEGRA114_CLK_DSIA>,
+				 <&tegra_car TEGRA114_CLK_DSIALP>,
+				 <&tegra_car TEGRA114_CLK_PLL_D_OUT0>;
+			power-domains = <&pd_core>;
+			vcc-supply = <&vdd_lcd>;
+			vdd-supply = <&vdd_2v8_display>;
+			display = <&dsia>;
+		};
 	};
 
 	aliases {
@@ -33,6 +55,17 @@ memory@80000000 {
 		reg = <0x80000000 0x79600000>;
 	};
 
+	reserved-memory {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges;
+
+		framebuffer_reserved: framebuffer@ace23000 {
+			reg = <0xace23000 0x713400>;
+			no-map;
+		};
+	};
+
 	host1x@50000000 {
 		dsi@54300000 {
 			status = "okay";

-- 
2.56.1


