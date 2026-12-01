Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D284F606A32A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQZoEfuL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A3E810F733;
	Tue,  1 Dec 2026 10:07:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BC8B10F730
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:07:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 53BD145344;
 Tue,  1 Dec 2026 10:07:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796119643;
 b=E34ZaZZRwBYrVz+uG0CcL8eWu4QCwsOuFpjZxXxEXj0hlW0L8Ax4gXHzz0Hx3jQYK/Ap
 c08QOA3v2YHlI7NfqhovUfnIygcDQ1yyzi93Qc20adH+xKsKIKEk8/uzCFkAW326iMAkV
 a8B+mByM7BwhyCg7Ul073dHuIbgtxfnGMWbajE7pVy8qliD0X1j6LuLxgcjb8N/0FAxH9
 kDl11JmmA8G10fF0fuw4lGMU+IlNNUPmYQZZO2OGSho+KunbtmDayEQL5G9CxTCsqiQG1
 V6opLAMnyQn2jJGUPcoM8/X4LEkmNXIoq+qf09ixqqx0fOijx344ymxhitd/9fnTqLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796119643;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=x9RqgEfunhwxnFQzTsfcSBkhz6PyChZbCdz+vaXM3b0=;
 b=OcywyTFleTRNMqXcldnrPtPPzcBxfQ7A25GhCqaGyBEebWqj2bpgzr2pWg82eY/rSCQR
 pZZb08EMspHWRvihRyuneNtnNxiIdeEY8CnZcNhM6NlFfpFJLBq8RTdZSPWP+hRsmgnZI
 EYMsZAQvDLQhq/38TbKQU2qStD/kyv8a62ywC6yas3943QvW8qdlmI7GWKl5YDSZdnCeJ
 gd6N5+nKHFYQJ74LhrI88fGnpJo4ZkVvHyQ+7CS6GdGdQzmo2wUKlof3sDC9Q33otdQYI
 3IMoOqYlkPEnaCkEIUJp7klyBAPsgK6G0B64pejqR9LfGOSOYourQQqPMuN8AAQtegA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 74AC71F0092F;
 Tue,  1 Dec 2026 10:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796119643;
 bh=x9RqgEfunhwxnFQzTsfcSBkhz6PyChZbCdz+vaXM3b0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=VQZoEfuLrHzuX/YCdQND37kGsNgwyFaHOiNvsnbEVLDj0c2Kwlas/YfBj2ReJ5DuR
 Ng0/aTPZZy5W7JeRiInWC2+L90l+0zpw5Vfny0/HNKFTnzuadD6WwSjpwt3nz+ETVQ
 3aG9575N1Yf7bt8GAUi2E6WkLPIy/oagmFYxZQX5I2FfZ22PVE+yYubd9eSM5wAzVT
 R1MGjZD2QpYuxqFJX0+uz2AOfLXJz1x9SUOM/py7dc48cw46GAY3BnAhWCHr8E5RMI
 w7DO7DwxjpOrUV7EUfu8gUcDSuMcYP8bxX9ZUGkn4KK1BXYKbOmj0jCi2ZWWdPdibM
 vKzROHvoVbxWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2F94E4ECF2;
 Tue,  1 Dec 2026 10:07:02 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 01 Dec 2026 11:07:06 +0100
Subject: [PATCH v5 9/9] arm64: dts: qcom: sdm845-google-crosshatch: Add
 display panel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-crosshatch-panel-v5-9-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
To: Dzmitry Sankouski <dsankouski@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Petr Vorel <petr.vorel@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2405; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=l8QBTJ8ref1Msq0JKQzugHzcJFNk74/gHb4UTuaLL9s=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDpxDGAE+U0/0MoVY/VBjNM3S8GGojuqM4FCzH
 zy16GrOpHGJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaw6cQwAKCRBgAj/E00kg
 cnaUEACxDzPjR33vPWVDn42ZP3FWAdu6ClDCTSPHlZN3kml6k6+msNzMVGyZawZRze+l2JNSJRn
 N9UtQ6fc+OrBBt5x0jAuBOT3/EpUa4fA9YdSecz0+owLgGEZpTUKtsGwDDXLSWRU70ReZz2YdwM
 cz15WsYfbQV/TSV1HEW87viHOXsidr5lCOW9afDXZ//f5B5seuBe3MWenDxJ4ADOvnz1/8BnoeA
 geVPfFbgpgwyZyfqsL/iJPQZc1PXGX9MJEw+9jzpPq6cTVeiSLX8fTul2O+nzFNrfYnF8ttutIQ
 Tl9IqG9q1Ym7BaKjV8lOZC/bDRuDnj+A5dBBHPL3D/p2ZcyA1bl/7epo7GiA8ASoGhSNL2m4KKD
 kmp9XbZHKOxEK88LuzgGKVSUvDkw9humlSVmb+3ruHpWUxU1JpV/5zfAJvhwgN21liC/IfDfPHl
 6MBWJvj+rlsheVnVaanE/Q5feqDw1uC80y15vA6ngYzU2oQ1DX1+5XKpdbR7JYMWF7fCgjRg9vB
 aRdWfCyljz/VhGeUjmpvW05xazNZ4R68UUnXr3oIPRvYvhH6kL6LM6eWMB8BsFAv2N4B3cwqIDf
 lp/Fw8oYnF4ehZxGHJf/onwCi8DhKyoIK6VueyW8yv08v8xAMauJAzu5D/h5fnwNjU0oROauBuX
 KIQr+jCMRtKy7xQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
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
Reply-To: david@ixit.cz
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Heidelberg <david@ixit.cz>

Wire up the Samsung AMB630QY01 AMOLED panel on the Pixel 3 XL and drop
the MDSS/DISPCC disables that kept simple-framebuffer alive.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Petr Vorel <petr.vorel@gmail.com>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../boot/dts/qcom/sdm845-google-crosshatch.dts     | 60 +++++++++++++++++++---
 1 file changed, 52 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
index 2a81ca1d00b1b..3b788757b7303 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
@@ -10,27 +10,71 @@ / {
 };
 
 &battery {
 	charge-full-design-microamp-hours = <3480000>;
 	voltage-min-design-microvolt = <3600000>;
 	voltage-max-design-microvolt = <4400000>;
 };
 
-&dispcc {
-	/* Disable for now so simple-framebuffer continues working */
-	status = "disabled";
-};
-
 &framebuffer0 {
 	width = <1440>;
 	height = <2960>;
 	stride = <(1440 * 4)>;
 };
 
-&mdss {
-	/* Disable for now so simple-framebuffer continues working */
-	status = "disabled";
+&ibb {
+	regulator-min-microvolt = <4600000>;
+	regulator-max-microvolt = <6000000>;
+	regulator-over-current-protection;
+	regulator-pull-down;
+	regulator-soft-start;
+};
+
+&lab {
+	regulator-min-microvolt = <4600000>;
+	regulator-max-microvolt = <6000000>;
+	regulator-soft-start;
+	regulator-pull-down;
+};
+
+&mdss_dsi0 {
+	vdda-supply = <&vdda_mipi_dsi0_1p2>;
+
+	status = "okay";
+
+	panel@0 {
+		compatible = "samsung,s6e3ha8-amb630qy01";
+		reg = <0>;
+
+		vdd3-supply = <&vreg_l14a_1p8>;
+		vci-supply = <&vreg_l28a_3p0>;
+		vddpos-supply = <&lab>;
+		vddneg-supply = <&ibb>;
+
+		reset-gpios = <&tlmm 6 GPIO_ACTIVE_LOW>;
+
+		pinctrl-0 = <&panel_default>;
+		pinctrl-names = "default";
+
+		port {
+			panel_in: endpoint {
+				remote-endpoint = <&mdss_dsi0_out>;
+			};
+		};
+	};
+};
+
+&mdss_dsi0_out {
+	data-lanes = <0 1 2 3>;
+	remote-endpoint = <&panel_in>;
+	qcom,te-source = "mdp_vsync_e";
+};
+
+&mdss_dsi0_phy {
+	vdds-supply = <&vdda_mipi_dsi0_pll>;
+
+	status = "okay";
 };
 
 &wifi {
 	qcom,calibration-variant = "Google_crosshatch";
 };

-- 
2.55.0


