Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DC2606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4HZFI4p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29CA710E266;
	Sun, 20 Dec 2026 04:55:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7501B10E215
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 04:55:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 53A7941AAB;
 Sun, 20 Dec 2026 04:55:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797742517;
 b=yyCRj+f6IVeVg3C+1pq5fKWq2AFFSKjBHuZpmP7ZdhtLVNausSj3s9/+Opky0GY/wchu
 MkoaB988JhALYfc9mQvAaGfaNr34P1Mp+Aic73jan4kaBIxkCezAmrhVM50iHr4SoJr2p
 1jKAFpPhfnGzIRG2/zXSG8Fy901pw/iOsE5LZM/BF3pgDlvFKLike4azyuXT2W7ePfhlX
 DPEdWOLdQPPBsiplXwrL6CNX+wJbPMQXFqSpXgvH+dbZ9gD4m3Aq/CGS98Qvy961QYv52
 1m+pOrXToUx+vPUfZnVK0OKJBn9wD/PYxcJx2GofnbDVvnJlSrv1i6iGlNH6gKmYY2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797742517;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=2YPfOmZ+souUHL5nV0mT8rANdvVlZhVojw4Ouhbh9ag=;
 b=P4DnVWprQk9WMOruWZ52UBDDgr87k1Uey7QcGzq1v6c24R8X9Y8hdeNCvuRLFed2RO+P
 bE7141aCCbMd7n8lFDBMF19PPkG6JsN7h08EMyGSX80/2m/Wb2siPyp/y7MBVkIcAPgck
 EC89XgO9s8TdNz6OrELN/p4c2PwbTpqfgCpPZUU5Z7LrsC6QRRfWRmwIxIy91J4bpV947
 B2msHHgCCjpu8RdI1vEihZ8R72HxtgTgvL0jm25L3cQLUKkdYsVTDlndcga8m8T5/wPJx
 ccY6woEuRwOhCbnIYsEjrqrTxSXbqZBMkyxM5Uefj+VwUIXYpSPMsS/U1uaG1o1MZ7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3D83D1F000DE;
 Sun, 20 Dec 2026 04:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797742517;
 bh=2YPfOmZ+souUHL5nV0mT8rANdvVlZhVojw4Ouhbh9ag=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=d4HZFI4pHEK+SaA9UHFAiyopwosoi9kAQaVWzd2uRC5DxN5EbFKy+pNSmkXm7rsGS
 EyVBKe+rNkU6URSMkHb/uAhGHSlYFkvhr5y/73HKE0s9J6K+Qyol+NA5+PdjGKVAWj
 uXd7PZ6JQXvsrv/qEXacQTLGtjyqXfnrE7PAbO5TgjvjulS5GVBzmvZ2PL4O2RvLtH
 PE6TQG3ehvkCdw9C2aDry+84aIklCCT9nbieiI12l5ELwmtpteUc/NYFsTYAAakaLN
 STs0Nz6KL9VQ3tKC1TYVKRvxhZKjzehKz/ODWLSyfXsLLaUnuDH+touwnIgadp1ciZ
 LrxKSO8ox5cBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C319E55B16;
 Sun, 20 Dec 2026 04:55:15 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 11:55:16 +0700
Subject: [PATCH 4/4] ARM: tegra: roth: Hook up both panel supplies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-lg-lh500wx1-panel-v1-4-e4a5719727f0@gmail.com>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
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
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797742513; l=1194;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=Z+NEZRZFvyRfOUxsQHnHifsBymlYxROl6u7dtLVGy5U=;
 b=5MYMJRlHM+5qhREL4r6RhGazMtFLXSVFeiXnYgrSy6oRDLL3xVOb5RFTzm1gvBquqO5wUni7e
 FJdCT+fmaX4AAnJA73uw5/STy3asTDs63q0BBpnyzb2OL8cvyCbs1HS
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

Hand the 2.8 V rail to the panel instead of keeping it always on, so
it is switched off with the display.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm/boot/dts/nvidia/tegra114-roth.dts | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
index c73894b3e830..dcae5bc66911 100644
--- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
+++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
@@ -43,7 +43,9 @@ panel@0 {
 				compatible = "lg,lh500wx1-sd03";
 				reg = <0>;
 
-				power-supply = <&vdd_lcd>;
+				vcc-supply = <&vdd_lcd>;
+				vdd-supply = <&vdd_2v8_display>;
+
 				backlight = <&backlight>;
 				reset-gpios = <&gpio TEGRA_GPIO(H, 3) GPIO_ACTIVE_LOW>;
 			};
@@ -877,12 +879,10 @@ smps10_out2 {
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


