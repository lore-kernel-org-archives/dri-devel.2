Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C754C606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dk5wAzne
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4413110EBF5;
	Tue, 29 Dec 2026 17:46:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97EDF10F4C0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:46:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7D15644273;
 Tue, 29 Dec 2026 17:46:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798566408;
 b=o3mjh8LWMRw+S/ekJmnAnzQbFQlqR7kjRNWlx4Ip7HiMy4+YFAKjt7YrWDgR+gdJzvIi
 zqEInADwVevCGjzl4XXbZjBk9zCtDHYRD+3pjfXREYMwILZus0F7LTbIvwN65w0HCliBD
 ix2Nn+S0yJojmZbB+pmA7+gw1TgIDgkrV49PGRYiaFEfandde0Ef+UXDIKPR30sYz4+9f
 LMwn0MTw/jlGCXzJnuntrrCUXPvjYOmTC8t1lg7kBNMO2oQ28kdZv8Pln7URWRCCqYHM3
 yieoBCQ1S9T+a7CPLERUXisbtp7AQ/ocubqjdckBBTev6fOsEwKPsNpCr5xhLBhXlwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798566408;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=z/MKns6CfQxWznEQHU/ZMb597oOa7QSoKNHrfIA4W4A=;
 b=LJE8zelTZ2365RRTcGEJmZjpTd+NjUbkYHwA/IzLtIMvbJTZUCw8G/8C3NKnACYXZG/y
 TeiOipOZWw5iezEFtPJLVa1yxjgjxwbWJdFVZwZTkTf/xet/6qNdaSOk+GKdEs+6wdcQO
 Q2h1JyIaJiCyrki/vIThWFwu1q4QoeNt4ZmnRbM3TLUCeBYH9tqeNpnRXKpRy/B+QUpJD
 tfgwbPsm6R7ZLmfktuAzb5p2G88CE0yXc7lzHtObZmW5ipLIX0XuCOgFm5/rjXe/o/IWN
 tDBSOePIzzHaKH2Prpg2vV5D2QP1M39p02HMxczDkdYctxAWFfO9MHCLWeN5A5XRpfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D82731F000DB;
 Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798566408;
 bh=z/MKns6CfQxWznEQHU/ZMb597oOa7QSoKNHrfIA4W4A=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=dk5wAzne2TI84q2NJLf5KZJI4P1AeLXP47jnSfp9temkypgg+KTJ22SE6RJWX30zH
 840LWrwoMZdDWpbuWTtJx5oruaPuwWWvgKlWVGuI6Jdn1vr6CKWUggqm+ZUB+4qqQn
 FwkMBCV5e8S5zeerVDan2lUBPyd+SpY5h+YwH654QTuHRWBuSF39SeBZPpod+/36kx
 YZ6ixX9pof3lzEEGTAZ1VcBx/0OqBExw+SFx+KI0EDikuv3oQogsedAL+OhSmxBAUd
 83Mpu5WuBn4KRm+UxkfP7nWUlvF+0tvknrWSHpkBQEk6pH0CmoibP08mShSGGljrLa
 QpHHKkYo1PNrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 66ED458831;
 Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Date: Tue, 29 Dec 2026 17:46:48 +0000
Subject: [PATCH v4 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-bradfitz-vop2-endpoint-interface-id-v4-2-6810e8ddb453@danga.com>
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
In-Reply-To: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798566406; l=1135;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=xh/1H6oxEA+ZBCsqI6sMlYd3+uAiuY1eFHekIHiZHLY=;
 b=1SIgAPTO7xMwzsBR6X46Nx3NLn12bwo1cp5v61gdzTDlbyuM3R8FYDsoOCbUoQcv8DF+IQe9E
 nugJcMPzPjnAs+S17sL0bSvLLjahteLLI76lXjVOVawXEf6rvuh0jrT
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


