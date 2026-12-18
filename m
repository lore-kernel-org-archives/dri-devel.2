Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19639606C181
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I57+7pdx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28946113B10;
	Fri, 18 Dec 2026 23:13:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B981113AF9;
 Fri, 18 Dec 2026 23:13:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 624BE40F2F;
 Fri, 18 Dec 2026 23:13:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635582;
 b=b7vdAB3qJAT1PuOrxJyi3aboOCcIlPH+pRyVlgngu+IaJna+I7AechFKI3I155I8dK+c
 dfs5H+Po+M1+GCgLkBa4arBsN24HswxrM+pTu9/SfI95VzSGnZbsNfjEKtEuCwUAxEFsZ
 Op/Y0f2dw6B0medjafXHXLBwRLpTKR8iFzMXKf/VhMIw0iVk5qPq41keIxazMWQPt4Oi8
 ZWgsw5RWb6W5K35AUe6y+Hjao5jtoFBr0b3JC9rY3n8stfldKNurkFcQ/cBxVmReT+PHO
 eR/FfaE6hdDYfB2QAKwUznE6JLdY7w28BuIZlG0O9fCICMfQx5Y/FNdLUmBODdel/uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635582;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=FOfvXw5KH2QMCSuBuj/TaLftHVlA0MtBu97rvB7pZS0=;
 b=T0Fs4skdMmZZeOLq870F3YTEVbdD2ih3Fqho2a9vMURn36RUD64h9TTYUIJc/XcSD+c+
 J1MH3xDL7RdpUMtwuQ+8koNCwEbujFUkn1E2C1NukItpz3zCiUzuEO4iBmkju02lPTCJ5
 ivT4uEFepkFr6ZQJ5i7HEGbFIACbbGaB91uR78K4HMGksUVwTDJvIWw9IWfLs1Ubq4hH5
 16l0Pil1Gfa1WPpegXAQYUepsvxffYSiIZ9Xrqra7wz+w3tRy+2MZo1bTXQIg8LE+lx/O
 X2l76EqN7pupmvZW6YAtxrRZBhbT5YjVz+NBNQP9ZNAbQxOAMf6Q/WexakOGc99Kpzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 109091F011D9;
 Fri, 18 Dec 2026 23:12:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635582;
 bh=FOfvXw5KH2QMCSuBuj/TaLftHVlA0MtBu97rvB7pZS0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=I57+7pdxqfX0XpiYcY1bzJ0OUgadIT559ZQZVrl70o5S7cigCoXAUPesALCoYEDLs
 f8JJPGAquaQ9SX+HDWYW3aEpv1cCySslhT+XnfMXC/F0lm/izL9jVHllYSAjsWw/zM
 IMyQPV6H+QymnxZwSjJrc6YkTlyXsQFYdQ5vZDRwT9829VIPLWWc5oZibLr5/tXtYq
 IPdE2AXJ4ciPi1RFWxWVRCa0dYjW7/aXRnQbmn5zJI/hZrqGuQPYzzX2wqQ+3p/F1Y
 GyVU5OgwXGqqnh9kS5MXDlbKjjZyXP9WJVcmuRW4zXTA60vujpyXCo4Ardwmv/4E84
 aJG4PJwpGdsiw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 97DEB5561F;
 Fri, 18 Dec 2026 23:12:28 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:28 +0200
Subject: [PATCH v16 62/70] arm64: dts: qcom: msm8996pro: scale the CPU rail
 through the CPR3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-62-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=21008;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ucCFbruoo+JwSfmFNOinYf6pdLCd5A2QiiH9Vlow3io=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb3E3x4Y/0VpKbV55NkUwjdCH3iju4NNKHrU9
 HfJTRN/nlCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9xAAKCRCLPIo+Aiko
 1bqMCACHs9qilhipff7wESevhQ7ENFnNs+HUo0ThfPwWqQpHn9TX3b9ivivS+2VCowRnkB+lfyE
 pjP7UfwKuxOsWhO9DtYthIKWE5/r1CJgX54Q3kLItbmO22np/hFhlbE/n7R0HOev3khv4kuF+YG
 gbPx5C3mV3x9FAuJcCP/QQqJJVN/vKRDP8jTHKu3e1Z9t8a7EAeQszfVpIAODlXrltTPwhK43g4
 KTXiVt3UigFAT651ePuK3ZTT8z3Awz1aCoKxEa1ziNSee8qkEKqI4TqyCpyUsQ/tOAjgWra5Rzk
 t2vnkI2eLsLSOnuYrenfGFZkfrOQJ+bWnzQOPoccLE9h5zMs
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

The MSM8996Pro CPU rail stays at a fixed voltage, as the CPU CPR3 is
disabled on Pro and the CPUs and the CPU bus fabric drop its power
domains.

Use the Pro CPU CPR3 with its voltage offset fuses, add the two extra
corners of the performance cluster, make the CPU operating points
require their corner and give the CPU bus fabric its Pro rates.

Enable the cluster LDOs along with it: the CPR takes them as supplies
and never probes while they are disabled.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996pro.dtsi | 403 +++++++++++++++++++++++++++++--
 1 file changed, 378 insertions(+), 25 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8996pro.dtsi b/arch/arm64/boot/dts/qcom/msm8996pro.dtsi
index fd3af250c4de..383111235341 100644
--- a/arch/arm64/boot/dts/qcom/msm8996pro.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996pro.dtsi
@@ -22,120 +22,140 @@ cluster0_opp: opp-table-cluster0 {
 
 		opp-307200000 {
 			opp-hz = /bits/ 64 <307200000>;
+			required-opps = <&cpr3_cpu_opp1>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <192000>;
 		};
 		opp-384000000 {
 			opp-hz = /bits/ 64 <384000000>;
+			required-opps = <&cpr3_cpu_opp2>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <192000>;
 		};
 		opp-460800000 {
 			opp-hz = /bits/ 64 <460800000>;
+			required-opps = <&cpr3_cpu_opp3>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <192000>;
 		};
 		opp-537600000 {
 			opp-hz = /bits/ 64 <537600000>;
+			required-opps = <&cpr3_cpu_opp4>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <192000>;
 		};
 		opp-614400000 {
 			opp-hz = /bits/ 64 <614400000>;
+			required-opps = <&cpr3_cpu_opp5>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <192000>;
 		};
 		opp-691200000 {
 			opp-hz = /bits/ 64 <691200000>;
+			required-opps = <&cpr3_cpu_opp6>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <307200>;
 		};
 		opp-768000000 {
 			opp-hz = /bits/ 64 <768000000>;
+			required-opps = <&cpr3_cpu_opp7>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <307200>;
 		};
 		opp-844800000 {
 			opp-hz = /bits/ 64 <844800000>;
+			required-opps = <&cpr3_cpu_opp8>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <384000>;
 		};
 		opp-902400000 {
 			opp-hz = /bits/ 64 <902400000>;
+			required-opps = <&cpr3_cpu_opp9>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <441600>;
 		};
 		opp-979200000 {
 			opp-hz = /bits/ 64 <979200000>;
+			required-opps = <&cpr3_cpu_opp10>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <537600>;
 		};
 		opp-1056000000 {
 			opp-hz = /bits/ 64 <1056000000>;
+			required-opps = <&cpr3_cpu_opp11>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <614400>;
 		};
 		opp-1132800000 {
 			opp-hz = /bits/ 64 <1132800000>;
+			required-opps = <&cpr3_cpu_opp12>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <691200>;
 		};
 		opp-1209600000 {
 			opp-hz = /bits/ 64 <1209600000>;
+			required-opps = <&cpr3_cpu_opp13>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <768000>;
 		};
 		opp-1286400000 {
 			opp-hz = /bits/ 64 <1286400000>;
+			required-opps = <&cpr3_cpu_opp14>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <844800>;
 		};
 		opp-1363200000 {
 			opp-hz = /bits/ 64 <1363200000>;
+			required-opps = <&cpr3_cpu_opp15>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <902400>;
 		};
 		opp-1440000000 {
 			opp-hz = /bits/ 64 <1440000000>;
+			required-opps = <&cpr3_cpu_opp16>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <979200>;
 		};
 		opp-1516800000 {
 			opp-hz = /bits/ 64 <1516800000>;
+			required-opps = <&cpr3_cpu_opp17>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1132800>;
 		};
 		opp-1593600000 {
 			opp-hz = /bits/ 64 <1593600000>;
+			required-opps = <&cpr3_cpu_opp18>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1190400>;
 		};
 		opp-1996800000 {
 			opp-hz = /bits/ 64 <1996800000>;
+			required-opps = <&cpr3_cpu_opp20>;
 			opp-supported-hw = <0x20>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1516800>;
 		};
 		opp-2188800000 {
 			opp-hz = /bits/ 64 <2188800000>;
+			required-opps = <&cpr3_cpu_opp20>;
 			opp-supported-hw = <0x10>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1593600>;
@@ -149,162 +169,189 @@ cluster1_opp: opp-table-cluster1 {
 
 		opp-307200000 {
 			opp-hz = /bits/ 64 <307200000>;
+			required-opps = <&cpr3_cpu_opp1>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <192000>;
 		};
 		opp-384000000 {
 			opp-hz = /bits/ 64 <384000000>;
+			required-opps = <&cpr3_cpu_opp2>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <192000>;
 		};
 		opp-460800000 {
 			opp-hz = /bits/ 64 <460800000>;
+			required-opps = <&cpr3_cpu_opp3>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <192000>;
 		};
 		opp-537600000 {
 			opp-hz = /bits/ 64 <537600000>;
+			required-opps = <&cpr3_cpu_opp4>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <192000>;
 		};
 		opp-614400000 {
 			opp-hz = /bits/ 64 <614400000>;
+			required-opps = <&cpr3_cpu_opp5>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <192000>;
 		};
 		opp-691200000 {
 			opp-hz = /bits/ 64 <691200000>;
+			required-opps = <&cpr3_cpu_opp6>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <307200>;
 		};
 		opp-748800000 {
 			opp-hz = /bits/ 64 <748800000>;
+			required-opps = <&cpr3_cpu_opp7>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <307200>;
 		};
 		opp-825600000 {
 			opp-hz = /bits/ 64 <825600000>;
+			required-opps = <&cpr3_cpu_opp8>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <384000>;
 		};
 		opp-902400000 {
 			opp-hz = /bits/ 64 <902400000>;
+			required-opps = <&cpr3_cpu_opp9>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <441600>;
 		};
 		opp-979200000 {
 			opp-hz = /bits/ 64 <979200000>;
+			required-opps = <&cpr3_cpu_opp10>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <441600>;
 		};
 		opp-1056000000 {
 			opp-hz = /bits/ 64 <1056000000>;
+			required-opps = <&cpr3_cpu_opp11>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <537600>;
 		};
 		opp-1132800000 {
 			opp-hz = /bits/ 64 <1132800000>;
+			required-opps = <&cpr3_cpu_opp12>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <614400>;
 		};
 		opp-1209600000 {
 			opp-hz = /bits/ 64 <1209600000>;
+			required-opps = <&cpr3_cpu_opp13>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <691200>;
 		};
 		opp-1286400000 {
 			opp-hz = /bits/ 64 <1286400000>;
+			required-opps = <&cpr3_cpu_opp14>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <768000>;
 		};
 		opp-1363200000 {
 			opp-hz = /bits/ 64 <1363200000>;
+			required-opps = <&cpr3_cpu_opp15>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <844800>;
 		};
 		opp-1440000000 {
 			opp-hz = /bits/ 64 <1440000000>;
+			required-opps = <&cpr3_cpu_opp16>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <902400>;
 		};
 		opp-1516800000 {
 			opp-hz = /bits/ 64 <1516800000>;
+			required-opps = <&cpr3_cpu_opp17>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <979200>;
 		};
 		opp-1593600000 {
 			opp-hz = /bits/ 64 <1593600000>;
+			required-opps = <&cpr3_cpu_opp18>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1056000>;
 		};
 		opp-1670400000 {
 			opp-hz = /bits/ 64 <1670400000>;
+			required-opps = <&cpr3_cpu_opp19>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1132800>;
 		};
 		opp-1747200000 {
 			opp-hz = /bits/ 64 <1747200000>;
+			required-opps = <&cpr3_cpu_opp20>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1190400>;
 		};
 		opp-1824000000 {
 			opp-hz = /bits/ 64 <1824000000>;
+			required-opps = <&cpr3_cpu_opp21>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1286400>;
 		};
 		opp-1900800000 {
 			opp-hz = /bits/ 64 <1900800000>;
+			required-opps = <&cpr3_cpu_opp22>;
 			opp-supported-hw = <0x70>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1363200>;
 		};
 		opp-1977600000 {
 			opp-hz = /bits/ 64 <1977600000>;
+			required-opps = <&cpr3_cpu_opp23>;
 			opp-supported-hw = <0x30>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1440000>;
 		};
 		opp-2054400000 {
 			opp-hz = /bits/ 64 <2054400000>;
+			required-opps = <&cpr3_cpu_opp24>;
 			opp-supported-hw = <0x30>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1516800>;
 		};
 		opp-2150400000 {
 			opp-hz = /bits/ 64 <2150400000>;
+			required-opps = <&cpr3_cpu_opp25>;
 			opp-supported-hw = <0x30>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1593600>;
 		};
 		opp-2246400000 {
 			opp-hz = /bits/ 64 <2246400000>;
+			required-opps = <&cpr3_cpu_opp26>;
 			opp-supported-hw = <0x10>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1593600>;
 		};
 		opp-2342400000 {
 			opp-hz = /bits/ 64 <2342400000>;
+			required-opps = <&cpr3_cpu_opp27>;
 			opp-supported-hw = <0x10>;
 			clock-latency-ns = <200000>;
 			opp-peak-kBps = <1593600>;
@@ -343,34 +390,298 @@ opp-560000000 {
 };
 
 &apcc_cpr {
-	status = "disabled";
+	compatible = "qcom,msm8996pro-cpr3-cpu";
+	nvmem-cells = <&speedbin_efuse>,
+		      <&cpr_hmss_fuse_revision>,
+		      <&cpr_limitation>,
+		      <&cpr_hmss_partial_binning>,
+		      <&cpr_hmss_redundant>,
+		      <&cpr_hmss_quot1_pwrcl>,
+		      <&cpr_hmss_quot23_pwrcl>,
+		      <&cpr_hmss_quot23_pwrcl>,
+		      <&cpr_hmss_quot4_pwrcl>,
+		      <&cpr_hmss_quot5_pwrcl>,
+		      <&cpr_hmss_qoff3_pwrcl>,
+		      <&cpr_hmss_qoff4_pwrcl>,
+		      <&cpr_hmss_qoff5_pwrcl>,
+		      <&cpr_hmss_ivolt1_pwrcl>,
+		      <&cpr_hmss_ivolt23_pwrcl>,
+		      <&cpr_hmss_ivolt23_pwrcl>,
+		      <&cpr_hmss_ivolt4_pwrcl>,
+		      <&cpr_hmss_ivolt5_pwrcl>,
+		      <&cpr_hmss_rosel13_pwrcl>,
+		      <&cpr_hmss_rosel13_pwrcl>,
+		      <&cpr_hmss_rosel13_pwrcl>,
+		      <&cpr_hmss_rosel4_pwrcl>,
+		      <&cpr_hmss_rosel5_pwrcl>,
+		      <&cpr_hmss_quot1_perfcl>,
+		      <&cpr_hmss_quot23_perfcl>,
+		      <&cpr_hmss_quot23_perfcl>,
+		      <&cpr_hmss_quot4_perfcl>,
+		      <&cpr_hmss_quot5_perfcl>,
+		      <&cpr_hmss_qoff3_perfcl>,
+		      <&cpr_hmss_qoff4_perfcl>,
+		      <&cpr_hmss_qoff5_perfcl>,
+		      <&cpr_hmss_ivolt1_perfcl>,
+		      <&cpr_hmss_ivolt23_perfcl>,
+		      <&cpr_hmss_ivolt23_perfcl>,
+		      <&cpr_hmss_ivolt4_perfcl>,
+		      <&cpr_hmss_ivolt5_perfcl>,
+		      <&cpr_hmss_rosel13_perfcl>,
+		      <&cpr_hmss_rosel13_perfcl>,
+		      <&cpr_hmss_rosel13_perfcl>,
+		      <&cpr_hmss_rosel4_perfcl>,
+		      <&cpr_hmss_rosel5_perfcl>,
+		      <&cpr_hmss_quot1_pwrcl_redun>,
+		      <&cpr_hmss_quot23_pwrcl_redun>,
+		      <&cpr_hmss_quot23_pwrcl_redun>,
+		      <&cpr_hmss_quot4_pwrcl_redun>,
+		      <&cpr_hmss_quot5_pwrcl_redun>,
+		      <&cpr_hmss_qoff3_pwrcl_redun>,
+		      <&cpr_hmss_qoff4_pwrcl_redun>,
+		      <&cpr_hmss_qoff5_pwrcl_redun>,
+		      <&cpr_hmss_ivolt1_pwrcl_redun>,
+		      <&cpr_hmss_ivolt23_pwrcl_redun>,
+		      <&cpr_hmss_ivolt23_pwrcl_redun>,
+		      <&cpr_hmss_ivolt4_pwrcl_redun>,
+		      <&cpr_hmss_ivolt5_pwrcl_redun>,
+		      <&cpr_hmss_rosel1_pwrcl_redun>,
+		      <&cpr_hmss_rosel23_pwrcl_redun>,
+		      <&cpr_hmss_rosel23_pwrcl_redun>,
+		      <&cpr_hmss_rosel4_pwrcl_redun>,
+		      <&cpr_hmss_rosel5_pwrcl_redun>,
+		      <&cpr_hmss_quot1_perfcl_redun>,
+		      <&cpr_hmss_quot23_perfcl_redun>,
+		      <&cpr_hmss_quot23_perfcl_redun>,
+		      <&cpr_hmss_quot4_perfcl_redun>,
+		      <&cpr_hmss_quot5_perfcl_redun>,
+		      <&cpr_hmss_qoff3_perfcl_redun>,
+		      <&cpr_hmss_qoff4_perfcl_redun>,
+		      <&cpr_hmss_qoff5_perfcl_redun>,
+		      <&cpr_hmss_ivolt1_perfcl_redun>,
+		      <&cpr_hmss_ivolt23_perfcl_redun>,
+		      <&cpr_hmss_ivolt23_perfcl_redun>,
+		      <&cpr_hmss_ivolt4_perfcl_redun>,
+		      <&cpr_hmss_ivolt5_perfcl_redun>,
+		      <&cpr_hmss_rosel1_perfcl_redun>,
+		      <&cpr_hmss_rosel23_perfcl_redun>,
+		      <&cpr_hmss_rosel23_perfcl_redun>,
+		      <&cpr_hmss_rosel4_perfcl_redun>,
+		      <&cpr_hmss_rosel5_perfcl_redun>,
+		      <&cpr_hmss_aging_quot_diff>,
+		      <&cpr_hmss_voffset1_0>,
+		      <&cpr_hmss_voffset1_1>,
+		      <&cpr_hmss_voffset2_0>,
+		      <&cpr_hmss_voffset2_1>,
+		      <&cpr_hmss_voffset2_2>,
+		      <&cpr_hmss_voffset3_0>,
+		      <&cpr_hmss_voffset3_1>,
+		      <&cpr_hmss_voffset4_0>,
+		      <&cpr_hmss_voffset4_1>,
+		      <&cpr_hmss_voffset5_0>;
+	nvmem-cell-names = "cpr_speed_bin",
+			   "cpr_fuse_revision",
+			   "cpr_limitation",
+			   "cpr_partial_binning",
+			   "cpr_redundant",
+			   "cpr0_quotient1",
+			   "cpr0_quotient2",
+			   "cpr0_quotient3",
+			   "cpr0_quotient4",
+			   "cpr0_quotient5",
+			   "cpr0_quotient_offset3",
+			   "cpr0_quotient_offset4",
+			   "cpr0_quotient_offset5",
+			   "cpr0_init_voltage1",
+			   "cpr0_init_voltage2",
+			   "cpr0_init_voltage3",
+			   "cpr0_init_voltage4",
+			   "cpr0_init_voltage5",
+			   "cpr0_ring_osc1",
+			   "cpr0_ring_osc2",
+			   "cpr0_ring_osc3",
+			   "cpr0_ring_osc4",
+			   "cpr0_ring_osc5",
+			   "cpr1_quotient1",
+			   "cpr1_quotient2",
+			   "cpr1_quotient3",
+			   "cpr1_quotient4",
+			   "cpr1_quotient5",
+			   "cpr1_quotient_offset3",
+			   "cpr1_quotient_offset4",
+			   "cpr1_quotient_offset5",
+			   "cpr1_init_voltage1",
+			   "cpr1_init_voltage2",
+			   "cpr1_init_voltage3",
+			   "cpr1_init_voltage4",
+			   "cpr1_init_voltage5",
+			   "cpr1_ring_osc1",
+			   "cpr1_ring_osc2",
+			   "cpr1_ring_osc3",
+			   "cpr1_ring_osc4",
+			   "cpr1_ring_osc5",
+			   "cpr0_quotient1_redun",
+			   "cpr0_quotient2_redun",
+			   "cpr0_quotient3_redun",
+			   "cpr0_quotient4_redun",
+			   "cpr0_quotient5_redun",
+			   "cpr0_quotient_offset3_redun",
+			   "cpr0_quotient_offset4_redun",
+			   "cpr0_quotient_offset5_redun",
+			   "cpr0_init_voltage1_redun",
+			   "cpr0_init_voltage2_redun",
+			   "cpr0_init_voltage3_redun",
+			   "cpr0_init_voltage4_redun",
+			   "cpr0_init_voltage5_redun",
+			   "cpr0_ring_osc1_redun",
+			   "cpr0_ring_osc2_redun",
+			   "cpr0_ring_osc3_redun",
+			   "cpr0_ring_osc4_redun",
+			   "cpr0_ring_osc5_redun",
+			   "cpr1_quotient1_redun",
+			   "cpr1_quotient2_redun",
+			   "cpr1_quotient3_redun",
+			   "cpr1_quotient4_redun",
+			   "cpr1_quotient5_redun",
+			   "cpr1_quotient_offset3_redun",
+			   "cpr1_quotient_offset4_redun",
+			   "cpr1_quotient_offset5_redun",
+			   "cpr1_init_voltage1_redun",
+			   "cpr1_init_voltage2_redun",
+			   "cpr1_init_voltage3_redun",
+			   "cpr1_init_voltage4_redun",
+			   "cpr1_init_voltage5_redun",
+			   "cpr1_ring_osc1_redun",
+			   "cpr1_ring_osc2_redun",
+			   "cpr1_ring_osc3_redun",
+			   "cpr1_ring_osc4_redun",
+			   "cpr1_ring_osc5_redun",
+			   "cpr_aging_quot_diff",
+			   "cpr_voltage_offset1_0",
+			   "cpr_voltage_offset1_1",
+			   "cpr_voltage_offset2_0",
+			   "cpr_voltage_offset2_1",
+			   "cpr_voltage_offset2_2",
+			   "cpr_voltage_offset3_0",
+			   "cpr_voltage_offset3_1",
+			   "cpr_voltage_offset4_0",
+			   "cpr_voltage_offset4_1",
+			   "cpr_voltage_offset5_0";
 };
 
 &cbf {
 	compatible = "qcom,msm8996pro-cbf";
-	/delete-property/ power-domains;
-	/delete-property/ operating-points-v2;
+	operating-points-v2 = <&cbf_pro_opp_table>;
 	/delete-node/ opp-table;
-};
 
-&cpu0 {
-	/delete-property/ power-domains;
-	/delete-property/ power-domain-names;
-};
+	cbf_pro_opp_table: opp-table {
+		compatible = "operating-points-v2";
 
-&cpu1 {
-	/delete-property/ power-domains;
-	/delete-property/ power-domain-names;
-};
+		opp-192000000 {
+			opp-hz = /bits/ 64 <192000000>;
+			required-opps = <&cpr3_cpu_opp1>;
+		};
+
+		opp-307200000 {
+			opp-hz = /bits/ 64 <307200000>;
+			required-opps = <&cpr3_cpu_opp2>;
+		};
+
+		opp-384000000 {
+			opp-hz = /bits/ 64 <384000000>;
+			required-opps = <&cpr3_cpu_opp3>;
+		};
+
+		opp-441600000 {
+			opp-hz = /bits/ 64 <441600000>;
+			required-opps = <&cpr3_cpu_opp4>;
+		};
+
+		opp-537600000 {
+			opp-hz = /bits/ 64 <537600000>;
+			required-opps = <&cpr3_cpu_opp5>;
+		};
+
+		opp-614400000 {
+			opp-hz = /bits/ 64 <614400000>;
+			required-opps = <&cpr3_cpu_opp6>;
+		};
+
+		opp-691200000 {
+			opp-hz = /bits/ 64 <691200000>;
+			required-opps = <&cpr3_cpu_opp7>;
+		};
+
+		opp-768000000 {
+			opp-hz = /bits/ 64 <768000000>;
+			required-opps = <&cpr3_cpu_opp8>;
+		};
+
+		opp-844800000 {
+			opp-hz = /bits/ 64 <844800000>;
+			required-opps = <&cpr3_cpu_opp9>;
+		};
+
+		opp-902400000 {
+			opp-hz = /bits/ 64 <902400000>;
+			required-opps = <&cpr3_cpu_opp10>;
+		};
+
+		opp-979200000 {
+			opp-hz = /bits/ 64 <979200000>;
+			required-opps = <&cpr3_cpu_opp11>;
+		};
+
+		opp-1056000000 {
+			opp-hz = /bits/ 64 <1056000000>;
+			required-opps = <&cpr3_cpu_opp12>;
+		};
 
-&cpu2 {
-	/delete-property/ power-domains;
-	/delete-property/ power-domain-names;
+		opp-1132800000 {
+			opp-hz = /bits/ 64 <1132800000>;
+			required-opps = <&cpr3_cpu_opp13>;
+		};
+
+		opp-1190400000 {
+			opp-hz = /bits/ 64 <1190400000>;
+			required-opps = <&cpr3_cpu_opp14>;
+		};
+
+		opp-1286400000 {
+			opp-hz = /bits/ 64 <1286400000>;
+			required-opps = <&cpr3_cpu_opp15>;
+		};
+
+		opp-1363200000 {
+			opp-hz = /bits/ 64 <1363200000>;
+			required-opps = <&cpr3_cpu_opp16>;
+		};
+
+		opp-1440000000 {
+			opp-hz = /bits/ 64 <1440000000>;
+			required-opps = <&cpr3_cpu_opp17>;
+		};
+
+		opp-1516800000 {
+			opp-hz = /bits/ 64 <1516800000>;
+			required-opps = <&cpr3_cpu_opp18>;
+		};
+
+		opp-1593600000 {
+			opp-hz = /bits/ 64 <1593600000>;
+			required-opps = <&cpr3_cpu_opp19>;
+		};
+	};
 };
 
-&cpu3 {
-	/delete-property/ power-domains;
-	/delete-property/ power-domain-names;
+&cpr3_cpu_opp_table {
+	cpr3_cpu_opp26: opp26 {
+		opp-level = <26>;
+	};
+
+	cpr3_cpu_opp27: opp27 {
+		opp-level = <27>;
+	};
 };
 
 &cpr3_gfx {
@@ -408,15 +719,57 @@ &kryocc {
 	compatible = "qcom,msm8996pro-apcc", "qcom,msm8996-apcc";
 };
 
-&perfcl_ldo {
-	status = "disabled";
-};
+&qfprom {
+	cpr_hmss_voffset1_1: hmss-voltage-offset1-1@14f {
+		reg = <0x14f 0x1>;
+		bits = <7 1>;
+	};
 
-&pwrcl_ldo {
-	status = "disabled";
-};
+	cpr_hmss_voffset5_0: hmss-voltage-offset5-0@1ea {
+		reg = <0x1ea 0x2>;
+		bits = <6 4>;
+	};
+
+	cpr_hmss_voffset4_0: hmss-voltage-offset4-0@1eb {
+		reg = <0x1eb 0x1>;
+		bits = <2 1>;
+	};
+
+	cpr_hmss_voffset4_1: hmss-voltage-offset4-1@1ec {
+		reg = <0x1ec 0x1>;
+		bits = <0 3>;
+	};
+
+	cpr_hmss_voffset3_0: hmss-voltage-offset3-0@1ec {
+		reg = <0x1ec 0x1>;
+		bits = <3 2>;
+	};
+
+	cpr_hmss_voffset3_1: hmss-voltage-offset3-1@1ef {
+		reg = <0x1ef 0x1>;
+		bits = <6 2>;
+	};
+
+	cpr_hmss_voffset2_0: hmss-voltage-offset2-0@1f3 {
+		reg = <0x1f3 0x1>;
+		bits = <6 2>;
+	};
+
+	cpr_hmss_voffset2_1: hmss-voltage-offset2-1@1f7 {
+		reg = <0x1f7 0x1>;
+		bits = <7 1>;
+	};
+
+	cpr_hmss_voffset2_2: hmss-voltage-offset2-2@215 {
+		reg = <0x215 0x1>;
+		bits = <5 1>;
+	};
+
+	cpr_hmss_voffset1_0: hmss-voltage-offset1-0@226 {
+		reg = <0x226 0x1>;
+		bits = <2 3>;
+	};
 
-&qfprom {
 	gpu_speed_bin: gpu-speed-bin@13f {
 		reg = <0x13f 0x1>;
 		bits = <4 2>;

-- 
2.47.3


