Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A175606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFhZwE6+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9FBA10E070;
	Wed, 30 Dec 2026 16:15:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E109C10E283
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:15:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3FD48619A6;
 Wed, 30 Dec 2026 16:15:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798647302;
 b=nE08Lm9+oLgEQv9yjzBCvbDkrUhuzoTGWGt4rGDxjgKVgy8P3NfFjWkgYRf9e5qh/tAb
 +u6NQ4zcYtULi8LMDiNdFXF9RK7EYq8Lo7c/osnKIMBK275MmIXHA5GgQzDUuLcvax5tE
 mY0bMZGucMFUrM0fyj6WUUBDN6MuLuD+wOPVFpC0uQKEvTedOVwcrZrvlxjEDExDy9p5w
 yLF5r0tBGqqh9D6oZe9TfgX9arzb9rxLFWMDLRhSJ3YIkMCo2DnRgQrUnQiHmFbY3blym
 zEuhD9smPaeVT7bTJoxSSc+echAstJHLuJX87X4a0sx7mgFSkCD8kRrNQYwZf00g7jA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798647302;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=IE0u2cHnaeKjK17BKgmF610ciAl17Otcx6UGvD5DZBo=;
 b=03RvGa+ruRS3m0sJaVnDc2qZ76OnIBSHmTACjEmBCIMleKEyXfumCUX0fxcwud/woCBM
 DDWrvS9CR3wTpM6XCQGQJgVq71mkapxHNFveBPLNCx3pYPbbkLGKYwASuTEpUs5wf7UUn
 DHUcrA1WwrM6GVNfnrXb6LEi8SBcjlFfs6hAa3CPoZ5JcyRRcKlUilC8qagDhLHp6aplA
 H7FaEDCr0nu1f+fol6AoEhtjvERuJBx/q9oomd3la4XQJH0I47N5JgI5+Q5YYO8DtdnFV
 FwhP/zWaHKXX3x76ECggPuuaOWtXejdqogJjcV50jUwLoMy605VhttNM985eHTUpYHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 39C9D1F000DA;
 Wed, 30 Dec 2026 16:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798647301;
 bh=IE0u2cHnaeKjK17BKgmF610ciAl17Otcx6UGvD5DZBo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=GFhZwE6+tOJUhWsJH2mnYEABtaRQ4KhEAbHgSzr/iqFOMpAv3jbY0Q4N+c4rhWtHF
 sPZOdHTU/mHLwAziNDFBadnjr7qKg8M19/4mI78VEdDNYArsWcDNU3zsAcI7C4bVWE
 InvwiijAdt06mzQWzkyWr+qFs6alUJP2Ql3ST42m9D1044GvJNuvChPDiBKSbIpfCg
 h6zWyM7WAv/Sksy447cynkLPB7yx5MIY3+LEm6Uw2xALauiplueAllgABBPsPM/r5S
 u6tOLu7mHDicSjsTD1P7hkamEBqzgLDxHVhZD7qbowsWz1oYzZjXzGtcLSxj9hwxun
 s/xE1nDFEmCdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B33B658BC4;
 Wed, 30 Dec 2026 16:15:00 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Wed, 30 Dec 2026 16:15:00 +0000
Subject: [PATCH v5 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-bradfitz-vop2-endpoint-interface-id-v5-1-b5e00755bbb9@danga.com>
References: <20261230-bradfitz-vop2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com>
In-Reply-To: <20261230-bradfitz-vop2-endpoint-interface-id-v5-0-b5e00755bbb9@danga.com>
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798647300; l=1861;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=dJZQO9h86KZ1g6wG6sB7sABlkN35S8IQdbiblD0d7eE=;
 b=+xXVyB3Y4uWshPg8WptVkTReve3gbQ9sQ8qQ/VF19LwNqmvEbSABfVda0mJ4plLK2oWXPskDJ
 nnGkIndoi55CC2xtpimapFDKuopdeyOdfgPRZnCn/gCu5I3+DRtPWiz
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
reg = <0> instead of the interface id. It had passed dtbs_check, but at
runtime the interface mux was never programmed and instead I was left
debugging a mysterious port mux done timeouts and flip_done warnings
that look like a VOP2 timing bug.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
 .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..0ad3a7ba79425 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -112,6 +112,19 @@ properties:
         $ref: /schemas/graph.yaml#/properties/port
         description: Output endpoint of VP0/1/2/3.
 
+        patternProperties:
+          "^endpoint(@[0-9a-f]+)?$":
+            $ref: /schemas/graph.yaml#/properties/endpoint
+            description: |
+              The reg value is the VOP2 output interface id, one of the
+              ROCKCHIP_VOP2_EP_* defines from
+              dt-bindings/soc/rockchip,vop2.h.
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


