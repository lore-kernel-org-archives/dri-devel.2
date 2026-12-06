Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BC2606A699
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 20:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0jUKyDH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33A2410E425;
	Sun,  6 Dec 2026 20:24:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14B3510EA0F
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 20:24:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F259E44DDF;
 Sun,  6 Dec 2026 20:24:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796588678;
 b=WhGIZyTBa9W4NNQ0ZYNX+rknckunIaPCM5tlJ6KRPgfq9Ys848gm9Gw64Cz44exVhhqt
 aUk+DyGkvE1glZ+6g63q03Q4a+8MYdzuH9peGpITcTnlMWwmimn5EGb6Ngua4x649DLz3
 ZIdcZteqIIElz2FOLoBsOwwJjWN0zaBnAb+zO9I7kXuLpsbMVmUvxtEbYiu/C6tI4FSiP
 nGaZ2vFlUS1amumsoOnKab2H6YCalQPowtZFSU+tku4NMmE915HgvrwgjI6TH+b0oz4Ku
 Ta2k5Q0ogk2pCHdCJUUgwP24OENjA78G/UchCHSNEJKyNSLqd1OAT1DwFZL29FbHXdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796588678;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=BMvbJOOJDXrMjja5J6BBJtfGfDGS7+KvEGhTVf/63bw=;
 b=Ah7Y4S1w4GHz/sJ12frUHj2ypjsNEKbU8VIhXteX7s12Y+0gYy4ZnwTEoyi/KtwKWA/V
 mDTwaAFcoJpp1CYmJoFO0zq7kxKObd0NdHMmV3A4RrhaY8luAtVygYCcVrFp2wc9kWvLo
 K30LG/bfFp1KLQ3GXnDC77ZIQV/uAObG1/AZryxEgS3wVEpMxNphhY613wJ2s2Fig6Vux
 L6A69Oz629qZPg2lnpejWIn3YtIC3/tH8ZSr0geD7eVJNQlLDiabLLHLVXwNECiqnRjeO
 jGNrEfWZpG5IhTC7vg/UjD1qVPBzUgqaMicmAMr3WjgIiAJWRzEXQTRjeX7e3hdbbBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4559D1F00A10;
 Sun,  6 Dec 2026 20:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796588678;
 bh=BMvbJOOJDXrMjja5J6BBJtfGfDGS7+KvEGhTVf/63bw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=h0jUKyDHOfE+tGmg/99CTBwcuY7kKHhWh7Ykh4uzCtClHU5JZr9VwBQJ4sJ8lHWCL
 aj+0kLb8Yp/WYh7n5C9+MyjwFdVOLAjgEGHVWcywkj/rH6EALzeU0FoTxzANTxRzT+
 ca522mBpEtPv1e0dFVMw6kJelEpNW9jkA/xJeY65DMtRQZ5xwK6IYZ511mk4gIAfjN
 78yhVcipASnAkY8ujOtC5wZXEE+16dK0PqaW4gtp6IFBWfubeTB47IBBSbMgEuOKOw
 lFRRV9zLo7Fhh6Sdz97EjBiHPThcPE/w9Q6kpjJvD2ncmLIFfRmYePYlBb/5M0aCFC
 aQrTOI7heI90A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C9C9050917;
 Sun,  6 Dec 2026 20:24:37 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?=
 <devnull+me.dawidwrobel.com@kernel.org>
Date: Sun, 06 Dec 2026 21:24:14 +0100
Subject: [PATCH v4 2/3] dt-bindings: arm: qcom: add the Xiaomi Mi Pad 5 Pro 5G
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-sm8250-xiaomi-enuma-v4-2-1128494edd0e@dawidwrobel.com>
References: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
In-Reply-To: <20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=967; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=C8nOzdktGc+QOV6KIjH5WmD+j+KJrT916aV86bNGbe8=;
 b=kA0DAAoWynV8R6nV7u0ByyZiAGsVxITIPu3gkrS4SqAt+JX0HRYBEhvcSpybZqZXU62R3FV4B
 4h1BAAWCgAdFiEELmZSvDpT6ffu6PtXynV8R6nV7u0FAmsVxIQACgkQynV8R6nV7u3rdgEAxR8E
 0T3yGZXL7LP1RuvxFWN7YMCgpwpkMK6i8ZoxQVoBAPuAAVEjq/2jiDevcCxHkXOqMSOpHwq75Zq
 CuIRF+pEJ
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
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
Reply-To: me@dawidwrobel.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dawid Wróbel <me@dawidwrobel.com>

The Mi Pad 5 Pro 5G (enuma) is the modem-equipped variant of the Mi Pad
5 Pro (elish) and shares its board design, so it falls back to the elish
compatible.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 23d12e07e20f..872c5b49816f 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1200,6 +1200,11 @@ properties:
           - const: xiaomi,elish
           - const: qcom,sm8250
 
+      - items:
+          - const: xiaomi,enuma
+          - const: xiaomi,elish
+          - const: qcom,sm8250
+
       - items:
           - enum:
               - microsoft,surface-duo2

-- 
2.56.1


