Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B2B60A382B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7NetZXO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B913113AD5;
	Fri, 18 Dec 2026 23:12:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2825510F2BC;
 Fri, 18 Dec 2026 23:12:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E1A12429E5;
 Fri, 18 Dec 2026 23:12:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635539;
 b=cBSP5jeMDEwHP+4+CcGQeZn28++9cxspLCJ/Kgy/U+BktN8qnSaJLlZ5vApbgtWIWBh2
 W946GJU4NHfuQouWginl1hijacnHDdWPj4iMTmNQwphVrXBNAXrrVShkC+FbGd2e9w6wo
 8uCht6gAo3nYfpvoNIttcOGa8a1JrQYbrVJ0e6pXHWrq6eymQzIrAyIKG0hBIrgWmwFKH
 4nOUbtY1kwg8UbCiwGSNzezEDffLhCxrw2N/Hplt8Js3lvYbO39vLJocBZlfwMRGyYvwB
 GkIiZ3Wj6sW5OLQdX2Uxs9Po+22tUH9Wc+X9qHmNPkWd008DYjuk3fSZypzKSny751g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635539;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=V6cWAGjbTpYYEDZZ5NKw2nZodQO1T225i7Us7O6w+qc=;
 b=OEae4gyU/3vvswPeHkx2/52YYKW65JF12fTJ0gSuE71cXxTHAIBP3GMM5iyJUrIHt7UE
 x0DGf3v2cUcE3Yu1ua8woW7CnpOCVCX6B9pCWN3m+W4m2jtu0AeePOdmWXBs+t3UkPXnZ
 k8k9xVx3nnrUlBEGadLUHQS/h05MopPowI53BAfp2BKWUKLJvOOFR7UI/zzdG0QCx6Ds1
 f9wJ8z584dS6s5TBE+9Pv00XHHazXxnSgWIpDRBGEGQ+tiAKqeWE+tvpTLB+q6UCjFMCU
 BrNnAO6JJRDMfADjKyO3pKqLIfOs8WH13Ton1JFio4ty1+ib5q6LwlRqUtc7ncx7oKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6D50F1F00AF7;
 Fri, 18 Dec 2026 23:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635539;
 bh=V6cWAGjbTpYYEDZZ5NKw2nZodQO1T225i7Us7O6w+qc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=W7NetZXO/Ozh5FiigVbMTL2W8yk3IW4t2YCETugdlrU7jdXxdA5pYRXFQOKES7PXT
 0qOLJW53TKrLFRs1WHJwwi6HjWYnsHDrye/xpT4q6n/bu4wDTvH8iQSZq6ryIpKOMH
 p+Nhemhc/FRBAizJsZnDZ/V+M2M2xIx66cG7D0MXiea6qPD5BES1UNe1GvstqFO5Ps
 ZqyOqRmyPxyQHzoXXkRsOtghhtkbGkyNltmYHQ52Z1j465FWxrgiqwOQBBe2sh1mWJ
 pFrvdQ4ZYQ8hopZuG/3Y6l8zQBjLeR7y1BMwoh14LvUZqrNR3aqsEErE/vHSSGASl1
 G6P6XwvqGmI2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E609055562;
 Fri, 18 Dec 2026 23:12:16 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:38 +0200
Subject: [PATCH v16 12/70] dt-bindings: clock: qcom,msm8996-cbf: describe
 the CPR power domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-12-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1206;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=noFFIJ9QEE8FGik5e+wKffVelwJJRqsXdZFz4EQLsSk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2p27FT3ZWJF1gDeQrgRirFsgbZJYxcbzsGz
 KFdZqE30z2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9qQAKCRCLPIo+Aiko
 1W1cB/wMmuZphZWs6vwPRLbrkr6dSSzfFvjKU3WiAcSdUfbxRsDdlXSFpfnRSxlzSYKXI3Z6wSR
 4+TC+dczSejZoJ98d7dW18JECIy5oLqS7hzfXL8YoKaefeFKjas+ZeI/4PjDGM1WDD/6LbhrRF2
 OYEMgMKSp2gehle+Ka2YIP8sm41ZLzNjsF4UB3+xKWHSAC63/7t6eknsWriTROgW/YKLri4W16u
 NrqukfBAmvJN9JtKvoQkCltTUyAL7PvSGuDuU9Y5I8lHNEQTmyubeXlOh/7O12ybeyaqKfqeiIZ
 BvjEO6yyUnvJZyhhJbOR1hy5Ug0vr1omJCmXGP+pKCXkQjFP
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

The CPU bus fabric runs from the CPU rail, whose level the CPU CPR sets
for the fabric rate.

Allow the CBF to reference its CPR domain, an OPP table mapping the
fabric rates to CPR levels, and the speed bin fuse selecting which of
those rates the part supports.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,msm8996-cbf.yaml         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
index 0dfbd8c4d465..09db7bed59c1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
@@ -33,6 +33,19 @@ properties:
   '#interconnect-cells':
     const: 1
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+    description: CPR domain scaling the CPU rail with the fabric rate
+
+  nvmem-cells:
+    maxItems: 1
+    description: Speed bin fuse selecting the fabric rates of the part
+
 required:
   - compatible
   - reg

-- 
2.47.3


