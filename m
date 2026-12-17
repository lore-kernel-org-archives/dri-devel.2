Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A58606A33D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tlq7N/1p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57DC610EE86;
	Thu, 17 Dec 2026 00:17:50 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C212710EA65
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:39 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-491846221ffso75084f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466658; x=1798071458; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
 b=Tlq7N/1pCPxbIbSvy7YCRQ8QjVxfT7RWnnWDDbYNndwvAz5OTxS8jkk2TueP9IXK7o
 7ibCqRAaRDXeedHD1lvm/j5CutmNozrd1lo6wqpSQi0H3OqvWavGikDG5PiLRRcsPehu
 yNGili0YHMq0StGvHG3tljwGJAGSRL8O1EF1ml4z3+rIJIimJhan6SxICrXun2ebQhf2
 a6+Erbl3P/H9G0SkURGUCkff1XTB6TGHBxLcaANg6e602XZXadxXvXjGc0cpzGkcgOO7
 vUaDaj6RiYDEfXSTnxhbHHSWUgTrW6WUWVXmdvhKLO3PW0gtqYT3xAbVei9HXO7Q7/+q
 lEgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466658; x=1798071458;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
 b=0Ew0A0TfJ8oaLXYlMES+AQBFTsnChknqQPd6j0+hJsX2f5fc0fCni7mvJbEHy8FbeX
 K7B+x7e9h6adCCeOB2IY9seSCraKbf4yVx9VYT3E+uw8O+MqkHIWJkZSGiAVsb0JTU6A
 CTqEV/tK4QRfY6kzupaxKaoImMc/vyC8INgUZcr7I3cUhHQT1a2bxdN3AQ0YcyvSiWIA
 mKmrD4FSEEOfw2VkSypuBAk1CddfHiSIuNEZOK6/3cEwvv3LUGd1MRH8+fvoLzeado1g
 RlYw7kbh99N+ag+c+EoyLPy/qpYx3a2TStmi0rkUF/flCbKBJkzGYB1I6KdkqphO2Qab
 zjxA==
X-Forwarded-Encrypted: i=1;
 AL+hErEH9JcM7hceJxgSoxt4x2m3bJltus6vF1PWo1V82Ch8M0NZwiYHnM3knZUa5oVDB2I5QZJ4mtgb4oM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHnubNDoHHKqAJIuHbhBHu+RZsunUBwQ0LO0AAAUlHUpWvg45nK
 X2Yen6Qhk+IgkuGzbo9GI7/FkEU9DdeIq1+JaHr5WaKXyimR5Wx+4UFQJXCXP1nm
X-Gm-Gg: AZFdTZfFYHtAaxuJ1HCNZ2itYfULyYOfXACPYh/s4PuWQUePsVQXG2XaMkmIup31uO0
 eoLiTZauZX1vPAH5l9Gt90qTfnlgAyvFanukb89yTLB5gSQv3GV/HYPav0gzg58yGU50RpR0GcE
 zI07izsd/yndMbmmoQgXmuGbhriCU3jTYBQ5YObdZ3EIWsEhnQ/XQ5NUFByyHbEpdijTw0ByaR1
 XGPRTy1jUeUrdbIcZngRWvVm/CdQxj+iJfjcalrk6QHGj5XGxM4amhFPb22RGesR3UBbJPlfKD7
 g8pHdLWZmnYrzqf2c60lx9CeY+K2lVTt759yrrYRP7TnjyOWeehAcZ61wYHgSJFD2JtR48THh0B
 OMfunMSc+kfhjHmJJs5RWzygHg0eYO3wB9C+yZ+4tELSkMqe7AZaIKQffvo/kVtusuwOEsZXRnP
 dpopU4RyWcEtIkkErFNTDHD/a0eQW8MRTPTwiMSVSSj9xH9UVNOTTKTPT7ygv3v1AFQl9yt0r2K
 Bjb9dqmd/C6yaoQ/f9mngpWChvZBsf5Urpg7wrVq34TsEIazY+P9ZUeLTPn6jC96KvbvvCXHZFB
 cZ8STb3RuRFEys0P5O55nqa0SedR4sFAbLhFDCo3GWW84Ehuo0rl2vIyIPngODIJYQk/iMNCefA
 NC/D8DPcYDA1Pe4IvZ13ugGyV
X-Received: by 2002:a05:6000:607:b0:4a5:b0ea:3f5c with SMTP id
 ffacd0b85a97d-4ec1b30f013mr274876f8f.2.1797466657981; 
 Wed, 16 Dec 2026 16:17:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:37 -0800 (PST)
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
Subject: [PATCH v8 01/13] dt-bindings: npu: rockchip,
 rk3588-rknn-core: Add RK3568
Date: Thu, 17 Dec 2026 01:17:23 +0100
Message-Id: <20261217001735.3242899-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

