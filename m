Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80ABA606A684
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEnCOmFj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D934A10FCAC;
	Tue,  1 Dec 2026 20:14:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CE6E10FC9D
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 20:14:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4E1634472C;
 Tue,  1 Dec 2026 20:14:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796156043;
 b=WnVJJVCrVuw2EaOB3n1zdrNwzk/4PXKGMI+AmRKSwpg1fYiUFo3dUg/0MeRx7KmnM7PW
 dZdT6EO/W8KGrGv5HtXSiYhcytqSVIj2/LcfppJGKgzJ5m3yJ8kHeBycFolBJyJiIE7/U
 sGYz9N90w3vXJl7H+T/rMpdseAoeAe+m91x3r8EE1pcRH79kICc6X+aUwUjqa61GoPx2r
 V1FwaVTftYtcnTPO2MQGY1TPAqabsVlOSSl2VMBx8iKfX13PIrwZ08gd9Lg1NVKZ/9xrz
 iiB9LW9QO9yzaSz2xJ1vhu9m8uBWwIsS1V2gO+0CMi+chTTkOk8JOYprY07050u16Pw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796156043;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=BBPO6NprSgmT7WHKWoDrThaSemU+Swyckc8WYa/FLOQ=;
 b=oil64wvgIXXdTQiFQT0MgkttFluu2o+p0ab83JTQB3PwbUhMGFKA7EBHkWiCHIq0eRFy
 7KzvPiYNI5fwOIcHRS8DfBVRM2lc+uKq1k6hgROjWo2/dNAuxI3uMg8eu5kJsRgwkYEbc
 Z9o8qQMKwTiAKmj7dmcKdpKF0zWvs82Lhgc1W8eb8AKTY3boHZ95XXeMry3jNfwRjpf9t
 d89FkAKrF6sOY33FTQ1olybDU9hr5L1JQ2dXyTqDNZSWo7gB/886ISjanaIgE5u7vLzsi
 dYQgEnd07CYJR2AI8w+KfRU5X5xfAaWGo8V+2ZPyCVZrvwcESlPrjnGkyoH3bJ2VVlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8169E1F00936;
 Tue,  1 Dec 2026 20:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796156043;
 bh=BBPO6NprSgmT7WHKWoDrThaSemU+Swyckc8WYa/FLOQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=hEnCOmFjCLAhJPhK9yLZDmsI7C/4KCOsxvm13zuGLWdlUpA3F3C4IzkkNta7JHTFo
 5tSlQnGO5XriFKyKGVMI5MaS39EnDe4qPMbI6/dlK8XDvomWpDcEPAB/cFEIEwUt6U
 JPskT9gUC78AF4VIaIPC1UVS0k7+8HdF+bIFgr+DqKjImgYARdu4oH6Hj+VXHdcBro
 ODBkTaxbLeKA9nZFDXXhFsAzxWv8ZT5Ss14cWIjasK8Cm2LypLcpwfEB5VZ1En/Vb6
 nQBgpJJf3OSkalZq0wYIrYxa1yaEbjivy/ZWARbKJumjRAwzImBXQcTwPsxJaGyRRe
 S/B/1c81rw6VA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B717F4F08F;
 Tue,  1 Dec 2026 20:13:42 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 01 Dec 2026 21:12:58 +0100
Subject: [PATCH v6 10/13] arm64: dts: amlogic: g12: Use the HHI system
 controller as HDMI PHY provider
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-meson-drm-create-hdmitx-phy-v6-10-5ccdf57a6cf5@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1448;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=xgv3lpoSqzXFBc36tV+9jKtLZCfyV+4UXDr/otS1q4Q=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQza/Vub/c3wWIYz7Q+/Lbq5ps7wwRS32skBPwIEZ0XcXH
 1t5fWtzRykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCRfZGMDF+q4nw/ay9YeVWC
 NcletzCQj1/H9JeEuLHT0Z/u9fu25zEy9M2z71o8Sd5Dly/te7Ps4XarmfzN0y2mb11rpThv26k
 YDgA=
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

Describe the HDMI TX PHY as an auxiliary device, and reference it from
the HDMI TX node through "phys".

Switch the HHI system controller to the SoC-specific
"amlogic,meson-g12a-hhi-sysctrl" compatible, which selects the G12A PHY
variant, add "#phy-cells" and reference the controller from the HDMI TX
node through "phys".

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 3135566df880..f73087f5c8ac 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -210,6 +210,7 @@ hdmi_tx: hdmi-tx@0 {
 					 <&clkc CLKID_HTX_PCLK>,
 					 <&clkc CLKID_VPU_INTR>;
 				clock-names = "isfr", "iahb", "venci";
+				phys = <&hhi>;
 				#address-cells = <1>;
 				#size-cells = <0>;
 				#sound-dai-cells = <0>;
@@ -1620,9 +1621,10 @@ hiu: bus@3c000 {
 				ranges = <0x0 0x0 0x0 0x3c000 0x0 0x1400>;
 
 				hhi: system-controller@0 {
-					compatible = "amlogic,meson-gx-hhi-sysctrl",
+					compatible = "amlogic,meson-g12a-hhi-sysctrl",
 						     "simple-mfd", "syscon";
 					reg = <0 0 0 0x400>;
+					#phy-cells = <0>;
 
 					clkc: clock-controller {
 						compatible = "amlogic,g12a-clkc";

-- 
2.56.1


