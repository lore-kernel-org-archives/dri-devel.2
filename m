Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A32A606A6AB
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSrf+U0+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0674C10F71A;
	Tue,  1 Dec 2026 10:07:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93C2C10F703
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:07:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A47476126D;
 Tue,  1 Dec 2026 10:07:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796119626;
 b=FrdOE7YeTLF4vLjnyOenYLZyxF2oDllMHlMQGRlns0ZhsbgiWzIcrXw+HiT72rkNtjKI
 1gKF4HfJ0e/dCev2QLSA2UhWtegRJIypOTahsGJZHW40evBCxvFimkltRpnOaOkp2phBW
 sP++JGWHtjjkPb+NmRpHpejlq5cGnwbsgvlqoi3/SqCLhgFaavHaAsCEWnHkUgQvoOj3t
 5YKU7dSJyEOzgCGhXfbLgyX8j5DIF4L1tqy3w527h64XX1VtFMeeP/VhvQTp2KDJ89ZOE
 JaFPTQufAAMM7+JFZOQH9yfxt2XVHvpPPd+7otrOJ4waiE7BvX+hnUUth9eoLRvZwkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796119626;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=xEFJvnTyLnrY6aUtcvpZ3n5qP5ZGPfed7oTSj3kSsQ0=;
 b=fuMBmRbFRp6Md38hB4+jwOu+axKCCUCw8bP0sBWwkWA8av62JDo4sBnQKaEl2GK9SRIo
 2esoQ4v1Sz/JdNaiiA2X2SwR6kGbYMumaE4RvqpwLi63xJSvPvwXFx9y2qsZTlDT5A56w
 BZtBM1IfWHEAu2tT6XxhtYhVc2G3Te1LEIczTJ/9JnK7ZVARNJejSWbcl/4a2ZAVnh43T
 RpDxnb7iOiJ5OEkaIQbvx29YocYO+8XtEQp96XGw4foRnAvbP6sFmZ04KYxeqD8akHfsb
 kU/ZSWxGL3VYK0WY8X3qYTKqy8DJIB6he2oFDUocPFq5EyCL4rkQZYVARXHw6oGhv+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 692841F00897;
 Tue,  1 Dec 2026 10:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796119626;
 bh=xEFJvnTyLnrY6aUtcvpZ3n5qP5ZGPfed7oTSj3kSsQ0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=XSrf+U0+8jKrQ+BY02Ed8oJVZaUwto0V66erqJlEc165H5nMaJxKRaGZzWYqCJYUt
 N+aqs0JdaJ3gE4Ici+qnavOC9LnG7KnWl3q5zGH2w8ownTfR8wj3bdCH1b2SVzB1BQ
 uf87vr8GSqcdgZiEoxxrix8zd1cydDxIdjTABKDk8VWJxYjPSd1DnLX3GMGFt2Syyw
 Kq2wwtVkYfjuudPmQvASh/K++TBYwbTC/eytFBX4T+83XDF1hn0zv4L+9rweC2pU0o
 T8O/pZ3wpogUlDLgiKfC6/E46qmgNQlwmVUWHavDIN/S2Nh2j3VDE74hMICcThIu1e
 Gv5SlZlVXKTog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E5E0A4ECCE;
 Tue,  1 Dec 2026 10:07:00 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 01 Dec 2026 11:06:58 +0100
Subject: [PATCH v5 1/9] dt-bindings: display: panel: s6e3ha8: Adjust to
 reflect the DDIC and panel used
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-crosshatch-panel-v5-1-fe5a8c0a7fb2@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3232; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=SutssE/4EPHeMtuLdHf0BeKBtXeuLKVEjitR0DX/gDs=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDpxDboyl68Fiu3SgtahYDWzmGDgpu1yunnNR0
 P4Oq2xYFkSJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaw6cQwAKCRBgAj/E00kg
 cpYSEACTbhsKCuHSjtsK1VNS+MxI3N9EaJuyM56k0/Wc418LIaKRXSoWzALbJX4n8JUXUPey+HD
 yxMxtvESGXfbCR5VY3GwInAN9wMSHiBTSuJlzr/x7/nkw75yV4QJiwGJSCsjyEtM6mbvjJW+7pA
 E7Jnm/yrVrAN/7wiWkEIYsli5aJCupjct6DnTC3Vy0n28Yu5pZUNKBPxUC+VbU3dvTTxF4d9koY
 013/H19vDCgWZscBqCPKJEo18G0RyuSKcrv/gj0UXddJX1yUfktbWzMswjFtRLYcyAYzynZTsQv
 +4UvejLYVPpjrUtUsGokoT8lNXyHs8gnkmlnEQqIswcAAKAidqtNAE9qIb+kcDD6eFixBoo/is1
 UUVST1I68YMrPQM8jes3mklD20mHP3LKQVuZvdvJ5dDfU/4Gb8NcfEED/GyiuiIzABnEFhOZuoV
 wL78jjg0yCGG/FJAPcAXpzom55GQP4p15K/lowSvRtqQxHaplCvAtntDPJivAoc2UwTlOvAGJYm
 l1An6bApgJbhp+Zqp2ilHkH8AOomckuoYxxEr4/IUlrolmMaS8RpHARx7bMSAXUgWoKya3n+U/I
 4jYWdyUH0YQSTyf/ZyQLxUm3UVb/5OtulHuKAFc0VkMx9HE5cOInhuU2b1WJjaZ3BgQHiink5JP
 cXN7eO65f8xcsWA==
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

S6E3HA8 is the DDIC, while the panel used on the Samsung Galaxy S9 is
the Samsung AMB577PX01. Introduce a compatible reflecting that using
established practice 'vendor,ddic-panel' format. Adjust the example,
and deprecate the DDIC-only samsung,s6e3ha8 compatible as
the DDIC isn't able to auto-detect the panel attached anyway.

We're going to introduce another panel with different sequence, so keep
calling original panel sequence just by the DDIC name is confusing.
While we're at it, we can cleanly fix reversed GPIO polarity.

Update the polarity to better match newly introduced compatibles with
fixed logic.

Reviewed-by: Petr Vorel <petr.vorel@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../bindings/display/panel/samsung,s6e3ha8.yaml        | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml b/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml
index 00ce5a4e1c6be..dc6bf819585a0 100644
--- a/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml
+++ b/Documentation/devicetree/bindings/display/panel/samsung,s6e3ha8.yaml
@@ -1,28 +1,36 @@
 # SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
 %YAML 1.2
 ---
 $id: http://devicetree.org/schemas/display/panel/samsung,s6e3ha8.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: Samsung s6e3ha8 AMOLED DSI panel
 
-description: The s6e3ha8 is a 1440x2960 DPI display panel from Samsung Mobile
-  Displays (SMD).
+description: |
+  The s6e3ha8 is a display driver IC used in 1440x2960 AMOLED panels from
+  Samsung Mobile Displays (SMD).
+
+  Known panels:
+    - AMB577PX01, 5.77", Samsung Galaxy S9 (samsung,s6e3ha8-amb577px01)
 
 maintainers:
   - Dzmitry Sankouski <dsankouski@gmail.com>
 
 allOf:
   - $ref: panel-common.yaml#
 
 properties:
   compatible:
-    const: samsung,s6e3ha8
+    oneOf:
+      - enum:
+          - samsung,s6e3ha8-amb577px01
+      - const: samsung,s6e3ha8
+        deprecated: true
 
   reg:
     maxItems: 1
 
   vdd3-supply:
     description: VDD regulator
 
   vci-supply:
@@ -44,23 +52,23 @@ examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
 
     dsi {
         #address-cells = <1>;
         #size-cells = <0>;
 
         panel@0 {
-            compatible = "samsung,s6e3ha8";
+            compatible = "samsung,s6e3ha8-amb577px01";
             reg = <0>;
             vci-supply = <&s2dos05_ldo4>;
             vddr-supply = <&s2dos05_buck1>;
             vdd3-supply = <&s2dos05_ldo1>;
             te-gpios = <&tlmm 10 GPIO_ACTIVE_HIGH>;
-            reset-gpios = <&tlmm 6 GPIO_ACTIVE_HIGH>;
+            reset-gpios = <&tlmm 6 GPIO_ACTIVE_LOW>;
             pinctrl-0 = <&sde_dsi_active &sde_te_active_sleep>;
             pinctrl-1 = <&sde_dsi_suspend &sde_te_active_sleep>;
             pinctrl-names = "default", "sleep";
 
             port {
                 panel_in: endpoint {
                     remote-endpoint = <&mdss_dsi0_out>;
                 };

-- 
2.55.0


