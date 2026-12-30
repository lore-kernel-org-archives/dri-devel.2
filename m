Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B332C606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oInmeEGm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 165FF10E4CD;
	Wed, 30 Dec 2026 16:15:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47B5E10E428
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:15:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A9255619A8;
 Wed, 30 Dec 2026 16:15:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798647302;
 b=k2nPjXhNdRpcY8k6cfRAZMu8em7XoCgUS/KpEWLdiHuC4i5fhBsgrYnexbonIRoZ83Q/
 ITKv8bDdieWUWx9/KKc8u5zaVPqRU1Gbbam/Nphoi9HUxTZwRxOBaKkHx9lVGXkaLr5PM
 5RA5AXAGHs5lImUyUhYareS/WEulxC00oO33U/H/ueVWZwrHyblVMXpwxM5d9eN2zXjOV
 N9RtYJrEV9K6h9CuT+pr6knhPcU5JBrM3OVMcOkzRqLeCtl0l/l5XEDpNRf2OYrrVzdJi
 VFuaewnuPV/8vMRg/WV1QbUe2qw3IRwcVuRU2zAPSwoOlWFNFgINsUsqhcWr6tIJSKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798647302;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=z/MKns6CfQxWznEQHU/ZMb597oOa7QSoKNHrfIA4W4A=;
 b=AICqqmegV8mwtTw15v6J2yO+SE+7YCRe26llKIoJPBGET6lZNZdDJ+IF2aUZFaGYSZ+0
 0EczcZ/t8w5d9Siu3EpQ5as8WYjVrUhr2QvuuXMkPfu7+klDmj9ttgFRctloLPYXYr6oT
 72Mu0ZFtXSSZSDsuJG0qNy88iu4CEtHMJ9V1PJKdkeVQzolmhj1W6JQ32MCmM1lOunrHU
 o+K2a4EQZV159NlaVi3EZcRdeFQFb6mJGjkUUizw2DlQePswwQquK9Mta8VLt/nBDuGaP
 tB8wKj1Y1eaLwkyCvIW5DVVEgrRS+JJaiR/EONM0gutZ8fyknWG+qvNGmGsUyTPKNbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7EB771F000DB;
 Wed, 30 Dec 2026 16:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798647302;
 bh=z/MKns6CfQxWznEQHU/ZMb597oOa7QSoKNHrfIA4W4A=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=oInmeEGmTXQYp/vTX/jnh7a/xEmlZ45BrlcI1J0oESYZBzGIQoIgy2HTEKfRZaWKX
 8h4z5Bto9yrQvi+VmM5hNh9QR7a+VlhXUfssT/ONrrIRVDreLiMuHuizoK8+Dvykrc
 AsQsEmXMcLJWhlXIoUFYv13q4jrMwHCbbSqew1kKCVEoqiUyxTEPKVSVOov2zsWCca
 iB7FlkU8Zy7oakC4E+p7HQWcOG0w5dyie9rmDHAFPdv1uqm87xoYltpPoKvx17pQeL
 Qrf6qeqg6Vo/6XbQyV01AiJ7f+e2g+Bl4FCL/MifGQw0DWunyWOf7m+1J2FtBMOsHL
 J8PrRJqy8GDPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0668B58BC8;
 Wed, 30 Dec 2026 16:15:01 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Wed, 30 Dec 2026 16:15:01 +0000
Subject: [PATCH v5 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-bradfitz-vop2-endpoint-interface-id-v5-2-b5e00755bbb9@danga.com>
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
 Brad Fitzpatrick <brad@danga.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798647300; l=1135;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=xh/1H6oxEA+ZBCsqI6sMlYd3+uAiuY1eFHekIHiZHLY=;
 b=8Ej/WXmw8wGE+NFGkqQwXWRuip/+UimTtVurxviQQDaA+EBkUFHGE0OMQnGHacI9u6sn43r6m
 TonOBkiA3wRAG8sY+SpEHCw8+Ae2H1REteGnF5cQ+xTmHSS3ba9jHyq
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

The LTS revision of the NanoPi R3S is distinct hardware from the original
(FriendlyELEC's comparison shows it gained an HDMI output, a speaker
interface, and a third button), so it gets its own board compatible
for the upcoming board dts.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b163cff..a79d938d361c5 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -364,6 +364,11 @@ properties:
           - const: friendlyarm,nanopi-r3s
           - const: rockchip,rk3566
 
+      - description: FriendlyELEC NanoPi R3S-LTS
+        items:
+          - const: friendlyarm,nanopi-r3s-lts
+          - const: rockchip,rk3566
+
       - description: FriendlyElec NanoPi4 series boards
         items:
           - enum:

-- 
2.43.0


