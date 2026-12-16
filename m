Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8161606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAzw5l4m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF142112702;
	Wed, 16 Dec 2026 10:27:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4FBC112716
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:27:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0117661E7B;
 Wed, 16 Dec 2026 10:27:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797416848;
 b=ZGnkhca0DHntIZF0zCfD+McVyBGK9Je9n9WQhoxx5+ziFWJEZs9K32inlB6ZNS25wDTj
 YYtFxqqTruzc1Bn5TF081tkw/MfTsmAp8aaGWVSsuch7gp2LYJFVa06kjyTQ/e8VOkLI+
 Uu+ZyVCGNmRd9zbEFyzlW2Nf8GYsMSwoyL48ug0rg2QGHHj0GfXnp+2+oNM+y6zBB3yqN
 ePTIIoFEpDJzwbGM5r9fxYAmGcJsWi9m5yOydmxMUVXuBQLH1z5aaZCo+4ML2AG720hsW
 pbG5jY7YQicYHFLuhbVErPvCyq30xo8WjYFBgJ4jTwBsUFbInZ82+L+ij+uDhuZGneQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797416848;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=+DoylWoD5JX+PzRkT/bLXciUtJD97GzwmsoklYimcI0=;
 b=cE8d3ll335d9OdEFiqui2UYOpxAGs66+HuyBi0PQQVXCB5uBaiRAm8r7GDPhMrCv79w/
 XARwGwja2O+0EtB/0Uxm7v71uLQ5eSUVKtbKvnVM16KcXHGo+6oWsRy+5DpG0r8Up/djG
 W0PTAG9PRlNKx8xR3VgI0b4saiil0iCmUnUlQWOgOjOLxtyOcq2BnYMj4TRTu7p6B9jcD
 RVZr2QJ2Bi2kUV2q3VOA7EaDGD9Q7Wkcv0EpeM8yHze5vwn2Z/Yi1oFIEFQQIX/IVvHMC
 KFTeyP4WP28Bstqui91L05/w6igcxQ4Z4oeQXSa2zC7kXfGtOF492zY43AQ9R7QrLjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3171E1F01562;
 Wed, 16 Dec 2026 10:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797416848;
 bh=+DoylWoD5JX+PzRkT/bLXciUtJD97GzwmsoklYimcI0=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=dAzw5l4ml5Afy2UdzAB75B3GVgoq5zIMSWP5Q2JdiFDbdO87wFcVL6q0N6wmITgUt
 1Rl3asLWi8/poGNOhr1lRpmZdAOKnuz5V8VTNxDnp76LnDy+Kmek1iNbtGm6y/GV9H
 eBAfOEuXaskCbE1vYEdBGtgoY7fHcqJvVZa9b9t/dIt8hJJVHT6MRI4GKOd3MzEvt6
 i+uqMzhwIoD9UcUmLwG3s0jsojb+v0XN1x9Yso/8XMcqgol+KZ84QuVKjyTE6F30iT
 +6kQaiDea92W8T/GsxnFPdvB1sE3qvtYJDwpbLf6aH0uM+V51F5TzaX0vJhSt+Igw4
 11K9BXHCK66HQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B77D454608;
 Wed, 16 Dec 2026 10:27:27 +0000 (UTC)
From: Maksym Holovach via B4 Relay <devnull+nergzd.nergzd723.xyz@kernel.org>
Subject: [PATCH 0/6] arm64: dts: qcom: Add OnePlus Pad 4
Date: Wed, 16 Dec 2026 12:27:02 +0200
Message-Id: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWRtIRhqoVxEXafLXjmgsmbYUS
 u9u1OW3eG8nRREoXZqdClZReecKd2oojiHfYSRVE1v2jh0biXiGnMwy6VwQXiZwh9Z7m2w8U82
 mgkG23/J6+1uX/oE4fz90HB/2pt2XdAAAAA==
X-Change-ID: 20261212-iceland-upstream-a29e5660d0c3
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Maksym Holovach <nergzd@nergzd723.xyz>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797416846; l=2600;
 i=nergzd@nergzd723.xyz; s=20261216; h=from:subject:message-id;
 bh=2lDAGBB2kARO+QAxRkqOFtkyKeAp9IyEqHeNyITTu5A=;
 b=frgIznTQKNFE0UJiQU1PhMLIw2SQv6WE4bY8d59jZ3e2evi6a6it5oiEorQvBVMeXgizgR/fO
 hOiv/Iv/bhyBiIxmPIvngziv1VuI89Y0dpkABS/Ip1mCpfpDeY5ae4E
X-Developer-Key: i=nergzd@nergzd723.xyz; a=ed25519;
 pk=l4Kv6d/WWY9ktcvzgtfrNUijHOXbS+pA96S64LWOISc=
X-Endpoint-Received: by B4 Relay for nergzd@nergzd723.xyz/20261216 with
 auth_id=1896
X-Original-From: Maksym Holovach <nergzd@nergzd723.xyz>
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
Reply-To: nergzd@nergzd723.xyz
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds initial support for the OnePlus Pad 4 (iceland), a
tablet based on Kaanapali platform (SM8850), with initial support of drivers
that are already upstream: UFS, USB-C in host and device mode with
orientation through pmic_glink and the WCD9395 SBU switch, the 3392x2400
dual-link DSI panel, the GPU, the ADSP and CDSP, the volume keys and the
hall sensor of a cover as lid switch.

Patch 1 documents the board. Patches 2 to 4 add the panel, a CSOT XN251
on a Novatek NT36536, to the existing NT36536 driver; its init sequence
has to send the DSC PPS before sleep out, which patch 3 allows. Patch 5
adds the second DSI controller and PHY of Kaanapali and patch 6 the
board.

Devices which have no drivers are described in the bus nodes: the two
KTZ8869 backlight drivers, which also supply the panel's 5.5 V bias,
Wi-Fi and Bluetooth (WCN7860), audio, the touchscreen and pen, and the
cameras.

Tested on a OnePlus Pad 4 with next-20261211. It boots from UFS to the
login screen, the panel works, including blanking and unblanking,
USB-C works in device mode in both cable orientations with the WCD9395
switch, the ADSP and CDSP start, the GPU firmware loads, the volume keys
work, and suspend and resume work.

This work is inspired by map220v's sm8850-mainline tree [1], which first
brought up mainline Linux on this tablet (and its Chinese variants, the
OnePlus Pad 3 Pro and OPPO Pad 5 Pro), including its device tree, the
panel and the second DSI controller. Thanks to map220v for that work.

[1] https://github.com/map220v/sm8850-mainline

---
Maksym Holovach (6):
      dt-bindings: arm: qcom: Add OnePlus Pad 4
      dt-bindings: display: panel: novatek,nt36536: Add CSOT XN251
      drm/panel: novatek-nt36536: Send the PPS from the init sequence
      drm/panel: novatek-nt36536: Add CSOT XN251
      arm64: dts: qcom: kaanapali: Add the second DSI controller and PHY
      arm64: dts: qcom: Add OnePlus Pad 4

 Documentation/devicetree/bindings/arm/qcom.yaml    |    1 +
 .../bindings/display/panel/novatek,nt36536.yaml    |    3 +-
 arch/arm64/boot/dts/qcom/Makefile                  |    1 +
 .../boot/dts/qcom/kaanapali-oneplus-iceland.dts    | 1054 ++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |   90 +-
 drivers/gpu/drm/panel/panel-novatek-nt36536.c      |  262 ++++-
 6 files changed, 1402 insertions(+), 9 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261212-iceland-upstream-a29e5660d0c3

Best regards,
--  
Maksym Holovach <nergzd@nergzd723.xyz>


