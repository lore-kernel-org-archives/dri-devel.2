Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CA0606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 16:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSHvCX6X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2B3510E9D5;
	Sun, 27 Dec 2026 16:14:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76B5B10E9D2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 16:14:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D8DF8605E9;
 Sun, 27 Dec 2026 16:14:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798388051;
 b=LV7bzNdHuHIutoJCO+ihyTH2UcuoKb/VXGRCvTMup7JGScdgosVMCSxZ7NNYkqwX6GN8
 kJDyB2LGNwXT4O71Ck/2q8HRWagF0b8TyPKF1eUFlXXR8dIJ2istKw5S2sp6N4FRLhusy
 zcd+Z1wz6x0pTjUIRVQm3SpuhihevNEKboD7CV8trbnRRqtajH9m4XSNJ8pRw9uuKJnnA
 fUi8a1pT/4u07ytdKQj4Vxvzx8ICRZjnqQ1kUDw5mn0/K/S0jnncE5QYHFQfTSeMX8m0K
 1pE2um9xn2ijTrIH9fFrb+/W3zO79TJgfgMTn0d5lsXIG/ChusYMwLG6hKf9TRmHykQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798388051;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=TglMg4Dwp24JwHTX7eiNZAxp3WaqUmKIQkCyg6F2Ds4=;
 b=l6KTmqhXAUYu8X2t9Hqyz8jNnfXiRIWg7but+0eb8L+TnrIthM0bmsDz3vnl3IA8ZMTa
 7lqj3y88qGactSm7W1FTkO+zOvg781knbhVfvwkavpXBkubVgpd5IK4IxKfDn0tbjtJ2w
 UR36oR90jzfd7t7EZIQNtZ9tRXpgqxILfug9aI+zgIdx2AFrYcl1VBAJwAJvr2V+tq+5I
 SN9vrpDmyQOMWWqqYU7dSnBTDlTcCgpEKpQ/sd+GCVOFaDCK1usGaWa26ISuhiyKt8U9+
 k/QfsqzV2Oz/Gvsud8z42Z6NDyEoVyjKd7PO04KN9MihA/2JWVeRAb221wNzfxKSG8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 04D451F000DC;
 Sun, 27 Dec 2026 16:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798388051;
 bh=TglMg4Dwp24JwHTX7eiNZAxp3WaqUmKIQkCyg6F2Ds4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=oSHvCX6Xsghlsw0heA4YL9GNbtt3rHGsNj55JBcCnO/t3kCGzR1aXH3fp5+kOt8w1
 cSs7A1Px2R2HAy61bXHXDWUlc6UBcZza54bA4o74NJTBHyEZGIruNxkV4N01hHPA49
 aK/ly131uMLTEyiIij21w87ROQSMXOWajH899HKBDriF88bMhe42l5ZqodNlDk25AB
 NNveooWfTu03XU1dX3MART866zjrTls8nD+McxHbnrk0q+bGCq6/gzSqClbgbkAgo4
 KP6YMdAtrkUKgkVj2B41GyDRCijCl5yac2Fz4fNFpDSdX+P1S4js0fkGv46OUGy1jH
 RUHHAfMjxIQzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 83DDD5814B;
 Sun, 27 Dec 2026 16:14:10 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Sun, 27 Dec 2026 16:14:12 +0000
Subject: [PATCH v2 3/3] arm64: dts: rockchip: add NanoPi R3S-LTS board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v2-3-5b0e8bfa7c11@danga.com>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798388049; l=2941;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=O34nBoiM8vRsVRP8UJEHDNEnX8L2hQumdSXV+Dtf4Ag=;
 b=K05zg+M0XL/fDmvYuKN+VeliZZ4W85powCAceuxaIxylKRXZiM2EF/424z1YAjesp6bFF3WIN
 547hCLeOzvlBwEgaQ8xh48SsIPlIlbDQfhl9ZFppAclDb64UYwwo6t+
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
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
Reply-To: brad@danga.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brad Fitzpatrick <brad@danga.com>

The original NanoPi R3S has no HDMI port; FriendlyELEC added one on the
LTS revision, which shares this SoC and most other hardware. Add a
board dts for the LTS carrying the HDMI output, its connector node, and
the i2s0_8ch DAI that the SoC dtsi wires to hdmi-sound. The shared
rk3566-nanopi-r3s dts stays untouched, safe for the original board.

Verified on hardware: 4K video and HDMI audio from this wiring.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
 arch/arm64/boot/dts/rockchip/Makefile              |  1 +
 .../boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts    | 66 ++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index 442d322a20cf7..716a95592ed32 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -137,6 +137,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-soquartz-model-a.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-box-demo.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-lckfb-tspi.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-lubancat-1.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-nanopi-r3s-lts.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-nanopi-r3s.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-bigtreetech-cb2-manta.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-bigtreetech-pi2.dtb
diff --git a/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts b/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts
new file mode 100644
index 0000000000000..0942c2ef82604
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts
@@ -0,0 +1,66 @@
+// SPDX-License-Identifier: (GPL-2.0-or-later OR MIT)
+/*
+ * FriendlyELEC NanoPi R3S-LTS
+ *
+ * The LTS revision carries an HDMI output that the original
+ * NanoPi R3S lacks, plus a speaker interface and a third
+ * button; only the HDMI is wired here, the rest waits on
+ * vendor confirmation of the exact pins.
+ *
+ * Copyright (c) 2026 Brad Fitzpatrick <brad@danga.com>
+ */
+
+/dts-v1/;
+#include "rk3566-nanopi-r3s.dts"
+
+/ {
+	model = "FriendlyELEC NanoPi R3S-LTS";
+	compatible = "friendlyarm,nanopi-r3s-lts", "rockchip,rk3566";
+
+	hdmi-con {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con_in: endpoint {
+				remote-endpoint = <&hdmi_out_con>;
+			};
+		};
+	};
+};
+
+&hdmi {
+	avdd-0v9-supply = <&vdda0v9_image>;
+	avdd-1v8-supply = <&vcca1v8_image>;
+	status = "okay";
+};
+
+&hdmi_in {
+	hdmi_in_vp0: endpoint {
+		remote-endpoint = <&vp0_out_hdmi>;
+	};
+};
+
+&hdmi_out {
+	hdmi_out_con: endpoint {
+		remote-endpoint = <&hdmi_con_in>;
+	};
+};
+
+
+&hdmi_sound {
+	status = "okay";
+};
+
+
+&i2s0_8ch {
+	status = "okay";
+};
+
+
+&vp0 {
+	vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
+		reg = <ROCKCHIP_VOP2_EP_HDMI0>;
+		remote-endpoint = <&hdmi_in_vp0>;
+	};
+};

-- 
2.43.0


