Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298DB606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqAU/inv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B63B10ED4B;
	Sun, 20 Dec 2026 23:13:27 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A11D10ED34
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:12 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4ebf0a48c3aso2136742f8f.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808391; x=1798413191; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
 b=RqAU/inv6TvI8j7tReum73fNOd8H9plz/EoFk02tOoD8rTkTmYcDjqFXUd9RbVMo5p
 40IgAjXSlxZrIY8jIDf5dc0dDkPvkV4qamRWot/TOkStC7+ylGr/j/O6s7jHLPa6zuDe
 3GliOjrlfJi4cdAu+H9FQe4xOaL+zOHA3r0dyktOC1VpDO/iBvr4+RCHggwz1XQ5wkAa
 zdNZHCKfc8ZTcZvhX4nYAISRlo6VXGpu6EUMh7GBy6x0oPJ0BzE/T+X9WjHmvusQtYh0
 oAN5ZqAFTozvr5fC7Hnjd2uUUdkZkDAvpOwn1ik2uJtSpMjvCkRtO0yakF3zVSI6Hnk0
 ejPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808391; x=1798413191;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
 b=sobZhTsGI9LJ6GAXB0BSpDcxQc+f7daqEOGiAf8vIVatcSPV19WBcH26LbLPg5FwB8
 DsTyRqZy9guhyABG/PasT6ykBHFL4K+fr+3V2bNBhr90P1TvC9PX/eeAo1dAyrZtU7j3
 684GO8m9cdwKqYaCDhl0B6c714Nby3mqcDw6ND2lDr1ZwSApTpF65Q/2ydvYU7sAhdbB
 AvypGVqhhKMcVpZKpleIG/jm6b5AJOhbcyrnPwPwXQvBo0zVQ9fye+cD3HxDmnvgOohl
 S1OWUfO7ywIAZOPtFSDBC0FS4CERfZ21Xa7ZcN7CbZpb7GVy6X+kzhHyxO2l+Xjkce1F
 21gg==
X-Forwarded-Encrypted: i=1;
 AL+hErHbJpNQYg6QoALpPSCZwbpRGwyiir8C2T93TmqHl6qooEROmqC6skEhflF4+yRwLnSZ36db7IXrvHE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE02Ed/KkH8LHUwMNzcH+qTT7AIqCXtPVBsH75AYRcVEelPQnAU
 tW3uggfQw18UucSJeUEYHgxMDbiWbQAcOrAO1AkQ5RTHM0uNySFCikc2
X-Gm-Gg: AZFdTZdj2x1mSLXYwP4VWtlm6ZdzmfeGMnjcvMFOZBuJ/3NaMaWUtMAMMAgDl/vqa6x
 gkEBsDkshpqt/z1sRvIZklD0HZJkHn5m8VFGxW8sKWh1jTYB92n66G3eLLgtQBhAmxsGSh05hBz
 zYIf0S6zbTQbF5FhGMn9xbxU9U68pgyMpbmqeH1RBNH9A+Uofb5InLrWrCDvarAjMTtLveWBBS+
 ljlVOubcJQTL3VsExm7I+feikG69tMRLNrxfPtkOyZgvWmbrZko98JNJVqfi+XtFnTj1eYXo05T
 3+06hxenoGRl1oOj5Ta6oDqRen+/NuoyXE53rphpHiT/n+kmv8h2xLuhO6GldUeMouFDDlof3KD
 RCfsbFx9EjdqNfrKE2xkO4q0VYyXF/GqiBjKjQxGvSQ956aa3Eyt0h0oJFQKPr23I7aQhITRUSP
 lEnABm/myY67VxCkpjcONFXpgLDsIL+ayIPaYg/U3h6zmliF3vPqS9sf7tbUuPms9CjMPbOn9vG
 gPBJAF7wSHXxY03r+KdX2IPTKwduAzJEZep9I9ikOsTovNL/5XX/QipMYouBRPh4q83obKhEgih
 VgFvX7obcJz7m/WRX1f/r4ZPpLPlp6Lh1+TeNN+7L/m/tAxVaPbHoPMr3maKUd3QZfaMcWC4xJT
 IxUI042zyVy1DXiTpq8m8kMZOkGktfaKyISh7QI2JimCkMw==
X-Received: by 2002:a05:6000:4519:10b0:4ef:83b3:fc0f with SMTP id
 ffacd0b85a97d-4ef83b401e6mr4271165f8f.47.1797808390545; 
 Sun, 20 Dec 2026 15:13:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:10 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v9 01/13] dt-bindings: npu: rockchip,
 rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 00:12:56 +0100
Message-Id: <20261220231308.40951-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

Acked-by: Conor Dooley <conor.dooley@microchip.com>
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

