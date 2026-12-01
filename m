Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A96B606A335
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjeS/Yaz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8260C10FC52;
	Tue,  1 Dec 2026 20:14:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5ABE10FC98
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 20:14:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B891445197;
 Tue,  1 Dec 2026 20:14:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796156043;
 b=Brz4rauxLzGwWwX+XG0zMw5UyCWP6rt7BHFRRc1zT+kIPaEvH1+TLCPEn/mdV+TclAlB
 alMaAr33rdddY/m6BULn1kaBuDB1UbUI4G0WiAOinnwBA/z3ur9fPkn3IrxkN63hcZUas
 bAk6t7SS4QPwnJaa+wW3DclCwcRBq5Kum2W8d375qGb0YKyTUS3cJe7fiY902nVNTVDpK
 XNceK9FVIVLVyGQkUi+ZBamV7O2qYj8FdyW9MsYTv8w6S1UBB6eYJKc26S/1uG/ec2gVQ
 vO2Jv2zj2wAPps1uHpOygykSnkAmn4nxqHnDiQoRm3gNOwFxpjJJ+PHGxdVOPD8YINw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796156043;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jqGv3VpsvAgx7h8qj5kr7yAYiZ2ilt8O+8FiJhLeGF4=;
 b=WGewnwrD5RARIe6Bwl2mE9hqeC8dx0jgNuptNjGH4V8V7Hk2idl8cDOGodJMCK6B+ZW8
 QHpnoCuQDk0JyC0xueVxIe0eC0TDI2JyJrXeknb6ykRMjFX57+yzDVD/p0cdMeddBDCAo
 NIpmF8E18pEmVkQ2XaMLno1HRUFQcJtwn38j66osMn7aPck+RM3u4zpgXVHDcNkF7Vpgy
 5CU/sc1Uak+SAbIipntpn2IOxNcCMx9fAHAPKn3KWtM7j+EHOhah9hWOpHKWHTZ3Vryth
 BK0OJl7ikXPMV6ShnR3eEBXsnpP3ORP1K1MDDN+VH4WuBXAr2vdAiHgeSJSzuSvYajg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C96581F00897;
 Tue,  1 Dec 2026 20:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796156043;
 bh=jqGv3VpsvAgx7h8qj5kr7yAYiZ2ilt8O+8FiJhLeGF4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=BjeS/YazQmVmgOLduWWQ3y8p0C4MLuF0ZGnP/s8Xb3HCu+TyE/vp2bXRigsHYsJYq
 RRntMlr+FUTEIMfPjI5sk/7RiXn2GD20K2I8YmPmab0eGmBqv/1vLNyRFUqPDeRIf/
 sUeANr1NaUxgmSi/AI4MeQ1ACpMYGRuUUhABifsvLKY50GhooflJz4CWaA9IdUoGYL
 bg+GzkNuIsAfpdwopyecRHA0869M+qz675HlqWyfG8rz17njlS6nOBTC07hc+H4tfj
 Zpb5sYnFUTEnIIjKFOsgwBQfS0JxTORXVILjDnyWbYuHh9gX8QTqnIUnX33Nhtyltd
 LHR1EMhTgJvQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 09BE24F097;
 Tue,  1 Dec 2026 20:13:43 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 01 Dec 2026 21:13:00 +0100
Subject: [PATCH v6 12/13] arm64: dts: amlogic: Add HDMI TX PHY node for
 GXBB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-meson-drm-create-hdmitx-phy-v6-12-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1065;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=2BSULrr7c4it/gL8LbbgZd3giDhkXV1aBF1tNRiLY8s=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQza/Vq7ChVw28Uq/Lbxfz/Lcqd2zvzhYzV+B+81qu7+O4
 g+03Q06SlkYxLgYZMUUWfrnWp54d/noma971FNg5rAygQxh4OIUgImsZmRk2Lpris/voBmlQrFH
 spTELhfeVTr0hPv91yPeD/zM47JPdjEy3CtiufhbI/0ZW37STke9pevYLhyruaQ4a4KibVfsZ7t
 tbAA=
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the HDMI TX PHY as a child of the HHI system controller, with
the amlogic,meson-gxbb-hdmi-tx-phy compatible and reference
it from the HDMI TX node through "phys".

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
index 5c2fe9dc4f80..1e724958f4c5 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
@@ -316,6 +316,7 @@ &hdmi_tx {
 		 <&clkc CLKID_GCLK_VENCI_INT0>;
 	clock-names = "isfr", "iahb", "venci";
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
+	phys = <&sysctrl>;
 
 	assigned-clocks = <&clkc CLKID_HDMI_SEL>,
 			  <&clkc CLKID_HDMI>;
@@ -324,6 +325,8 @@ &hdmi_tx {
 };
 
 &sysctrl {
+	compatible = "amlogic,meson-gxbb-hhi-sysctrl", "simple-mfd", "syscon";
+
 	clkc: clock-controller {
 		compatible = "amlogic,gxbb-clkc";
 		#clock-cells = <1>;

-- 
2.56.1


