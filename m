Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451DA606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDARc9dV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8885610FC9D;
	Tue,  1 Dec 2026 20:14:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B574E10FC9D
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 20:14:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9D1B943BDF;
 Tue,  1 Dec 2026 20:14:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796156048;
 b=PjmbrUZNEKxJ9ZZ7mQeg5JN7B8ej2UNXwW9pB79tbCbQ6vODyu55KnivWhfNlV2J8tEH
 nXudyS1toaHttdWibrtB1Dah+U9VrQbayDY9Ru2ZnkwYczXe09FZ3sjy/DlMNk65SpLTV
 xCkbWaSOS8OEY2c1wKTR6saAD+r/01hKZ5OtwRQkLtkNGNutKXFVXtCOL7wq/pBZbqRfY
 WJsfPYkYmQMbNco52ICjr6Gwz1CyGJecmFa/HT8T71Ak/2kQI14MBKMcIAZxb6wJB8yA1
 pk5aOtntDovssvYRfcLNsonGUWvQ4KEwqa2qrkPbzqfxFKh53hDixu6KnBGmhGNXS9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796156048;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=F+x2PwLAjPrbCzk9q6z5WJDNMSnMbVNNLFVntaUjHWM=;
 b=XAZaeayTBZISYFvB4qKEi4sWauPw+Q9lkkTlrLiO80FJX6KrdDuTvmmhZg+mRhHjV5K5
 MMEaos2KsAlZ3+NquhW0PTvabtO9u4aP5qYp4kX9YUXvZWfDSdf9tueoJ2h/4ISlQW28N
 1O1wobOj98o2CyAglzFfufRVLnPNXES0fr1Ds/umSSg/k5+Ofb2lVu8nYmB0uHiGmGY3s
 JOsUx939svOvpMxSLTQAlQ7etCe4y+1lPamfwgzjEsOeqJgKvXQWh0d7ixYJMz1Z+63zG
 w3pnKikpHlEC+StOawWbKrcuuM5253Rw9QOf/TF0qbzB/u+rBQb42IJF+1DQ9DtI+3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4A8C61F0093B;
 Tue,  1 Dec 2026 20:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796156048;
 bh=F+x2PwLAjPrbCzk9q6z5WJDNMSnMbVNNLFVntaUjHWM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=hDARc9dV/Uuha1Wdxm3ZxLxmkPxdYpR8xq8j48HXFTl+2bugtJ0CIpG+lEVs1ZMLy
 fu+FgYFbeTKProFsYvfzUordBcSthYSzkYd1RxflXhwZYo8SNieaIOt70i65dSyQA6
 tMNiCl3ZHkqXI/guLkj36Lac/ll0Qsm3ArB5PqdF/CK/AfznrBp4ASBZaQNKou9UH1
 CSslku8FF1VUC14++wbZAGzBYgA8n/Muuszog6HR+4mxgvitWNm4krIuMxJgeIf1oG
 uTDa8wIXd0YeH6lm1YKuuODs05MzgFQe79wHjtQOC/GED3jVPw6BbyQEhuizo7grga
 MyY1pBjSP6yzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2D2624F09B;
 Tue,  1 Dec 2026 20:13:43 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 01 Dec 2026 21:13:01 +0100
Subject: [PATCH v6 13/13] arm64: dts: amlogic: Add HDMI TX PHY node for GXL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-meson-drm-create-hdmitx-phy-v6-13-5ccdf57a6cf5@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1057;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=TFGa5SxijoxB38z9y5Y4YuneIBTuAGuYveGpcUNGzi8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQza/Vn7QL+34GWeUj3v6+75/0pFbsmGNzTa5CSpiM54/a
 FKMaQ/oKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACYybRnD/6gEyX6ZE/Gi6w2W
 F79Y3jH1tvOmvGPrxTZ0mSv3lk1StmL4zWJWM6Pp/cmYzKpNp9fcauCsClndseSTdI7SqY6rpVY
 PWQE=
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
the amlogic,meson-gxl-hdmi-tx-phy compatible and reference
it from the HDMI TX node through "phys".

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..bff4fed29c53 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -328,6 +328,7 @@ &hdmi_tx {
 		 <&clkc CLKID_GCLK_VENCI_INT0>;
 	clock-names = "isfr", "iahb", "venci";
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
+	phys = <&sysctrl>;
 
 	assigned-clocks = <&clkc CLKID_HDMI_SEL>,
 			  <&clkc CLKID_HDMI>;
@@ -336,6 +337,8 @@ &hdmi_tx {
 };
 
 &sysctrl {
+	compatible = "amlogic,meson-gxl-hhi-sysctrl", "simple-mfd", "syscon";
+
 	clkc: clock-controller {
 		compatible = "amlogic,gxl-clkc";
 		#clock-cells = <1>;

-- 
2.56.1


