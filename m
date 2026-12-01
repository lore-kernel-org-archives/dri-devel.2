Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272E8606A334
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5wFiuQM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB57910F72B;
	Tue,  1 Dec 2026 10:07:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEAA310F703
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:07:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C6E554353E;
 Tue,  1 Dec 2026 10:07:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796119632;
 b=xKWgTJ6FWGpVSg4Jemm4K5M3YVIg9vhlqu0UmZmSWwhiOL7zGGCDLN7D/hEA7upJUsSH
 2dzXDcAx1SKDdsZRM+iwWm0UNNZnJ6+ZtHw5xMTApCHJQWGkbu6Xd/29c8dhgFv0L7e6B
 5OQJXXCUiFusih8H5adqO4KvXP5ePyv67im5lbOLEEcotw+iq87NgJxX6jkB40FrKrJuB
 /1Xp2QeaFT6EbKLf8xweJGZuXtnNB7lWIstHxdQuP7qNP5H6VmXafjkyjjfWGH9o103Oy
 rLJsUe/C9U4FPVGELi2SjFWThPe2wpkNAEroErveWtHBJE9AB9b0+oUoEgpElKpYIuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796119632;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=cZlQfXVoty5vttY4RuDkOPKbmDSQbM9vCQjOGMPDTNg=;
 b=XkE4xxORKanku8TUfp/EffulNBolDXTjGzY1bxLQGXmr5Wb8fQucFNYp4KWIOW8My7Ht
 LGViIaZicGJoZHSIeOoePAPLpx1NeH4Ar/OdkU/11Kw8d3XHBlJVeAh2gvZxDHmXSilIn
 utyCV4DdfEMLEBJ6sxoPmwwCfW1crsL2dYajwoALoqiueSphARdHFol4p7XxJ23To0S3W
 lBgR60FFAUN5Nn8LM5GIK6CxVQxM29Qcj4GQe/1pK1q7z2mPyEzxNlthyPfdSDd6y/URv
 NCk5QwBfjw4FLkzWM2rF5Yi1FfTvLTI4DOxgFyfmmP1Zn6ctdL766w/bVsIXHaG+lAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 927BE1F0089A;
 Tue,  1 Dec 2026 10:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796119632;
 bh=cZlQfXVoty5vttY4RuDkOPKbmDSQbM9vCQjOGMPDTNg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=f5wFiuQMG4bP0dTRTMJmv5iBVzcizIQzkJbyVeD8pzW4LrC4peta647/kDUISKeKS
 Xt9vHmJzc89yVuMN4Od3y/y9Ym/1HT08gTwpjWJWlcbudGKMo4l0upOepVCmkdzCzR
 VDsDqjlL5+a0EJHN3ScyaMWe/rwI9N/pAjKrcssYH7ewumpV2ZiMlCUzDxUITHIc59
 +PVxugSWnqgWJIlGuWgiAct1LV45XvgyM/LwD+6EJSyaDrtQf4osEqzZ7UJWaF710y
 AcA+6BsRqEh3O9iMsHl20/ysspmAAKEFYOzZb1EKQNQHFgFTBGy1zMS8AL0Fe6IC4v
 HUlVk0ONt/Mag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1A5D34ECD6;
 Tue,  1 Dec 2026 10:07:01 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 01 Dec 2026 11:06:59 +0100
Subject: [PATCH v5 2/9] dt-bindings: display: panel: s6e3ha8: Add
 AMB630QY01 panel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-crosshatch-panel-v5-2-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
To: Dzmitry Sankouski <dsankouski@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Petr Vorel <petr.vorel@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2564; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=UyKxMuE6Wqx37iAQ6Vds3Y0EZu49Yl4XtbsWP+qTv2s=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDpxDHoKGvvE1ptYT96lxzsOu2qDeszMJ6/rWM
 T018XOyqp2JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaw6cQwAKCRBgAj/E00kg
 cil/D/4vgG1ONV+eolbyMdkAZCGwK6HizBIR2zgsqVz4Orudx2VI49sAydJ+fxziEg9poTRlYej
 i1PocXVKBtCDGMmYHBRVkn+u7JwxhSWyNXDMnPoVXNLhQtb6RnwnioRI+fqVFyDQMdtInwW2Pp9
 8eI5XfQXw5VoaD1U5S8P93xQc1OPRWr13OUcAlQrlS26thgpb0dBu0TJofA4jYhosqlmocarzr7
 SkNIqHnXHZvQ718zsSR+4s3Lcnpz9pAUGjxfapLKEUJWjKAQMqeLg3ZEo/I4f5va5PEf3AtN8qr
 Cjf3pYD5l5zPeJKCF9t0kn6WU5/or1gYgrq23ruJxzEi2rG4rZ2tNDs53mqZMHzNiqPJeAGt++v
 Z5H20BtxNXY1rF8B4/v2fDPt2TLsQ9pHu/D115M29Fx2qLDrAO6fcqlSU9S3XxAgRtepoB+yk2D
 xjUr3Sf1NhbrOcnPZev+8ruwUQODXeofq2waUdWxpL+YuTNfcB0kCL0ptJ6RdXnaFeu1D3oofaN
 J8wis4yQ20Q1HP+tv3nSzy1fhLJ8UAxEqrmXnyJU+9VI6tJ9L8ep3dT7cT7eP9SFUuCEtyVQrm0
 XPLFgDZfqC3dH+L6wT0pNs61q29kymyA52IJSsGep0iROo/p5Rk/e35ImdVfDb6cG1kZZxxreAl
 uoDoAj/LIcRXDFA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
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
Reply-To: david@ixit.cz
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Heidelberg <david@ixit.cz>

The Google Pixel 3 XL uses a Samsung AMB630QY01 6.3" 1440x2960 flexible
AMOLED panel with direct ELVDD/ELVSS supplies.

Reviewed-by: Petr Vorel <petr.vorel@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../bindings/display/panel/samsung,s6e3ha8.yaml    | 34 +++++++++++++++++++---
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml b/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml
index dc6bf819585a0..db7ebda59c13c 100644
--- a/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml
+++ b/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml
@@ -7,49 +7,75 @@ $schema: http://devicetree.org/meta-schemas/core.yaml#
 title: Samsung s6e3ha8 AMOLED DSI panel
 
 description: |
   The s6e3ha8 is a display driver IC used in 1440x2960 AMOLED panels from
   Samsung Mobile Displays (SMD).
 
   Known panels:
     - AMB577PX01, 5.77", Samsung Galaxy S9 (samsung,s6e3ha8-amb577px01)
+    - AMB630QY01, 6.3", Google Pixel 3 XL (samsung,s6e3ha8-amb630qy01)
 
 maintainers:
   - Dzmitry Sankouski <dsankouski@gmail.com>
 
-allOf:
-  - $ref: panel-common.yaml#
-
 properties:
   compatible:
     oneOf:
       - enum:
           - samsung,s6e3ha8-amb577px01
+          - samsung,s6e3ha8-amb630qy01
       - const: samsung,s6e3ha8
         deprecated: true
 
   reg:
     maxItems: 1
 
   vdd3-supply:
     description: VDD regulator
 
   vci-supply:
     description: VCI regulator
 
   vddr-supply:
     description: VDDR regulator
 
+  vddpos-supply:
+    description: positive boost supply regulator (ELVDD)
+
+  vddneg-supply:
+    description: negative boost supply regulator (ELVSS)
+
 required:
   - compatible
   - reset-gpios
   - vdd3-supply
   - vci-supply
-  - vddr-supply
+
+allOf:
+  - $ref: panel-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - samsung,s6e3ha8
+              - samsung,s6e3ha8-amb577px01
+    then:
+      required:
+        - vddr-supply
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,s6e3ha8-amb630qy01
+    then:
+      required:
+        - vddpos-supply
+        - vddneg-supply
 
 unevaluatedProperties: false
 
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
 
     dsi {

-- 
2.55.0


