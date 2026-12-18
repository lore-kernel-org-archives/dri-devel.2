Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39283606C1BF
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dI4yQBYC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B1E1113ADB;
	Fri, 18 Dec 2026 23:12:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D2C2113AC6;
 Fri, 18 Dec 2026 23:12:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 713D9452D4;
 Fri, 18 Dec 2026 23:12:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635538;
 b=fhOtT01xQ7gLu6xs9nJ9G894kAHupkox9sQyZRYuq353w06sP9MhgusfoRSHMbioPsZJ
 bIbfxwA6lqgwHnw1Vf9k3LIbEKI/F0FWYLWwF3VHrsbWOs90gOWI/XrOOyrMfYm/KrDZ6
 Dj+ILv0UiVvWDUlcEStixM2gmjtbAzLN8gNPzyqpVg1lQMFeThwKECiHsP3xwSI1HWDc6
 Yu56i4ibbq5oYq+0BsbGnNHPgdv5h8r7ga0OtCAhHmCAL13gf6gWuKP58V755UAutOdkx
 R2ZSMy/hGvMyFhWoRytXHj2JOnyo5BCQNkAT7VKY9lr1mlw3sFwC7v7f3YyNnvPD/CA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635538;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=PiiD2civU/804jkeulTAjt1w5p+DHAmERV+ac31PXAs=;
 b=Y4IgDRUBuRe2sgf9pg2sLTuzcHUKi7W9DS9BQDaUBU8ijbHA12JNDglbNCqRLtSP7lbv
 fzNNGbcPQN9Lh13DazwP+XNdR1dqD//NRim5xvGdSL8px6YQbjLLfl32O9JnLu8+1H/46
 SMu2gK3CZIb0QY0R5Hy3aaiA6Dc73j0HBS8esEkyh+2gwgr2IYPfT23s39htVBofM+IP7
 z0jBWRd9Ez2Jyi9ozVTO3U+Itx7pWTv2RID529YGzRM+S/OMOKTq0Rcu/XQqIPqvbLB49
 d5rjHxFtmseOyLF/LR780JlyfaTahUxsdv7mGlCFq/eHaOCe7unGCH6EaddKLpRn0Yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 608B31F00AED;
 Fri, 18 Dec 2026 23:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635538;
 bh=PiiD2civU/804jkeulTAjt1w5p+DHAmERV+ac31PXAs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=dI4yQBYCv8vavMl1bUKmBF00xbBZ8CaDPlPcaoc/ygk4rQyhnw1aaGnBQACf9JGxK
 KGR2HBamQMBmbANMXkdvb+t/VExD2mwCX5r/VFLVodGpm35SjSv/pP5y9J6Zm8qm5h
 zMyYIRvo8vTM80Lk9tlMBjoMYkiiaQXi2ndfaEsZKVEi9ybs7zf4HtcCzePYlXylL6
 UzCATbQkiIqSVTkYVdue+Ul077VPRGz5nab8de6E+osnWx8jggjZS4fZApmlGMxnfI
 xDLTvL6vpxRZ9nBPpyggte/BzsFbXLBLWhTlwHSWctLuqoxPmmFbRmYHrN1XcA5N+c
 1mNn9HMnl4/BA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7A30755552;
 Fri, 18 Dec 2026 23:12:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:33 +0200
Subject: [PATCH v16 07/70] regulator: dt-bindings: qcom,spmi: document the
 regulator modes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-7-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2284;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=SPn8kifcOqVqEhGS8cGyVyMu7Gq7GPQQ7KBR9PDh0RM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2nA5+2YXbq8GmwFGGUzulGZgbd/aDyEgipH
 tXIM9rgaISJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9pwAKCRCLPIo+Aiko
 1UlhB/9lTR8HXlqXLH+ybJxFNw3SR1IdqpR+XYezoDSV64iidYi1wvHadH//CeZPOduYGAB+D4X
 UfF1wH+Ct8IA08uEHL1XlpfvgLrHoqodUSnLBRYC4TsJvLPI0Y0QJCt6wN53I6ERyNNMyZX2qPu
 20Nc+H6k+mFzBCBBKzaIvg8m3sNq363SHzL+ejeAbJm6khypifGxBGO2w8vjP6M5CXC6mERQZVx
 vObl2MPbUQkcoUp/NjXvTQCEbH17DDfyVwba0QdFVnxfpBHkapHHKb3YgZswxiKhe9ihgSE/tz6
 zRAakyLarVjAaJ8/7Qckcj7uoVheiap9jSnV1SHww0aFmTdf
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

The driver maps regulator-initial-mode and regulator-allowed-modes
values to the PMIC modes, but the binding never said which values
exist, so a board wanting to restrict the modes has to write bare
numbers.

Add constants for the three modes and document both properties.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/regulator/qcom,spmi-regulator.yaml  | 13 +++++++++++++
 include/dt-bindings/regulator/qcom,spmi-regulator.h         | 13 +++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml b/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
index aea849e8eadf..c6299233ea69 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
@@ -43,6 +43,19 @@ patternProperties:
     unevaluatedProperties: false
 
     properties:
+      regulator-initial-mode:
+        enum: [ 0, 1, 2 ]
+        description:
+          Defined in include/dt-bindings/regulator/qcom,spmi-regulator.h.
+          For switching regulators HPM is forced PWM and AUTO lets the
+          regulator choose between PWM and PFM by load.
+
+      regulator-allowed-modes:
+        items:
+          enum: [ 0, 1, 2 ]
+        description:
+          Defined in include/dt-bindings/regulator/qcom,spmi-regulator.h.
+
       qcom,ocp-max-retries:
         description:
           Maximum number of times to try toggling a voltage switch off and
diff --git a/include/dt-bindings/regulator/qcom,spmi-regulator.h b/include/dt-bindings/regulator/qcom,spmi-regulator.h
new file mode 100644
index 000000000000..0566fc9e67bb
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,spmi-regulator.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_REGULATOR_QCOM_SPMI_REGULATOR_H
+#define _DT_BINDINGS_REGULATOR_QCOM_SPMI_REGULATOR_H
+
+#define QCOM_SPMI_REGULATOR_MODE_LPM	0
+#define QCOM_SPMI_REGULATOR_MODE_HPM	1
+#define QCOM_SPMI_REGULATOR_MODE_AUTO	2
+
+#endif

-- 
2.47.3


