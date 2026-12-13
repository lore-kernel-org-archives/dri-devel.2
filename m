Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B20606B314
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKOiYha8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3290110E13B;
	Sun, 13 Dec 2026 08:34:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76AD310E1D9
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:34:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5EB074509D;
 Sun, 13 Dec 2026 08:34:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797150886;
 b=YNNo+7zeL10ftsy8MVW2cGXHYtE4rPQisqRaB+F2Vy9/ct4FDMacbjq/3gJz45ZupSu2
 dusEpq6IciI1uW9Rz7SjuoGUGiT+WINoLOaTm9ES/jy+WfcuMEc8AWkNY6JvcaTG/1Nsm
 iQ5IEd64d4vbHsSUGBHGJH85o6PvGlwtro1dRosltb1ROHllkiWFW42R15x6HTzviBQf5
 dc9hGOhqpmcJLf+XoG427G+Ttn9n4WrlE69IKEW5thIQgaSm5pi2V16lTZDmiIaR7QXv2
 1S5G6++cxL3Yq9welIGbkOQHWKt9xQgg8PaWN538KruXG+I1OWhFBA72OhGRlFLTtGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797150886;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=izRYKNvCykzKiFq4DDl8YcfQCNe1dB8NMKrAs0/CMfc=;
 b=nMHPBcbs8+4DZ3NzooXqrCavfBTrR3b3Qcs0tJovUlDJxeEPTRsz+FXYgkhk8BVeBt0G
 NUy/yhw++QaWGXAA2Ry9La/b215om3+BY9lWxTrmbnvmo9YNkmWsdxSfhnfcWNr9/QR9Y
 M0rnj6QZjkRSNXOgKGvJsc5SAors0LrwviVzKlwahLKWabZRhSroNTR+Poi8inQlqqiZm
 qZej7QYj7wA7YKmBSwC3pn+Nx314GFQVSk+9uAeLrcn04ozXVp6BoLzUp8/X/ztmZpdTp
 KXfv7yk5G6bmhbfNrdCOIOTU1OEriAv7fWhwcZQdjqiamAZwTDPWiUN9Emgs7+dKAVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E5D131F01566;
 Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797150886;
 bh=izRYKNvCykzKiFq4DDl8YcfQCNe1dB8NMKrAs0/CMfc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=UKOiYha8ecS1YjpZIZbYWU5+CQVfidZ5DqtQZcuQeshuKlE1StWenl60eeJpUER0D
 SaSNj1wAdP1I/t4ohweS6tiT+Ry9/zkyQglvdCmk4FWf1ZVSgpd6Z9+nTGDNF2pU/f
 +tFyi3pFAyvKTIo63bl82okSMxZkG3SvmCToHo6IxvFMp/Mlf5bHhubMmo+PMMZOIx
 uUq/6AnKm0Gb/D4cHzlqpEs9PpTJNjtA7NWmZkHE119+Q6Jzg4txEfi++fp0AZsN59
 3QMJL8+nAFZihE48PJvDNPtK4NvSYr2lhHC2/zY1VhV26Z7E7rNDFi45XG1vq+picj
 D9R+bJYXDyeOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 396A35338E;
 Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:40 +0530
Subject: [PATCH 3/6] dt-bindings: power: mediatek,mt8196-gpufreq: Add
 MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-gpu-v1-3-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
In-Reply-To: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150878; l=3853;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=FeJQ53tQV68NmWX92P0YrArZASba1JVeUb7lj4rtCpI=;
 b=+DaDwcrRKObgyszlvSB6APqkufQRUp/itHOCcqPfBgpEFlISmnaVBW9s0OURualxWHRZDdgZB
 KuqBNiwD4ZiAg0m2T8yiwSqKwvZVP1AfNBa8yeKEWlm/unz8U4EK+DX
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) runs an older GPUEB firmware: the GPUEB is
always on and manages its own clocks, there is no SoC variant register,
and only the frequency and sleep control mailbox channels are used.

Add its compatible, and move the MT8196 specific constraints under a
condition.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/power/mediatek,mt8196-gpufreq.yaml    | 84 +++++++++++++++++-----
 1 file changed, 66 insertions(+), 18 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
index 66fc59b3c8b4..0d53e8e41061 100644
--- a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
@@ -19,15 +19,18 @@ properties:
 
   compatible:
     enum:
+      - mediatek,mt6983-gpufreq
       - mediatek,mt8196-gpufreq
 
   reg:
+    minItems: 2
     items:
       - description: GPR memory area
       - description: RPC memory area
       - description: SoC variant ID register
 
   reg-names:
+    minItems: 2
     items:
       - const: gpr
       - const: rpc
@@ -48,24 +51,12 @@ properties:
       - const: stack1
 
   mboxes:
-    items:
-      - description: FastDVFS events
-      - description: frequency control
-      - description: sleep control
-      - description: timer control
-      - description: frequency hopping control
-      - description: hardware voter control
-      - description: FastDVFS control
+    minItems: 2
+    maxItems: 7
 
   mbox-names:
-    items:
-      - const: fast-dvfs-event
-      - const: gpufreq
-      - const: sleep
-      - const: timer
-      - const: fhctl
-      - const: ccf
-      - const: fast-dvfs
+    minItems: 2
+    maxItems: 7
 
   memory-region:
     items:
@@ -90,14 +81,71 @@ required:
   - compatible
   - reg
   - reg-names
-  - clocks
-  - clock-names
   - mboxes
   - mbox-names
   - memory-region
   - "#clock-cells"
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: mediatek,mt6983-gpufreq
+    then:
+      description:
+        The MT6983 GPUEB is always on and manages its own clocks; it runs an
+        older gpufreq firmware that only uses the frequency and sleep control
+        mailbox channels.
+      properties:
+        reg:
+          maxItems: 2
+        reg-names:
+          maxItems: 2
+        clocks: false
+        clock-names: false
+        mboxes:
+          items:
+            - description: frequency control
+            - description: sleep control
+        mbox-names:
+          items:
+            - const: gpufreq
+            - const: sleep
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: mediatek,mt8196-gpufreq
+    then:
+      properties:
+        reg:
+          minItems: 3
+        reg-names:
+          minItems: 3
+        mboxes:
+          items:
+            - description: FastDVFS events
+            - description: frequency control
+            - description: sleep control
+            - description: timer control
+            - description: frequency hopping control
+            - description: hardware voter control
+            - description: FastDVFS control
+        mbox-names:
+          items:
+            - const: fast-dvfs-event
+            - const: gpufreq
+            - const: sleep
+            - const: timer
+            - const: fhctl
+            - const: ccf
+            - const: fast-dvfs
+      required:
+        - clocks
+        - clock-names
+
 additionalProperties: false
 
 examples:

-- 
2.56.1


