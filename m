Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B738D606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8lCEwg2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64CF410EE3B;
	Wed, 30 Dec 2026 19:51:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37B9A10EE50
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:51:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9C07C61A06;
 Wed, 30 Dec 2026 19:51:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798660282;
 b=YO+FGvpHkb1RiPy0RQ7unrgAUR95ROi8MaBJjgpY3V5SoBHA0sdG7XqncBIq1Om6ZpUJ
 xce4z3p07txvgaLsYmBCDJAo14/t+fxxOXg0YjLL8EEMPykTQ7xqNkWTiABjDawDtiIGP
 jMsu7Bzcoru6xMqrdpz2iKqdUdoO0kvVONyNXg2OHGoX7R8+ngKrKlPALWiGadrnFgZAR
 2Bk6KqpLpf3qucZWrHNFdbD4sQD5VJTAiT5JIZw/F+OdYrm/SgnOAepamF49SQNsMWTxS
 XgFpPR8/CIVHsX/KEuEaeUvIxivx6tNMdvnnu7So5fABhWPMFJLsg8PBhMIL1KgVA8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798660282;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=vnezw7CwXm6jVEpX4tnbQuevKtqoKpUjvNuRVCEdgzM=;
 b=SBaPtSWL1wHUkoO3PTLzujOL/4lKGfgNHsISzrbbNQnKexMaimh64j0W7oV5De/wCwEg
 CQn99RnjrUkxXuT6VGFWbeEBoxm5mkTzE+bFQpFXxogcr6qtNwCWiiYqQkIONRTBONKlK
 ksYpdmuUNSOT5TStUHYxiNZufZo9qf5wxdvLammI//J8tnfMfmKEYb6/dnFQvMXwzb/lW
 LFQpsXIQtnFqEQQMCtIR7OQZ8Nbd5LXX5JbeYk8rgMLJXxoOqLmHx+1nx+7ft9+Hszvdf
 6c4N0m/7ICdF93Nazre6GsELZ0MO08DOSPbpijcdm23eAAe3GyeHMi86bXYdRVMsdoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7F4621F000E8;
 Wed, 30 Dec 2026 19:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798660282;
 bh=vnezw7CwXm6jVEpX4tnbQuevKtqoKpUjvNuRVCEdgzM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=K8lCEwg2lNev67O5zYBC8v7ZS/F9QyyKxmdMgIvWpGFWoZc0PE3tIBFJYsBULKn7e
 0AeI4zCnIaOtJX6UW/J1kt133WBdEF892qKGWOqd2gJrMTsWQ0OsOkM7p3HLGWrO2k
 lxQvkc3Llhbm2JJQcst0ttyDjVBCFLJGtWc8KOLFCKqIh26peeBA9Ig6ruoIOfD7fc
 BB9V0JFVZWGRpWslHtOoyu7059veLAmMdo1BP9AkPeeck7h6kdaDoI2zUjXJBY+dEL
 govjK8ToCMD0CQmEFwnlmeisdKRiv4n3ojB6/cfGvX4n0xVelLnnUKI6lMjTmlhe9z
 zjxr+ZhvkqBmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 099AA58C52;
 Wed, 30 Dec 2026 19:51:21 +0000 (UTC)
From: Vladlen Grachev via B4 Relay <devnull+webholt.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 19:50:20 +0000
Subject: [PATCH 4/4] arm64: dts: qcom: msm8996-oneplus3t: Add the S6E3FA3
 panel variant
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-op3t-panel-v1-4-86800fa5ea80@gmail.com>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
In-Reply-To: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
To: Vladlen Grachev <webholt@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798660279; l=3086;
 i=webholt@gmail.com; s=20261029; h=from:subject:message-id;
 bh=i4SFZXnXA1COO81XF7gT/6bFIc1JDMlJS6ShUa6ktNQ=;
 b=ouT/aBNo94xQBj7WLSl9OtqpgTcE18ruazbceCC3oCbXCfKA43vYE964luIfpECKG2ychTfSU
 TPjby1lppN9B2ESjgNUzoMTN9ZWatxjpg4DXUDt+vwqeaXmC4I4aQeT
X-Developer-Key: i=webholt@gmail.com; a=ed25519;
 pk=8kq937AiLEx3pRQ9J+BUXm28cQqT4RyMTPY5dyb04kc=
X-Endpoint-Received: by B4 Relay for webholt@gmail.com/20261029 with
 auth_id=1356
X-Original-From: Vladlen Grachev <webholt@gmail.com>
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
Reply-To: webholt@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vladlen Grachev <webholt@gmail.com>

Some OnePlus 3T units have the Samsung S6E3FA3 panel instead of the
S6E3FA5, so they need a different panel compatible. Split the 3T dts
into a dtsi and a dts for each panel.

Signed-off-by: Vladlen Grachev <webholt@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                          |  3 ++-
 arch/arm64/boot/dts/qcom/msm8996-oneplus3t-s6e3fa3.dts     | 14 ++++++++++++++
 arch/arm64/boot/dts/qcom/msm8996-oneplus3t-s6e3fa5.dts     | 14 ++++++++++++++
 .../qcom/{msm8996-oneplus3t.dts => msm8996-oneplus3t.dtsi} |  4 ----
 4 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..b725041ac1d3 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -189,7 +189,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8994-sony-xperia-kitakami-sumire.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8994-sony-xperia-kitakami-suzuran.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8996-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8996-oneplus3.dtb
-dtb-$(CONFIG_ARCH_QCOM)	+= msm8996-oneplus3t.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= msm8996-oneplus3t-s6e3fa3.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= msm8996-oneplus3t-s6e3fa5.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8996-sony-xperia-tone-dora.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8996-sony-xperia-tone-kagura.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8996-sony-xperia-tone-keyaki.dtb
diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus3t-s6e3fa3.dts b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t-s6e3fa3.dts
new file mode 100644
index 000000000000..d1e7f0dc62a1
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t-s6e3fa3.dts
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * OnePlus 3T with the Samsung S6E3FA3 panel.
+ */
+
+#include "msm8996-oneplus3t.dtsi"
+
+/ {
+	model = "OnePlus 3T (S6E3FA3)";
+};
+
+&panel {
+	compatible = "samsung,s6e3fa3";
+};
diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus3t-s6e3fa5.dts b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t-s6e3fa5.dts
new file mode 100644
index 000000000000..b284efa0cc1e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t-s6e3fa5.dts
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * OnePlus 3T with the Samsung S6E3FA5 panel.
+ */
+
+#include "msm8996-oneplus3t.dtsi"
+
+/ {
+	model = "OnePlus 3T (S6E3FA5)";
+};
+
+&panel {
+	compatible = "samsung,s6e3fa5";
+};
diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dtsi
similarity index 95%
rename from arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
rename to arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dtsi
index ab47d95467db..1d7b27c5aff6 100644
--- a/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dtsi
@@ -40,10 +40,6 @@ &mss_pil {
 	status = "okay";
 };
 
-&panel {
-	compatible = "samsung,s6e3fa5";
-};
-
 &slpi_pil {
 	firmware-name = "qcom/msm8996/oneplus3t/slpi.mbn";
 	px-supply = <&vreg_lvs2a>;

-- 
2.56.1


