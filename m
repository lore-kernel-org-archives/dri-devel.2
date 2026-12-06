Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C29606A332
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZEvnvfN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46A1110E928;
	Sun,  6 Dec 2026 11:17:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C60F610E031
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:17:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9042541853;
 Sun,  6 Dec 2026 11:17:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796555837;
 b=QV1mt4n6gzarVzS2zKgO/fqKtCG7jde3i0zUYyjzzz7PfnXeZIM8/CtDoJzL+wBzoptE
 erikUfXoxBGEGRGS/ZqalF0SqFygU+Gei5bPw7Kz1X4jVuXfhLwIpaRJszGtzLVc9A0yp
 0BZYz0tst9pICdgB7X0UtlNDc/bihpzvU+UBnzKnwkezYDcMIyAnxDzXgzdBxm1kkkXco
 BcxgHZDWO1FieRf/UCzQiLzwPxN/FXfelcBbzdIvCb0vo/LWXvCurkS0ectK71lyBB2VA
 ieFvQkM5fJkXUkIxjRygKoLDh07bb38PorXhgxqPMuvyNK3AmjjIR/6G3iZ4M4l620w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796555837;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=W+nW8JSSE/KiALuFe2AScsd83TTRKbl1YpegFWaLhFA=;
 b=jHfnHF+y3OrPpk/71eAw7fYG/sshaaj/1WfjGpiSzE9YBZ12pyMyXoTJkNVBFUeawDg6
 Gcp+Ju4mQb7e3zVH3NFuzo2wKuhgrLiTW9NsDxyfZlu3HqGn2lb6t2a2NK8pIN7zXteZe
 wf34ipmaoaQ3umCzpNvJlYr8qvcyuF6/CFdlTZvpauuLfVS3jhD4Tw8+xDIRoNIQepqMa
 VcFhimdUnpHZmKID/z6PtTD7vZjdUKtGIF7Fkb8XO8jOqMejHlDzeLL0cJbI3QhKaehRo
 RSBr7B9Bi+8eOU0ZbzADX41byXB8fZ+jI2iR4KlRzNBsbePSJtMu8GD/RDZ8K2khIMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D62FC1F00A10;
 Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796555837;
 bh=W+nW8JSSE/KiALuFe2AScsd83TTRKbl1YpegFWaLhFA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=PZEvnvfNbmfrtmgJF+l7vnL0/NfiwO7YvMkfStfCECevFv0XoYoxgIKnklIe4SVUJ
 kOYVhAglmOe5TypCRlGAxANO0GoBLamsoKO6w69EY3twnm2oL8ZbXMZ5DFk118x3dJ
 eA+ojlarnaUzZ7tDg+Jw8A3gHzlI9F1joKYBbz6l9+ybq0VD1wErHoK55Fn7YVOiHN
 /X1gCZMrBNkSGEHB8p8qW6dlp++he/JBFhKjExiZT6MU3lhENr0KA/2LnZmLm4WJoK
 I5OGD+Qf8vFTmCjvXlTaAIp4XWRLFO2P1NxWgBK7n2aK1woVWZh30IFe0g1IOaAfRY
 Nou3BHa69T0qw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5E5C350744;
 Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay
 <devnull+thesnowfield.sakurapi.org@kernel.org>
Date: Sun, 06 Dec 2026 19:17:12 +0800
Subject: [PATCH 3/3] arm64: dts: rockchip: Add VOP and LCDC pinctrl to RK3308
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-b4-rk3308-vop-v1-3-f686c327e0e7@sakurapi.org>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
In-Reply-To: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
To: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: Yuanpai Zhang <ssp97@sakurapi.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3750;
 i=thesnowfield@sakurapi.org; h=from:subject:message-id;
 bh=Z5dX/e8HQHEJItTeFEhDHVjpAd4S+pfQN1pXfdVG4qw=;
 b=owEBbQKS/ZANAwAKAf0QWRfOSKdCAcsmYgBrFUQ5TGvBmHxuQa75voZjBEznzMn09F3o/sAtB
 ULZnqV6Q4aJAjMEAAEKAB0WIQTMQFercuRbcSOsU3v9EFkXzkinQgUCaxVEOQAKCRD9EFkXzkin
 QjSlD/0ed3tSK2p0hHyLtZg8SQI00GwTtP82q6kKG1v189JuhZbtrJS3QBq800WV+h+7TWkBMBY
 QKdG6wLOqHaaXhGnut+rrb+vhlStQ3ImxAIvJ+vVtQFp+FVB3L1JqRhswdIjdndcqwaBCCo3Mqi
 Am3r5Kntk2Ch3ZFWm7XKXEV2ro3U/8IqDGrJVRmcX8EpvV0HUEkVyAJkVY+CasCgI0HMW+aya0Y
 aSZUx/I+4rxe6CvT5szwG5Q4RXHD857/W3Wue7YqOKetYzxUJj2RywWSMEMlNDEkKITY35T7fT4
 Nx4nAdn3nF5K5+VNB5glWhRYgPPBDKP7MU/MY9007WGWfCZfb5OZDggcbKrh4LP3///pEH6B740
 OA3M2zkn/YKcDKYmoC6/wc7OCvra23a2SEmR3F5ZJeC576D0v5aA0LE9SdPrBWOmHXKwMatGztW
 u5tB4+ovFkji2vaP50AGY4N/PeYD018eDR8/DOh4goMtVy3IFJMhHo6ZQ4hae2k9nIx603NnE/a
 OSCPXvdI8lBsiv30J575jdibOAD4iEU0j0m+uw7aXQuVUt7ny6tkUPY0wzswPg7f4EsQXQsPJpM
 JUdE1cSYxeZ9qwku2mvMuJY6s3pAWgkuAr6L8uVjt+B6QT8y8bYYaDG8RiT6Bj2qRTR+Z2PJzwc
 gTPiiUgAhMRhFbg==
X-Developer-Key: i=thesnowfield@sakurapi.org; a=openpgp;
 fpr=CC4057AB72E45B7123AC537BFD105917CE48A742
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/default with
 auth_id=1762
X-Original-From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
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
Reply-To: thesnowfield@sakurapi.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Add the display-subsystem, VOP controller, and LCDC RGB pinmux
configurations to the RK3308 SoC device tree.

Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
---
 arch/arm64/boot/dts/rockchip/rk3308.dtsi | 102 +++++++++++++++++++++++++++++++
 1 file changed, 102 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3308.dtsi b/arch/arm64/boot/dts/rockchip/rk3308.dtsi
index 31c25de2d..f4607f86b 100644
--- a/arch/arm64/boot/dts/rockchip/rk3308.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3308.dtsi
@@ -142,6 +142,12 @@
 		interrupt-affinity = <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>;
 	};
 
+	display_subsystem: display-subsystem {
+		compatible = "rockchip,display-subsystem";
+		ports = <&vop_out>;
+		status = "disabled";
+	};
+
 	mac_clkin: external-mac-clock {
 		compatible = "fixed-clock";
 		clock-frequency = <50000000>;
@@ -607,6 +613,20 @@
 		#dma-cells = <1>;
 	};
 
+	vop: vop@ff2e0000 {
+		compatible = "rockchip,rk3308-vop";
+		reg = <0x0 0xff2e0000 0x0 0x200>;
+		interrupts = <GIC_SPI 46 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&cru ACLK_VOP>, <&cru DCLK_VOP>, <&cru HCLK_VOP>;
+		clock-names = "aclk_vop", "dclk_vop", "hclk_vop";
+		resets = <&cru SRST_VOP_A>, <&cru SRST_VOP_H>, <&cru SRST_VOP_D>;
+		reset-names = "axi", "ahb", "dclk";
+		status = "disabled";
+
+		vop_out: port {
+		};
+	};
+
 	/*
 	 * - can be clock producer or consumer
 	 * - up to 8 capture channels and 2 playback channels
@@ -1448,6 +1468,88 @@
 			};
 		};
 
+		lcdc {
+			lcdc_ctl: lcdc-ctl {
+				rockchip,pins =
+					/* dclk */
+					<1 RK_PA0 1 &pcfg_pull_none_12ma>,
+					/* hsync */
+					<1 RK_PA1 1 &pcfg_pull_none>,
+					/* vsync */
+					<1 RK_PA2 1 &pcfg_pull_none>,
+					/* den */
+					<1 RK_PA3 1 &pcfg_pull_none>,
+					/* d0 */
+					<1 RK_PA4 1 &pcfg_pull_none>,
+					/* d1 */
+					<1 RK_PA5 1 &pcfg_pull_none>,
+					/* d2 */
+					<1 RK_PA6 1 &pcfg_pull_none>,
+					/* d3 */
+					<1 RK_PA7 1 &pcfg_pull_none>,
+					/* d4 */
+					<1 RK_PB0 1 &pcfg_pull_none>,
+					/* d5 */
+					<1 RK_PB1 1 &pcfg_pull_none>,
+					/* d6 */
+					<1 RK_PB2 1 &pcfg_pull_none>,
+					/* d7 */
+					<1 RK_PB3 1 &pcfg_pull_none>,
+					/* d8 */
+					<1 RK_PB4 1 &pcfg_pull_none>,
+					/* d9 */
+					<1 RK_PB5 1 &pcfg_pull_none>,
+					/* d10 */
+					<1 RK_PB6 1 &pcfg_pull_none>,
+					/* d11 */
+					<1 RK_PB7 1 &pcfg_pull_none>,
+					/* d12 */
+					<1 RK_PC0 1 &pcfg_pull_none>,
+					/* d13 */
+					<1 RK_PC1 1 &pcfg_pull_none>,
+					/* d14 */
+					<1 RK_PC2 1 &pcfg_pull_none>,
+					/* d15 */
+					<1 RK_PC3 1 &pcfg_pull_none>,
+					/* d16 */
+					<1 RK_PC4 1 &pcfg_pull_none>,
+					/* d17 */
+					<1 RK_PC5 1 &pcfg_pull_none>;
+			};
+
+			lcdc_rgb888_m0: lcdc-rgb888-m0 {
+				rockchip,pins =
+					/* d18 */
+					<1 RK_PC6 6 &pcfg_pull_none>,
+					/* d19 */
+					<1 RK_PC7 6 &pcfg_pull_none>,
+					/* d20 */
+					<2 RK_PB1 3 &pcfg_pull_none>,
+					/* d21 */
+					<2 RK_PB2 3 &pcfg_pull_none>,
+					/* d22 */
+					<2 RK_PB7 3 &pcfg_pull_none>,
+					/* d23 */
+					<2 RK_PC0 3 &pcfg_pull_none>;
+			};
+
+			lcdc_rgb888_m1: lcdc-rgb888-m1 {
+				rockchip,pins =
+					/* d18 */
+					<3 RK_PA6 3 &pcfg_pull_none>,
+					/* d19 */
+					<3 RK_PA7 3 &pcfg_pull_none>,
+					/* d20 */
+					<3 RK_PB0 3 &pcfg_pull_none>,
+					/* d21 */
+					<3 RK_PB1 3 &pcfg_pull_none>,
+					/* d22 */
+					<3 RK_PB2 4 &pcfg_pull_none>,
+					/* d23 */
+					<3 RK_PB3 4 &pcfg_pull_none>;
+			};
+		};
+
 		pdm_m0 {
 			pdm_m0_clk: pdm-m0-clk {
 				rockchip,pins =

-- 
2.47.3


