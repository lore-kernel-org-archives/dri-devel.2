Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6B1606A331
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adk7ebHH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE063113B43;
	Fri, 18 Dec 2026 23:13:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2784113AFA;
 Fri, 18 Dec 2026 23:12:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AAC2F44840;
 Fri, 18 Dec 2026 23:12:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635576;
 b=W/XdnU1KcZlY9OsRX0pvjrSSbHQFJZoAjxbqZy4VqCDv0gp6FyPbcA8C00RbViCA8OEi
 JRgg5LW8vWg+L6XiTEHXSETWiGj6euR3PtAZd3u8iWQVfcTpFP9vq6p0DFGojx3PQfpx1
 KEpQcxK0TXMjiEw2D2TieoPHOkpFAbGsLKsRaUbVL8UeprGfKTpBJTRAY1VRzYeS1xWiV
 XyWPy7pZuqDCT8bV9kzkKpR/YJzONBqynYvcUmDfmmUOTs3C4qSaJa2/XjrvUtJcSya6k
 7E7xXr+j71Ft/Z12wi5jkc6Ud4pPYMymkCRpm44fj+yD7VMi3HHXdXJa+e5Vb/F0GLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635576;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ENS8sNQWoQ0IsVLIg8ZsYEwt2KYWDcIoATrtWRQ7OtE=;
 b=bsINYpBd9SSrIDmRRzWignEPxnPMyF1ovckTM/9HQ1vAjjOrCR2rTPxCfzB6hi75IA2U
 MbX8F5Cpxrl1XxmIR5GGgRokw4sUdvFW2PFd9uFfMJgSNTj6/4vjanF18cEHEUyvf6NKg
 UXkQLD4VkAAovPC5pf+deST9lyFaWMs1yA3HOmCm/TLrm3ZwZ+xawZ0L5pqlKbP+9gjFZ
 vR3r0hGux5rgATVZndiNUYoG19SduDLrRrWm2ri3RjCmfTV3Ptn1VDxrSwTrP2mkYrb5P
 DxHGBWE36h2eNyuxXGWIg5S1l4ladkATCy8Ops5mFCtLQFTWksWaR/2FpNmO/p5K2RA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 69A3D1F000E7;
 Fri, 18 Dec 2026 23:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635576;
 bh=ENS8sNQWoQ0IsVLIg8ZsYEwt2KYWDcIoATrtWRQ7OtE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=adk7ebHHMS1h5uQ/avy7pEX2sP2N5lqrgVaFoSoMfR5JDLiuFMx6C+/fC7qJFQUtO
 wccaB4NhEOGyS3DIrbaB6DxF3M7nkzbj9ppfBvAhlUYchjT+ZdpNCmR8DypfeAKIA3
 p0ORZDgiDwHmlW2kZ4og8WFViJ9v/oUJ6aowY960nywXe0qnofMKVrMHk6GwU3D45H
 YmFirb5/lV7fZCy9h6GAwt2Tq/OoA62Uvf+nLhsPFOIjUJeDIjCF1V7m1W2Srqv3cQ
 2FKyPFeAKthh++2F+l1bhuA2YHvPn07aO+05wHBXqZhjCTVlBk3sJMShx7kYQBegFs
 8/SSfbbdkJZ1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3AFF155609;
 Fri, 18 Dec 2026 23:12:27 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:22 +0200
Subject: [PATCH v16 56/70] arm64: dts: qcom: sdm660: don't merge the SDM630
 GPU OPPs into the SDM660 table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=843;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IGLaLUXSN6AbLhBlZx/LmyM4hdsqqY0oX+lXwmN/PDE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb3BfVpl/dqRQXcUFt+gjnGIxgKhl+E+zA/3k
 WDqxuALKhSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9wQAKCRCLPIo+Aiko
 1dX4B/4risbT5gLNngkDJJ2v3a3afK0l1GNhhLC3uyl8krdTIAsAwhmUs/u+5SGTUL7qpnsjqKQ
 FhRkZlHn+F5KkEd3zSh3gi1S4sPpnYG/fUesAE3QTNJHheoN2zlM2CL1WS2dtEEUKELWl7MDaP0
 DL1cBH+SSwJQmraBeaVMoKiJUnVhigaYk4R4LfLbvazq2YcnglVhkPqJEal8ZqwL3PR1OQ1RbFT
 DphoTkDsIMQBCNqM9BDct7a+jXm2Cv8DVXTuXyyyw6FrmyAveuP9+EPu2erEUXz+V2zK/OyM58Y
 72MV2kH/K255fRWsiPTzvOuRTl+1YxjsE3kYuq/MjlY62MLu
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

The SDM660 GPU OPP table is added under the same node name as the SDM630
one it is meant to replace, so the overlay merges both: the SDM660 GPU
ends up with the SDM630-only OPPs as well.

Delete the SDM630 table first.

Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm660.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm660.dtsi b/arch/arm64/boot/dts/qcom/sdm660.dtsi
index 0fca9662c64a..c171739c3210 100644
--- a/arch/arm64/boot/dts/qcom/sdm660.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm660.dtsi
@@ -10,6 +10,7 @@
 #include "sdm630.dtsi"
 
 /delete-node/ &buffer_mem;
+/delete-node/ &gpu_sdm630_opp_table;
 
 / {
 	smp2p-cdsp {

-- 
2.47.3


