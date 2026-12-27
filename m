Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E766606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 15:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qj/0p2NH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 683D110E698;
	Sun, 27 Dec 2026 15:29:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C35F10E395
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 15:29:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2B98C441B6;
 Sun, 27 Dec 2026 15:29:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798385392;
 b=yIpb60vtF5tjFQKx7s447LUipU8th5BSxM6aGx0LcxwWNNLxP3lU+jNIomCfPoVGqlLX
 eYW6plUx+oMcvJ/Wx2Hb762OL7wO2JAg5DGsVUw0KrOqdBLdwkarGZoEVhTG4UqBr1/42
 k3gXDufuBGJi4L0PdKDVlYKrnKroh9Qg+O0isKnAKEyMUWcKJsvvlMp7G2W3IAlqQIasO
 yYbTVoFYwptP8/yq9lXNIWwflYDHNj6VbPxF0dW0vHi98Ivpe8bUZD+dqnVlcFyZZ4eaj
 wHO1gAOfAQPFM/a4DDgMUu2VAFnpv5y9X1IwZBvs6bCy7LR6BZShNZ8LZeBCA3A/87w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798385392;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=vrvLaL2PfT1ifFA3Frao0jNKqXjUjtSDr6ny4qvi7ls=;
 b=nnK4kgEY/Y63TNIjz3fFNE8MGgJS1GuMa1Y3gJujJeAdqL2vqp3Qd3t1k+V3eMXbuJ8m
 TcBEOgDEstaQrdvLV3nS04y4sUti+Fe/C+i0qwM/yqtOl1ftHa8F3AcESdWgravqKNuNs
 RZBz6WXRzLgoo94Z8oHUaZnK7sLzYN2pWDSRFGuYveLHPnfkNbdDvlhtGp786tQcKoWpJ
 vNb8HMLQDd8MhVmD4+8G2K2XYaRnhk7j1tgI+6fw1AxW2Oed8PPtVgYxArFLLwLiMgtFQ
 j8NsczwZUjwSs8hwI1YWxmKbKapZRUfRB8qhat5PkqT/BE02KFkFHASX29YzHf4w4HQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 518951F000D9;
 Sun, 27 Dec 2026 15:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798385392;
 bh=vrvLaL2PfT1ifFA3Frao0jNKqXjUjtSDr6ny4qvi7ls=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Qj/0p2NHYESbwBRb37smwpwWWlQ38sAXkqQZ4lMdRlLvy4qFKjE9SMKgLtEQKlJj6
 dw213Frjz7MnHEO8IA+NVtRJeH0Qb86dcqB2r6ubbpo24PwsAas/jLX1nR7+t4rok7
 Ymc4WuFTgFsh/B9m+gcQ1bW7s/U826q8Flt+OnC4kismI2CotvJ5j7+mByDb5Yvhyu
 YnRhg0X/DMuvMFjTqHpdVcG8p3nW4wMYWFvqeJwpeXzvzd2k8CJiCdWlXynpLQOKgK
 /sfWM2c6EII/4lkFH0kPE8L0URw185ZDBRloNibGfY5+bc+LWEMJzVfl92P0QcNxLb
 FlixgZs5u1HtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D355D5811D;
 Sun, 27 Dec 2026 15:29:50 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Sun, 27 Dec 2026 15:29:51 +0000
Subject: [PATCH 1/2] dt-bindings: display: vop2: require the output
 interface id in port endpoints
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v1-1-e8f250e11f17@danga.com>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Shawn Lin <shawn.lin@rock-chips.com>, Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798385390; l=2326;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=I6wK3HW/U28Dntnvz98xV4NmUjtA6+Qp+3wT6d9JCNc=;
 b=rSgHQ5AYsR+deUwyLNMkviGpmEItU8TuDQ6knAJwLsthq9pMRlk5QMLC6j+++EyISKP2B00eG
 wy8t6LzLMLxBzr4M9wa+PPqJVVr+ZvDNEiNHLbmSXm3tJ9cgXuq9Cgh
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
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
Reply-To: brad@danga.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brad Fitzpatrick <brad@danga.com>

The reg of an endpoint under a VOP2 video port is the output interface
id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
parses it to decide which interface mux to program, and id 0 is not a
valid interface.

The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
endpoints, so I wired it up myself and got the vp0 endpoint wrong:
reg = <0> instead of the interface id. It passes dtbs_check, but at
runtime the interface mux is never programmed and the real cause hides
behind "Invalid interface id 0 on vp0" followed by port mux done
timeouts and flip_done warnings that look like a VOP2 timing bug.

I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
a vop2.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
 .../bindings/display/rockchip/rockchip-vop2.yaml       | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..4805b4a49e7f7 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -112,6 +112,24 @@ properties:
         $ref: /schemas/graph.yaml#/properties/port
         description: Output endpoint of VP0/1/2/3.
 
+        patternProperties:
+          "^endpoint(@[0-9a-f]+)?$":
+            $ref: /schemas/graph.yaml#/properties/endpoint
+            description: |
+              Connection to one of the VOP2 output interfaces. The reg
+              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
+              defines from dt-bindings/soc/rockchip,vop2.h, and not an
+              endpoint index: the rockchip DRM code parses it to decide
+              which interface mux to program. Interface id 0 is not
+              valid, and a missing reg parses as 0, so both leave the
+              interface never enabled behind a misleading port mux
+              timeout.
+            properties:
+              reg:
+                minimum: 1
+            required:
+              - reg
+
     required:
       - port@0
 

-- 
2.43.0


