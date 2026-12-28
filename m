Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E432606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Par9dkDW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6209710F09D;
	Mon, 28 Dec 2026 17:30:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21FC910F078
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:29:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DC505444F6;
 Mon, 28 Dec 2026 17:29:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798478980;
 b=UjpjY+t3jWuwNYBXXwyX5vfqoY9XRn0FNXvMt6iipQQRfWck55u2LVgSxQKvdoQQAVdG
 fBcQwcQQtpHAiuIRxE6bw54STlX8kgtzpargvH0SEe+Teme6M52K+H825yUa2WEdmK/oy
 589CRfUbN+vepxAw9NvweLYc1pXCyCppOEaAyFHOLz8kOadZM7BXq5F0Xja0qJDK2GUf5
 FKchoktbptRjJOTXDno1vflP6wxeCLQj0kxiMHAZhqTF5SLT3cUxGFLGtmqyiFRFs3PXz
 uhNO0JsCvzUbeHN7HZt1U6fCvMfjyKT3pjKI8Ogl0lZFeWL4F5sxUvR0WOhXNSmqjmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798478980;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Y+A+KypFJWNMBjDjs3/0YTkzmG0DRlLi+OtBNJ9+lcM=;
 b=FtW+NmEr/2bVeJYixRupJVkDL7r1DHff0+FgOk/YydO4I9EG2HJ2q0cU8Gsh2eZtBnyY
 DTLPbbux/QntsWznYTQuVw1TEOusV8uedaK3Xn6/jSnrm2tfOaORCXiiMtyR75KWFrzuW
 9Ep7IBbT0Oou92hhBqxyPFU+deV1Zqd6TtZ7dCrZnercXxR4lQVfufA7mii5MqHfWwTJT
 +NkDAU/1huLD3TWbfXkMOLkhfUEudVBanJXmvFSiVIwsz36KpmCoFHOPWPWaN+rkGZtuy
 YG5bonjDcvNu9BIQsyFeuxY5TiUzGymCCoKyMYHo4tY1KS1k2QP2nkRXXeXgyOi41gg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CCF631F008B4;
 Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478980;
 bh=Y+A+KypFJWNMBjDjs3/0YTkzmG0DRlLi+OtBNJ9+lcM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Par9dkDWXDkduJGcaniW9gXezVP+VAhRYWInrP9wDdKxNK0Bke4D8vfg4n6jeHT7j
 tiiDhFOpg9x/LY/mcJa8E4NenbIszzymkGJ5AxjwZHCQ7YmQ+4543SS1XYym7+AVOD
 kvKNBBHbfvEc70r5G821jZlMc1C559ucxHL36BehBcGL/WiCzGUL16K5cVREG7ibB5
 OsC1doT1XPyXEO7qgPtzKzidpNIXnN61C16vlt2pIInNDLPivxLsZweErUNdXlAFa7
 nfLAAsPTK/V8/UQXnYNSgSRB5lEkLUflmzNoxmzt8yrgXnfsOOKvMulHEACLt5BN+f
 gUEd0KHyV6tgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4E1C158433;
 Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:46 +0100
Subject: [PATCH v7 09/11] arm64: dts: amlogic: Add HDMI TX PHY node for G12
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-9-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1481;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=ICtNSsVALbpDq35SIRFIeu7sdPkPoVR0hUnTwvo3kRk=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnJoQ+7QZNQZyb3ewvxHOFml7K1w7e57fuuczub05N
 v6xcDzeUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEzk3ClGhiWhB9yzTZuiM07U
 lfbd5+xLvzz729cHybyLLrwPb1L/v5Lhf/g6nl+9PAotzGvWa0/qTLK52jZhUWRHDueM+71VOad
 ncQIA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the HDMI TX PHY as a child of the HHI system controller, with
the amlogic,meson-g12a-hdmi-tx-phy compatible and reference
it from the HDMI TX node through "phys".

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 434df25f6247..f9e5185a7d13 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -210,6 +210,7 @@ hdmi_tx: hdmi-tx@0 {
 					 <&clkc CLKID_HTX_PCLK>,
 					 <&clkc CLKID_VPU_INTR>;
 				clock-names = "isfr", "iahb", "venci";
+				phys = <&hdmi_tx_phy>;
 				#address-cells = <1>;
 				#size-cells = <0>;
 				#sound-dai-cells = <0>;
@@ -1623,6 +1624,8 @@ hhi: system-controller@0 {
 					compatible = "amlogic,meson-gx-hhi-sysctrl",
 						     "simple-mfd", "syscon";
 					reg = <0 0 0 0x400>;
+					#address-cells = <1>;
+					#size-cells = <1>;
 
 					clkc: clock-controller {
 						compatible = "amlogic,g12a-clkc";
@@ -1683,6 +1686,12 @@ mipi_analog_dphy: phy {
 						#phy-cells = <0>;
 						status = "disabled";
 					};
+
+					hdmi_tx_phy: hdmi-phy@3a0 {
+						compatible = "amlogic,meson-g12a-hdmi-tx-phy";
+						reg = <0x3a0 0x1c>;
+						#phy-cells = <0>;
+					};
 				};
 			};
 

-- 
2.56.1


