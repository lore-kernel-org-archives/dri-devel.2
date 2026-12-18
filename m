Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B68606A33D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKVOLMMw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A69CB113AC2;
	Fri, 18 Dec 2026 23:12:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D78D10F2CA;
 Fri, 18 Dec 2026 23:12:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DCA7445855;
 Fri, 18 Dec 2026 23:12:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635535;
 b=B4xENWMPyDMve7i2YKeKbEHieJKQzkVPJoBCQrBuyKEk9zConztcFuVekRHrFBXM5v8f
 uVHChIBZ0OdrT/wi5AWZ2d0CPqy2x7m6K+pADsIv9dYeViT/0vD91zdWj8aDiY0D3rtWt
 ZYaqg8mefkqz2iwGtJuyTQSPRTTzJS0BvJMRrO4fJe0+n9DcEAQKb2B/qPn2aF9k9gguc
 r0rWau4MVAzn6zsxBHhMY2tbx1JIT97qh/amilmxJIdNxfgCV6sZ37/5FnUUlGOHyrHWw
 1wQ2y5DBwqEwxxcbwY1ikmzg/N663caZ1BDoS6tupuldHT0Z1RnlPtW8QFW0b7Y1eqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635535;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=j/74qgpx7pZdljAhXEYMysYnNfnMuVdBliOKysOMCxY=;
 b=A2sPfx+60IRFrzlOvsGhF7Y0QJK8pXFuIBrKFeXemiuHmLsSsYgAplYvkcIugXn8G8eq
 zCESqYZkWT6lF2AU9A5/bwQWFXsKaHeHjyuQroFoXkRly2qUw9vCfOm/yr3XjN2NFcCe8
 lPSEIDxQ8Q0mYu6h3u5icXFKPXOqxR74BL6YN54Vck3SmNE8zWZrZf3pwZuWFafSeyFBz
 8S83sB42GxhlDHah00fuOW5IPahAJkvwZ/a+/3AYAJOZT5L6l+zVoI0pViKLpiA4zyRjG
 eI1g7gZOXM54QOWGO7GTcDQ8H2wl3GUjQhdif9Zd5r/ZYObLYc85Ap08oFYMN4jRjJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8CA381F000DB;
 Fri, 18 Dec 2026 23:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635535;
 bh=j/74qgpx7pZdljAhXEYMysYnNfnMuVdBliOKysOMCxY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=aKVOLMMwuEDjg+pY+Kmxbpiv04H7GC3smJ7B+voiSs1niSnlw1omeJrsLLTO5d8pC
 VNRM6WBKaJQ0Rva5A9Ce1WVrRgrkz+AaeBkzsp0PDYeWgBprv64XKeU3s5VQQrjpEG
 cC/gIxnM9k9BazjgPdh0btGXCDf8mGGN8EhFgULw/vpMdoHXGELcV1u1kP2Wtc1d+z
 8V+le1FX2M+qbWCZy3FjXDQnY24cLKqMmJSGLwviUJjYH4jTibxP/CQObpkTtnHZXY
 y5DRHDPxrXU23RtUByE6lmm6NNdIcdUJZ27eRq8Nwa5rlPpM48QNiD/fvSx+3V64nO
 lkiRretndXrag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 181AE5553F;
 Fri, 18 Dec 2026 23:12:14 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:28 +0200
Subject: [PATCH v16 02/70] dt-bindings: display: msm: gpu: describe the
 A5xx GX and rail power domains
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-2-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2333;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GXldrBgrRhHiegHNUmeVAT4mV0B/3QlcGu/3jSCI4vI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2k7t2Z7L89HFWCs3hCzbBSjfcEoHLu5KvL9
 jb0lQELy+2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9pAAKCRCLPIo+Aiko
 1b3oCACWqqa2ryyLWxfDpMfbpGCCDbBl+upkMdTJ8pVSHzkLHUcWDZS0UGnA2W1KyJqGfWbZx2R
 nT6nxfahomtRQuw/ZYC76FjMCMjNzG4PC+DHJxWmB2+iiavx6ZwqJBOYVm2NchzVAtHQ0xYup2x
 QMMnhK7PiAHGBaTO3Z9U0SxdsB653XL26jAQiRaQ8p7MiFCB3YsqLgnLbUY+qHyIv133Cb76ZMW
 5z02Tx9bZxvxjuZnaZEXldXigr8hoP63bPZlHb7ZzbZKufOtRa2lEKNQ1I9t+F2qbqtSJOtzC/0
 SE/9HqNFmSTdVPiNubaoQz3FuT3zuydKtCUgQ96PZ9W3Gk8Z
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

On MSM8996, MSM8998 and SDM630/SDM660 the A5xx GPU runs from a rail
whose voltage follows the GPU frequency, scaled by a CPR controller, and
the GPU OPPs also need a level on MX. The binding allows a single power
domain, so the GPU node can describe only GX.

Allow the A508, A509, A512, A530 and A540 to list the GX power domain
together with the CPR performance domain of their rail and the MX
domain, named, and require the names when more than one domain is
listed: the driver looks GX up by name. Keep a single domain for every
other Adreno.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gpu.yaml       | 41 +++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..4142c78d5160 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -96,7 +96,12 @@ properties:
     type: object
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    maxItems: 3
+
+  power-domain-names:
+    minItems: 1
+    maxItems: 3
 
   zap-shader:
     type: object
@@ -297,6 +302,40 @@ allOf:
             - const: core
               description: GPU Core clock
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            pattern: '^qcom,adreno-5(08|09|12|30|40)\.[0-9]+$'
+    then:
+      properties:
+        power-domains:
+          minItems: 1
+          items:
+            - description: GX power domain
+            - description: CPR performance domain of the GPU rail
+            - description: MX performance domain
+        power-domain-names:
+          minItems: 1
+          items:
+            - const: gx
+            - const: cpr
+            - const: mx
+      if:
+        properties:
+          power-domains:
+            minItems: 2
+        required:
+          - power-domains
+      then:
+        required:
+          - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
   - if:
       properties:
         compatible:

-- 
2.47.3


