Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25E6606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCv/Sb0u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04113113B50;
	Fri, 18 Dec 2026 23:14:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 661AF113B05;
 Fri, 18 Dec 2026 23:13:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5EEFB45FF2;
 Fri, 18 Dec 2026 23:13:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635585;
 b=EVerdrTQqoa1WQKUZ2pHrfPrpz1bCMoanlfY4D03o5/m6xOwp7JIYHDBPH7bm0aWVNY7
 mjVGF6fMqRfnw/sbyFIMnF7jWzJ4lYv0PSsbRsATUm39nKFcFGlllChXwDz8LA7eJNLH+
 by9Glv18C8oOzJbZQ3SmQnHs+KSN89AAAO8S+5nE7lSskEuqFCuhwYo5dOT1LrpmTTpLP
 oE84JuA2X/hWjA+i+T20ETlivZw5AGkTdYzt/6Fp+W/fyLwwreGASN8CVuK2NXRjqp/rT
 0OFTAcqmV6gTRPFP1tjMeXmumssUY0wWVSPj0y9vca7AMR13HqqXQRwRFD1ZWio8RUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635585;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=KrjUKVLbW516McBsxhwPsIp2wcWQiKfXmpbP7A3O5Hk=;
 b=FHJgcV4zHhbW6wdfymuzqONtctGC7sP0NO5M4SKn2HBMos1KA+BjTu/wlucu1XFWfWR/
 9EkmArDgOzZSi8ajcVSJbOSO0uOuG9F0y8cB9PyaYLyPDUal2UD6BLg++GXAKY32uC+Xi
 MWDSoPX7+1RXPLSizuvlEZqGLAhdPvXPgTFM7JSYkmvMncy/thGFF6BWIUSdSlZSkuE/T
 YlO/13KdVkBHmueF1E7fW7JY30FylJqZ+hxdMZBA8mSSkgmqa05FtPpD9f0PFdVeDsLlD
 4ySv66S4R0miohVYtQm7+PWb9AXNi2ng6Fq5byzL3OLHIV7pJAi5g7OKq4tcTSsJjrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E167E1F008B0;
 Fri, 18 Dec 2026 23:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635585;
 bh=KrjUKVLbW516McBsxhwPsIp2wcWQiKfXmpbP7A3O5Hk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=WCv/Sb0uz50iaZMJz5v5qMgSkgWw0J3eNDInDgApRIrE41PQR1FhaJKdKEXmKhOhs
 I8+UG3uyu/alOGLCR/a9ekfDTsAZ50QiRSk34pLzfUqo0FQQN4n4ZokjLM0fmh6qfI
 d8mKdT6kRPwb0vw6OuuUhbCVn5tAORTwtz2xxDOmCzVBWaoK7Rxx3xK5SHrOVIZukV
 TZwxPBjwx6RLaEDuBfQJixqigt4Lwur/IN+XO9ecLnzEofMtHBIYXdxumbyzFZd32y
 okk/kmrC0V/lXEzyh9C9lUEE3GmCz+cBNHs+vEQly07iGVSGpSCpnfhUbKCJIyUkGq
 l3zf9fP5ILuxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 727855560D;
 Fri, 18 Dec 2026 23:12:27 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:23 +0200
Subject: [PATCH v16 57/70] arm64: dts: qcom: sdm660: use the SDM660 GPU
 bandwidth
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2715;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dsst+E1wj1Y4hX9HzY82VNREA0JhKYvqv62SCU1iafc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb3C/RVS/L9U2MznYnzuLORjp2c9EDNP5eR00
 7PJvi0WDtOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9wgAKCRCLPIo+Aiko
 1XCCB/4ok3FHF+Mqn7z0VmRDs7w7E5+TLZLDpezcLb8y+fuWJAJ/Xy8HjLmjOxhPOl0JiVkWzBL
 oiLtvKJtwU8YpxWbFmF8icz8u0+yaGKz3ZF/LpxV9U5bh7DAfgPyDhyKRMk1uOuk5/6fRPsXxGS
 4v++cA/lUdZDHmllkN01aKwHkxRuzr0o/xzTqudJ39j0yNo4FiVK3YXYjLCpRYrTTziqDI2EY6U
 ILPjivwEySJJlEEoq374WGiP6HOoTlZ0czPCVbopT9ce1Jq7j/zQhYwrHh04MBqzlraWAP/TCnQ
 FG6ttk49wBPcZMKTrz3XWCjhgnas1GiE2RbfYx436uU6u9+j
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The SDM660 GPU OPP table carries the DDR bandwidth of the SDM630 GPU,
which sits on a slower bus table: at 266 and 160 MHz the vendor kernel
votes 2.2 and 1.6 GB/s, but the table asks for 1.6 and 1.2 GB/s. The
commented-out levels above them carry the SDM630 values too, up to
5.4 GB/s where the vendor top level votes 7.2 GB/s.

Use the bus-max of each level from the vendor SDM660 table, for the
commented-out levels too.

Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm660.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm660.dtsi b/arch/arm64/boot/dts/qcom/sdm660.dtsi
index c171739c3210..42e6495fbc60 100644
--- a/arch/arm64/boot/dts/qcom/sdm660.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm660.dtsi
@@ -57,7 +57,7 @@ gpu_sdm660_opp_table: opp-table {
 		opp-750000000 {
 			opp-hz = /bits/ 64 <750000000>;
 			opp-level = <RPM_SMD_LEVEL_TURBO>;
-			opp-peak-kBps = <5412000>;
+			opp-peak-kBps = <7216000>;
 			opp-supported-hw = <0xCHECKME>;
 		};
 
@@ -68,35 +68,35 @@ opp-750000000 {
 		opp-700000000 {
 			opp-hz = /bits/ 64 <700000000>;
 			opp-level = <RPM_SMD_LEVEL_TURBO>;
-			opp-peak-kBps = <5184000>;
+			opp-peak-kBps = <7216000>;
 			opp-supported-hw = <0xff>;
 		};
 
 		opp-647000000 {
 			opp-hz = /bits/ 64 <647000000>;
 			opp-level = <RPM_SMD_LEVEL_NOM_PLUS>;
-			opp-peak-kBps = <4068000>;
+			opp-peak-kBps = <6220000>;
 			opp-supported-hw = <0xff>;
 		};
 
 		opp-588000000 {
 			opp-hz = /bits/ 64 <588000000>;
 			opp-level = <RPM_SMD_LEVEL_NOM>;
-			opp-peak-kBps = <3072000>;
+			opp-peak-kBps = <6220000>;
 			opp-supported-hw = <0xff>;
 		};
 
 		opp-465000000 {
 			opp-hz = /bits/ 64 <465000000>;
 			opp-level = <RPM_SMD_LEVEL_SVS_PLUS>;
-			opp-peak-kBps = <2724000>;
+			opp-peak-kBps = <5412000>;
 			opp-supported-hw = <0xff>;
 		};
 
 		opp-370000000 {
 			opp-hz = /bits/ 64 <370000000>;
 			opp-level = <RPM_SMD_LEVEL_SVS>;
-			opp-peak-kBps = <2188000>;
+			opp-peak-kBps = <4068000>;
 			opp-supported-hw = <0xff>;
 		};
 		*/
@@ -104,14 +104,14 @@ opp-370000000 {
 		opp-266000000 {
 			opp-hz = /bits/ 64 <266000000>;
 			opp-level = <RPM_SMD_LEVEL_LOW_SVS>;
-			opp-peak-kBps = <1648000>;
+			opp-peak-kBps = <2188000>;
 			opp-supported-hw = <0xff>;
 		};
 
 		opp-160000000 {
 			opp-hz = /bits/ 64 <160000000>;
 			opp-level = <RPM_SMD_LEVEL_MIN_SVS>;
-			opp-peak-kBps = <1200000>;
+			opp-peak-kBps = <1648000>;
 			opp-supported-hw = <0xff>;
 		};
 	};

-- 
2.47.3


