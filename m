Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB3A606A682
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gi5Q1EH5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A945D10EE27;
	Mon,  7 Dec 2026 14:17:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6DF310E58E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 14:17:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D042F451A5;
 Mon,  7 Dec 2026 14:17:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796653023;
 b=VqdqYDZZNmbsve36bGP6TfVBT76kkkdlMm9xWBYSfqx4xH3RmYCvH1samEg00BUcuoBZ
 5sKMdo1F6JwZ/P/8Dv8xOQY5n4+3hEn+LRTGt2JkvKEwHeVzplqyrW2vjLEl+mP97apxe
 YuuwOynPMC9rliN1djdlgI+Qu50fS6/LmEkopnzevUMQTZzK+c2CHxLVTsmHnFNcpFPLV
 Wz9FT2J5SDLhFaSD8aqMX9bLG3euzwujXZlWxpOa7U4qWv4D65l7CkZFbIluEV4/21FCH
 5Fb2o8YOPQOPrJKT4Z+M0/fyQ8GhSl2qIg7Y3g3Z8ze1mAwPfQcFxbdv0vNT6lmfjhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796653023;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=sffK4KZgOXwZBHx6nmbRwhcejN9+2agzBtRw3kBScNY=;
 b=1+DjXwCQBcF6ph2PQ5icbPpdAQ+urRamuNiJkf+MzWCrujNcXF0PvSkjBDLmZdPy92+F
 0WSjG5MyjtraDf/Ie5HsqbEwFGv8wwE2+5NPmox5GfyOKgVkFmwKx6UXfOh/J8vPYZ8se
 PWzxeT6ePTYZRxiJSyY5LkVXZat0sdE1uZF5cGlME1eRilEAZtF/z91m9vlm+4aIWV0vD
 RZv9qR7gFE+/dWtMnraRe1Y1m0IUW7CoPXrV3qHbvd17Hqh9RP8VlL777cFztp+nGStqY
 d+Ht2ltbvPNSs/Hdtt+EKTi0/LFyiEvGcLxI/8sj3sGRWTO40LAEYjHxyhVgjRxulfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2C2961F00A11;
 Mon,  7 Dec 2026 14:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796653023;
 bh=sffK4KZgOXwZBHx6nmbRwhcejN9+2agzBtRw3kBScNY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=gi5Q1EH5+PFwGXcxDzxUJXWSlz7PArs9uoGGFv9uQyqeDWf1LLx8pBQvApGGA3WvO
 PAt2BBF5qwP36a3X7O3kg9FOKhNiHzfvF14AhakH4QfUAmLZADh6tr+upWAoSIB73R
 +09OF0PTO6LPivZGN9jy2xRqeCMtcP5EqOUcE5ja7ah4ytmyXlrBkuTwzn/81K/e/z
 wo66kvEbX2IeqHjnPzvO5z2ldbN/ErlUq52+R9saBadzuI81JVkOCOUEqDADuIWXk7
 UEvtZN36T0fiWsekinnmlGFfLK9D46ZjOjtR0xyaWSUOPAhnitfeTd6ULZC0dNL/FY
 SlSMbH3/elZdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AD2CC50D6A;
 Mon,  7 Dec 2026 14:17:02 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?=
 <devnull+me.dawidwrobel.com@kernel.org>
Date: Mon, 07 Dec 2026 15:16:56 +0100
Subject: [PATCH v5 1/3] dt-bindings: display: panel: novatek,nt36523: add
 the Mi Pad 5 Pro 5G panel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-sm8250-xiaomi-enuma-v5-1-6cac04b7cb58@dawidwrobel.com>
References: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
In-Reply-To: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1225; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=Ey/jhIR5yOsA1qck4RWHlD0dxU1yOjKgKa2nbGW9qWE=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL7b978KOLkRbP069ndaXXZix1VcspKAmdYf8xbWZem
 8kTCZmujlIWBjEuBlkxRRa9tKA9VsEvv7978TscZg4rE8gQBi5OAZhI3TpGhrNvgyT1NL57iB1V
 /unIvIq5IyB2z8vazjOSSvP+6cQbT2P4Z3I2MfPNlLlPk3yESg+fUuQ+tbFsnqTzVN87hjt+eS8
 9zgMA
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dawid Wróbel <me@dawidwrobel.com>

The Xiaomi Mi Pad 5 Pro 5G (enuma) ships the same CSOT panel as the Mi
Pad 5 Pro (elish), so it falls back to the elish compatible. Give it a
device-specific one in front, so a later difference does not need a
device tree change.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml
index b9300a1f2646..2f3f34d08f29 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36523.yaml
@@ -22,6 +22,10 @@ properties:
               - xiaomi,elish-boe-nt36523
               - xiaomi,elish-csot-nt36523
           - const: novatek,nt36523
+      - items:
+          - const: xiaomi,enuma-csot-nt36523
+          - const: xiaomi,elish-csot-nt36523
+          - const: novatek,nt36523
       - items:
           - enum:
               - lenovo,j606f-boe-nt36523w

-- 
2.56.1


