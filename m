Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D205606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkU7MX1h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A857A11267E;
	Wed, 16 Dec 2026 09:53:57 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97922112682
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:46 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso15173115e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414825; x=1798019625; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
 b=qkU7MX1h3FKekQa/tbO66pkrxloPa2NL2qj3DCAS7lnbw1qLGJV3QAZ2UEdI2wZWlD
 3Jshna0LzWvMmJxryOY3yDJy8ImoH7GadLNUTP2mxX/r1iIYmHGX4e+TagEYjmcvXVMi
 SYRKcxnIVy9K5o0zdzatmN5knPF+2XfcQunkwxDYBMRRrFzV7ot5UzmZKGIuaQTg4cmG
 605H9vGPEAaBcdc2ESP2Z8FDBVryG9vWgoActukWhywnwp/Blqgkeu8mHFEv62rpZtw2
 M74dSNuG+LPVtT/a8SXDU+TepmrAFR2oVLL/K+sqsP0B+yHNLVzxOkUcWBMP7dhMZVaX
 QqcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414825; x=1798019625;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4LzG9qUFZWNXIo1PbxIfL81HIm9Qm4uWJJhbhSNvqkc=;
 b=AzFY+fWUfTGXyxaWOxZRugnvB4KJbuCcfFXqaHtMxDU2tfjbL+FXKXtqHoETlgMkIh
 ndqVQ8Y2F1IHN2gtuR7v97pjCn4ePaVZ7uHsZ7a7R44WaEe5lQ5xyo5xHlvsYkaF26CI
 mUlncwsEx6j5wn50/LxO/C+Mc5xvnihU60XfdCLVEF+4LiuZdLGcqJYZAo0VBQXM9HQg
 Royrss+6GYfPpENeTX1e/QziwL7zFg6ek+YKC0xEWPLzIOP3Ujp+3paERzgsJjDdABME
 NkPXbA9XL9eR0guROYSZn0xegakvilNpopQduiKco7LEkt3GHmP14kNo+kI7CW1qWA3A
 CKUw==
X-Forwarded-Encrypted: i=1;
 AL+hErGwWaS8JP5SPLeDACLhBqUF1bcCYy9Tl0IISaZD2zt4qmrXHQAUNQUt+pqyKipukNk3Lrnx7pauSjA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHZHpWGq6JEza9yrqGgY5sk9Pr4pfQ8byyCdTMl04Ikm0QhnBFI
 +0MVAzlMWRPBM8LimGOcf73LB8xEiPTtRruiruoJcHt5pDLlc9zfx2hH
X-Gm-Gg: AZFdTZfGMlfw7tESSAHEMZMnEJUWm+XY07hDpDDeTX0OK4cuOjcvyAHD2BvWfCY++tS
 dNcpjlP2jxJsGcwtJL+D05gRdDID1pWigvPkLBl3jMneoHnCbWKgRsEbRJEWLHgiCFYnV3xBn5F
 TyapTtl6SRr3NTK+3D9QIF9c4OHvBvnjkwHJ/Xcu4avZhTX15QQD83bKWIdOI/SyhUAflbgXYS4
 HX0ePVGT0ZiPbWKrseGHZIZQOJuijmvCH7gJG7qwLfTAN00PJUMs1Bag4lAE1DESQYJ04eiGKm5
 kAmQ/a9B+CIbhKu5PbnNO9I671vnhMba0QmQEo4OhKLcUH4Pu5rGC7huWUK/8I3vf+hooKDWjj6
 LhRFP4iQEEkkieEk41fcJP/mUFrA8vD/DaJlmLgxmah2vkkUtw3R2U3hpVidGeD9Yd44q4o1Kyt
 AOGV42nwgxnm9HsJ9gZVuHN3LPL89mZYH3AdxRNtXmazyYyR7QqV3WPgtsRIROu5ZGV2J+m4Kjz
 ek50/nPsCwP1MMKu0QRtKtpxmblewopI0I5DvAtuDStY7SHJP2P1xh1kyxO0VrRvoLco+efks3L
 H+gk5kuV8fi0pApNKFvgklMVIwAE/0xOt9CmIVL2V6z3JOaZ0LIujdLPm4B2gtRXH2h475DgUnF
 gZNg3JQ46atlEu924bBOvb/LUGxzjHs3QSMsbmYlcIA==
X-Received: by 2002:a05:600c:350c:b0:4bc:1b81:ef5d with SMTP id
 5b1f17b1804b1-4bd92e6a007mr40517165e9.31.1797414824868; 
 Wed, 16 Dec 2026 01:53:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/13] dt-bindings: npu: rockchip, rk3588-rknn-core: Add RK3568
Date: Wed, 16 Dec 2026 10:53:31 +0100
Message-Id: <20261216095343.2504526-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5

