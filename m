Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EE6606A33E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlwMgoss
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B11110FDB6;
	Wed, 16 Dec 2026 08:12:02 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F2D51124C4
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:48 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so976219f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408706; x=1798013506; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
 b=zlwMgossYG/TOczT+rbS0+tHvHYVlhpKeKjphI/tLEwcmQf1OJjaw6boPLJTc3ndyv
 nRSW5Q5OVPnGkGgeHzAU/ijnVXjm9Fyt3M1mNSmERgVhVxrlcavhtC5QVhEM1CxEr9K1
 dd85qRfkSKLZJ60gl4oiOt5p7QczInLUa4r68h+T/toRi0252qLOm3XhttS0IypbLcdB
 ad4NrO40VWgq3bikKPYUu1PnAc4f4j7oWsoddP/77qowoykIW8flFZetONRKWD/le6aL
 n8BjMp4LDlc5cmZIkav+dfTN/eL8ixePR84HT1qJDc1M79U64n3zV+UA/XkISBbJ9VyW
 pwhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408706; x=1798013506;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LgvDFXNotNwR8xMZLmaQlgGmmWcCKizwzx1EBgGun2E=;
 b=2zAP7+kLvJ3NC2Yf0RqDczNfwlMOap+yq9zNbIepYfazYoGs9Ma3A3RLjVtVK1KAw6
 Gd2TxTZg1rxpfMV7XlXzI8nAvR/Te4dLiNBWoYt8POCTNjnJ+oSRhgaqGw0QVRNfScRq
 00ffWcELFGvNc/Fw5GrWbJAkr4lYVp5gQhUcx3KKHBpKbzZeCaTt0KJ24zxagrnUo/7m
 v4S3FrYP51OV/6RK3nz2V9cGR3JcGBqI8TSm0redp6wsP6cpH35g2gfpAa0mjlXoSyt6
 DdH3YdAUcPukve7ghyDBkN/IhonkeiXEUHG4h5AkTcmDxEllvUIRELoKBQPMaPLxVtrm
 VKEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE5toA0TFDpDE1MBKFizjWEw3NlsejV9WmWxhciuihTD2Rk/NRuxCiaX40mN9HiAgJ41CatTEoWPqM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG37r77o+9s134ytXR8VPoWO6h0oe1hvL5r7aVVyCylNPo2zJkn
 8boJu4RqF22FxStacpE1zkXuVppcvIkA605zXk14v8cBj3IdF5FCzpOE
X-Gm-Gg: AZFdTZeLRjxOM/MEEq+hA+6fovTdW2vLJzKd55Hl2dEqZZTsPTU90vxmvGQGwSa9q1f
 /LNlniDC7UlTqoBgOKn3PYfGskaB5HmdiDPB5b0AZmteotQHqqHVJm69e6mY3Eqjt0eVJXxOY/b
 0/6QjAWsPTV0fiHdZrnl1K+gvAhKALSJHud1jQx7OMSfxzQusZt2mgTMG7PGsuuSwAIYFcmJROL
 G5bniYEFqqwN8+xehPpVwjshFzPOVZGtTgk94hmET2mbdJF8IbAifrXiqyrxRTXjQM3CR6qE9YE
 DbhJ8eg4xz790AzzJo5Dd7W/wQX1VnAwKx6aS06HYc8BOYJVubBPjy/GVhrCWGNqHlmdenJkTk1
 TMVKJmwyC6GuSjg9mkYS8EVwzegZVQdQcbbD+6Ap80f5xNxFVfV2mteLsuoAg66D0dZdXlBb5hS
 sKgLaBYLn4U3L+MaD+sLXoSePEv8umQK6XBt6Lmd9vS4pqI8Z9zp33M20s1XNIHangLY2iOAlOo
 cLb2NNK/upwIbq9UBdm/DKHjgyswvPNYZUl8Np5Vr6Ie3ybsICfDNSMwV7rqhAyckvd0mK3tYgo
 PvuCPvA2cYOSX/jgVa1cQK3DaFmdsxGerlS0KeIUcJJo3ZFcSE8/yPG/D0waKz9rmddkKq02Ip4
 qBPY1LUndJOTXjm8cNq9J
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id
 ffacd0b85a97d-4ea5ccbf6bamr3149408f8f.13.1797408706186; 
 Wed, 16 Dec 2026 00:11:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:45 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 01/13] dt-bindings: npu: rockchip, rk3588-rknn-core: Add RK3568
Date: Wed, 16 Dec 2026 09:11:31 +0100
Message-Id: <20261216081143.2332759-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../npu/rockchip,rk3588-rknn-core.yaml        | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..a0207b76a 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,25 @@ required:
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
+      not:
+        required:
+          - sram-supply
 
 additionalProperties: false
 
-- 
2.39.5

