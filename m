Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857A6606A693
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rszbbDS4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4096010FD7D;
	Tue, 15 Dec 2026 10:43:50 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B059C10FD6A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:39 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-48e47347279so429806f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331418; x=1797936218; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
 b=rszbbDS4y7MCxsL2AYKvrzDNLjTfpTVNCJlRCjJyDUeeB7oqCNUaQdXVSgTGiAFEtx
 Is/5E77MfJp9TrFLqPk3InR5PKbR/ZU9BFoPY/H5AsgeQobEGxiujD8obWd3EqtOMuji
 jo/tWt8Kzqq9Gpn3Kzy6ijmcwX+JkxM6bg+gYXWhAir08vvPEdSvFdtGN33ffall51sB
 c3dqGmx4F07O7Z3SMKSGDYeYjy6NvobRxf08pJQCSVZrmalEW1DWoWeztM5sOQIlqNCn
 iz+ZGGc/8wVXmlsr+ZnQqpLM5u6g6h/XlcizivmQOhqPyRRjWcLtr09Ey3DEy5OIUPyY
 9uKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331418; x=1797936218;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iE5xcsoVVsytthIWQaHujzKHqs17WbV1mfxRGdBGHlo=;
 b=BWeNmROgqAKicT9a9TYovzoE0Z/yPHxg2S8RDbgxzar9kO9Tgqs2jQ5ixQT2IP1mAg
 Tv2+e27ZL0Cn3sis99nhVfSppzKkZ0DtFYNW+aghu0lBe0uNqfiIvcssaV6c/fm4aLEP
 EZYUwUs9k35eW2gDvDMcZ1qvK8PrzKhIVs2ncsOZZbi8fQoY24qXYxRV/iMoBEQPjqmF
 WrDjBustv+cLXHKDzm+UimNhFEncGRbPk+RpjI9Zmf78IPxeQ59YlvgeFN6FNkPvqJX7
 cezyXhMx1+z783xWCRmyMi+blTbepveliUuWTxWfdXmKk/Mm4b1TXHDV+qbNtQFm2R2F
 ph1g==
X-Forwarded-Encrypted: i=1;
 AL+hErFk78Fr4rvZR+IO+ft/uZ5R58GXukJyDxmFPdKTOm4MtMOOrdiOmL0aMsaG47OxVMaoSynKp3D89Fc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHAI/lD3iCdE42/i1HMoumq2Rrt2qTmyHBY700W5llwCZlafXgd
 9dORPsM8TJtpzpd+m/tANzc/JD+DrMteEwGFxkZ5pEbFmT59ds2ddMK9
X-Gm-Gg: AZFdTZeIBHvQKCTQ+vv0waLSXpO3juC9Qp+vfQ07Eo+qe3CmHHmN89LbIFIKRQpo63V
 OrD8kQKW0A2hqjbxVUwqj6t5sIPnut8GJc/5rTgLBvA6uBoAMCtfxZ7vpizJZcuuiuw6iI5reqa
 j3I4cg/i7IhwHZ1UFB3GrWhZE+OpTdIrEGA9tlu27CXz99f5gtWDE5uaWn4q7iLoCivrfV+K8DI
 XOzpR6l62iadytZA8xyg4fc9Ao1y6Yyk0Vbp6rPBLlFhh3CK/tFo2DTL0qezuzeicBbQ+gBV2c9
 fnm5F94qct9c7veexIyQVPS6pF9YPXdn/lgnOHCs0BuUaiEkKSpp8oBh9aKBjHU8mWnHcre0Q6g
 20usAu5JylMAD7ACBnKH/3EowM/kL/I+6aFAPEnGVMsMlAQN1L/mx2xYp98B+h2OBSGdIf3S+bg
 gNfl+UqYRR05IoHRgVWMNguNIbbns2QbdbqOn0bMoBTR0zioEXGSzGbLbgVn6MQ9/LtwQ/amPsZ
 uQMC6084o+mxdNtx0o+xJ1rUApUypY/zyFuR8sNpn9VBsFgM0IPJeRZoSEAmAhJ4tcqBo7llV+/
 YybtCiQOvsS5keHoDhjEzDbuP8njLYss7d3VRrhYx9etfaQfohRJB0i/Ze7HIM0sA6OacLv8NOw
 =
X-Received: by 2002:a05:6000:420e:b0:4e8:9fe2:c825 with SMTP id
 ffacd0b85a97d-4e89fe2d036mr6357286f8f.37.1797331417872; 
 Tue, 15 Dec 2026 02:43:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:37 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 06/15] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
Date: Tue, 15 Dec 2026 11:43:23 +0100
Message-Id: <20261215104332.1959585-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

 RK3568

The RK3568 carries a single core of the same NVDLA-derived NPU IP as the
RK3588.  Add its compatible.

On RK3568 the NPU NOC bus-idle and power gating are controlled through the
system PMU rather than a dedicated register block, so add a rockchip,pmu
phandle to that syscon.  The RK3568 NPU has no dedicated SRAM rail, so
sram-supply is required only on RK3588.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 27 ++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..fac807db6 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -50,6 +51,13 @@ properties:
 
   npu-supply: true
 
+  rockchip,pmu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the PMU syscon.  On RK3568 the NPU's NOC bus-idle and
+      power gating are controlled through the PMU; this points to that
+      syscon so those registers can be reached.
+
   power-domains:
     maxItems: 1
 
@@ -75,7 +83,24 @@ required:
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
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3568-rknn-core
+    then:
+      required:
+        - rockchip,pmu
 
 additionalProperties: false
 
-- 
2.39.5

