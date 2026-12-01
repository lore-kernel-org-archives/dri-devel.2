Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317AA606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBBJOuG2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A24810FC6E;
	Tue,  1 Dec 2026 19:44:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E95210EA6C;
 Tue,  1 Dec 2026 19:44:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 65B6344DD2;
 Tue,  1 Dec 2026 19:44:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796154288;
 b=i+ipMi/JdsG112c9KJ7XISiO6ImU2R8fS9eQ3/x9LSjiadSnZFNtePyOtoFbxs1Ot0FO
 BG8BAntPE43HhPSVg8YlJsydLhtlCYp5K0Gf60FWZd+CnqHE7SgZZ7KslNicpk/cp4d5H
 ygxdAYpyaaO7XITgAwI750j7O3d3rI+xs43lnkUYWeQZEEr1QytRkhkWYVkKiFDNIgkkN
 39SSQYejiOH+t9eo/rtZRj/oj5NYrsCn2jspmjnlX9nzfwEnmvlSO+QQsQpZYhLY/u/VF
 vM7a4Jap1DlXTvpYt7rE9UZXW+8JNcPBH9oKRhnXx5SfFLNX12p/TcDcjNUuy3UCSTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796154288;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=4Uhjs/hrwye1aJ+wAqEcZH1U19fjRRGhaFQzMr2cQiM=;
 b=02P9Pvm2Os6uOEOBD5YDO/l72fwGaLogZwbFhptoRaB6Ar6Z7DEGs8Wt16ZF1rKlUiVw
 cMCr9tMOjHJrU1TsKUsYDIpDNUsw/cFVvLBzrnHljvCmRzd6yjdvZOct0Rpqjp8KY5n/E
 IUNwFK2mwuSQ0/hc9at9oFHOjMl9fbbqw2mUkNhDLhimbledPEPh5sDD/cZsiwpL1K2bj
 +n1o7YOEvZzQfQSdqo+U8xCJGmQgIrxWXyclOol4MPTMa/YTw9/ZI2VTLrfpYd/brLfh4
 2Wm1Lh5fYPrMim0Y6olwioIovDmwhN7wLr5+vwR33S1g9ru4kO7rh+cukhlm4IEE79w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 04DC21F0089B;
 Tue,  1 Dec 2026 19:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796154288;
 bh=4Uhjs/hrwye1aJ+wAqEcZH1U19fjRRGhaFQzMr2cQiM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=OBBJOuG2Rc+DJ/tWHWoKkUA94XVQaBK60VACK1ml045B8e+f2rbsfbIOu+UWxRvHY
 fshSOnR/DZJRVs9xb1sk68Y48Qb1/WodjZanTZqw9KMfBP0bvDrThfmkQ+KjrJ2Ptw
 wHyELozxdCQ6QwHwO2M/YccmoUyqpbaLlWgFrGNAnY9v3Fm9egnbrmF5FhrYcubl92
 OPn3L+E9ijzSSYNxAxtpKNFT0ZTsQvaozhfpbNMdfukWbM7Ilrmi4ZvOL2XXng5qBW
 wVUZaOBMl//qYBEU4HcJ5VKGzhNHndahanW/8Xfc0566ZfwY/Hval+rgI+eX1NGIQR
 ISKpHx2OdBJxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 813154F03F;
 Tue,  1 Dec 2026 19:44:43 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay
 <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 01 Dec 2026 22:43:46 +0300
Subject: [PATCH v9 4/8] dt-bindings: clock: qcom,a53pll: Add MSM8952 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-msm8952-initial-support-v9-4-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Krishna Manikandan <quic_mkrishn@quicinc.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org, 
 Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796154276; l=1455;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=ZxzVc819a1JakrVgnSnjMRnsK86k0KqpBEnwlvVkoLc=;
 b=fCp4gmcAC/jhg+wH7G2SNieXHBVs62GsLijOU1K3neotZyhAYkdgNnxmaGQwFNsjUG+ymOO6B
 yctvX2abD7zBp4rsIT5QGboFK48O0T8yZTvnGPMGQSuAZ5VRdd1xw+S
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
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
Reply-To: muzafferkadir@mainlining.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Document the a53pll found on MSM8952.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 .../devicetree/bindings/clock/qcom,a53pll.yaml     | 25 +++++++++++++---------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,a53pll.yaml b/Documentation/devicetree/bindings/clock/qcom,a53pll.yaml
index 1eec77e75a0a..4abfaa24bc71 100644
--- a/Documentation/devicetree/bindings/clock/qcom,a53pll.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,a53pll.yaml
@@ -15,16 +15,21 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,ipq5018-a53pll
-      - qcom,ipq5210-a53pll
-      - qcom,ipq5332-a53pll
-      - qcom,ipq6018-a53pll
-      - qcom,ipq8074-a53pll
-      - qcom,ipq9574-a73pll
-      - qcom,msm8226-a7pll
-      - qcom,msm8916-a53pll
-      - qcom,msm8939-a53pll
+    oneOf:
+      - enum:
+          - qcom,ipq5018-a53pll
+          - qcom,ipq5210-a53pll
+          - qcom,ipq5332-a53pll
+          - qcom,ipq6018-a53pll
+          - qcom,ipq8074-a53pll
+          - qcom,ipq9574-a73pll
+          - qcom,msm8226-a7pll
+          - qcom,msm8916-a53pll
+          - qcom,msm8939-a53pll
+      - items:
+          - enum:
+              - qcom,msm8952-a53pll
+          - const: qcom,msm8939-a53pll
 
   reg:
     maxItems: 1

-- 
2.56.1


