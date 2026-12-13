Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECB5606A692
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hERuwjgd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21F5210F8D9;
	Mon, 14 Dec 2026 17:26:05 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B77F10E4D0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=iR
 rAdhy7ItdoUJ1jlhOHAqC97l9WnhvC5YMoDHhXp+k=; b=hERuwjgd7Ry8MEBlLI
 gB6t75Wz+wkswlbo6h/bXuabKqmsF/Ur9Kx9gF/9ymVj+f2cyMMUiZr2eHQRaN1a
 32sAyLgxno2kt5s6o14XIvUkIa03tXQkaY3yX/ycqbeAYhlEuJrQsQ1zX6JJLZMY
 ROBUQdVclScUqtOknwWfgbvoU=
Received: from localhost (unknown [])
 by gzsmtp3 (Coremail) with SMTP id PigvCgAn6SiWCR9rjAAfLw--.49935S2;
 Mon, 14 Dec 2026 05:09:42 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 robin.clark@oss.qualcomm.com, lumag@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] dt-bindings: display/msm: dsi-controller: allow runtime
 reparenting
Date: Mon, 14 Dec 2026 05:09:41 +0800
Message-ID: <20261213210941.3423-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PigvCgAn6SiWCR9rjAAfLw--.49935S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur4UKFy3GrW3Jw1xXF1DJrb_yoW8Kw4Upa
 13Jr18Jw4DtF13Z3sYqa1kAw4fGrn5tw12yF17X342qFs8t3W8X342kryvga9xJFWxua4f
 uF47Wr9FgF92vr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU1pB-UUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hcKD2sfCZfKWQAA3B
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DSI driver reparents the DISPCC byte and pixel source clocks at
runtime now, after the PHY PLLs have been enabled, in the accompanying
"drm/msm/dsi: reparent the DISPCC link clocks at runtime" change.  Those
DSI hosts take the PHY PLL clocks and the source clocks as additional,
optional clocks.

Update the binding for sm8550, sm8650 and sar2130p so that both forms are
valid: the legacy six-clock form with assigned-clock-parents, and the new
ten-clock form which does not need them.

Also drop SM8650 from the assigned-clocks description, those platforms do
not use it anymore.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 .../display/msm/dsi-controller-main.yaml      | 31 ++++++++++++++++---
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
index e4fd1cbbd..34d64ff9c 100644
--- a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
@@ -127,7 +127,7 @@ properties:
     minItems: 2
     maxItems: 4
     description: |
-      For DSI on SM8650 and older: parents of "byte" and "pixel" for the given
+      For DSI on SM8450 and older: parents of "byte" and "pixel" for the given
       platform.
       For DSIv2 platforms this should contain "byte", "esc", "src" and
       "pixel_src" clocks.
@@ -347,7 +347,6 @@ allOf:
               - qcom,milos-dsi-ctrl
               - qcom,msm8998-dsi-ctrl
               - qcom,sa8775p-dsi-ctrl
-              - qcom,sar2130p-dsi-ctrl
               - qcom,sc7180-dsi-ctrl
               - qcom,sc7280-dsi-ctrl
               - qcom,sc8180x-dsi-ctrl
@@ -362,8 +361,6 @@ allOf:
               - qcom,sm8250-dsi-ctrl
               - qcom,sm8350-dsi-ctrl
               - qcom,sm8450-dsi-ctrl
-              - qcom,sm8550-dsi-ctrl
-              - qcom,sm8650-dsi-ctrl
     then:
       properties:
         clocks:
@@ -381,6 +378,32 @@ allOf:
         - assigned-clocks
         - assigned-clock-parents
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,sar2130p-dsi-ctrl
+              - qcom,sm8550-dsi-ctrl
+              - qcom,sm8650-dsi-ctrl
+    then:
+      properties:
+        clocks:
+          minItems: 6
+          maxItems: 10
+        clock-names:
+          items:
+            - const: byte
+            - const: byte_intf
+            - const: pixel
+            - const: core
+            - const: iface
+            - const: bus
+            - const: dsi_pll_pixel
+            - const: dsi_pll_byte
+            - const: byte_src
+            - const: pixel_src
+
   - if:
       properties:
         compatible:
-- 
2.56.1

