Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD39606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtnXwIVm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7765B10E7B6;
	Tue,  8 Dec 2026 03:55:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52DD810E7B6
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 03:55:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A6DB961D67;
 Tue,  8 Dec 2026 03:55:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796702136;
 b=S9sU/LfH5z/j/mRD21i69K4X9WYT0rImAZrVKO9WinoYT3T2Ej8/Pbg8A6h/KWkYLunF
 dQWHNF6xEPCzfuigPaeVqP3N0OQ3tK+YhopV0SsOGFnT9SF67zV6G3TyKOttJj601CoAS
 5IR+2E6gEzfRzKASwnSSn+tuD7q1RYZMkF2w+290nCtnDwbIfksBbSL5wMPBHePLxQQNi
 /m8dmJdj+Bv8ApRxlAdHWD5QW/mGD0iiwBPyqzoBeN8ievN1sMRpucQsjJkvuswy7Inp3
 fOGCdbSWbfTo7yKuVOckd7z+yyXLs3X3sRNJPXL7a8rxD9kyHr/DrRRpL/NvgNe5zkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796702136;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=GHc+oYv7Nkh9yl98hRg7r3Ob3BUIppH1/1AZBkgktoQ=;
 b=1i5WIa1PpEQKFG0l+g5AqqnNBXBL9TZb5gQepyuyap1Jg9ErarSd39Eo1I5xv0rCfv4Y
 mjUdSFDnyZdCcTPUPmVSMKtTp2RkY/6wiD++8QUJUGDHeMz7Xky5E+rc21ZH33TdKSBPT
 FeYS4ZeLbCH00RXXcNgyi4x16S44YDRwuBZ663/34fjBxjGNBwg9+4PTtKca08GbjyLyf
 fqdlHL+1J5nFIj5sVA4T5wQL891r5SSqsouU5GlYq6fOL2QBBZP5ryYoQqK2kXxsTCeXZ
 oHhOBRACglMDLOlD8943zY1tQCr4Vye2NFK2o/9c4WMKVoOUkmUWudvT+Nm8uAv6oxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DCD621F00936;
 Tue,  8 Dec 2026 03:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796702136;
 bh=GHc+oYv7Nkh9yl98hRg7r3Ob3BUIppH1/1AZBkgktoQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=KtnXwIVmA9Gq6YZkISGVZ3m+oJAGjlN1Y/qYH7kgvVz9EQds7OQ5Kh2PI7zsyP8Zo
 3c604ooH38s4qjlNZJuOkgCrXW0ChtdEJH1YgOZX5vq1xopOT+eLhpyzvOCp1E4MAE
 +MHNDYALv+BM6wY3aU8kvHZPKYcNUOFmFUQiuxClDgFkoPx/DYYJkk/y2pntRikl+x
 lk7r6mqFQcNisJv2zOAMWbnXJnfG/fYbzjX64rUcr2OPX+vn72nx++/+oB5/dn3aDT
 a2/lUNvSrXFaeqXHL2T6dIJPDVGdNx2xuphJVFiuUegRNb797uH+UbyFxE302xceVR
 l/NLAgIA5lsQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6A5685110F;
 Tue,  8 Dec 2026 03:55:35 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay
 <devnull+thesnowfield.sakurapi.org@kernel.org>
Date: Tue, 08 Dec 2026 11:55:32 +0800
Subject: [PATCH v2 1/3] dt-bindings: display: rockchip-vop: Add RK3308 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-b4-rk3308-vop-v2-1-7697e1ae05c0@sakurapi.org>
References: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
In-Reply-To: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>, 
 Yuanpai Zhang <ssp97@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796702133; l=963;
 i=thesnowfield@sakurapi.org; s=20261208; h=from:subject:message-id;
 bh=hxkM/41UJoyU3KuKN6gqm0+4wSy07qL9xoiEFC/dpWQ=;
 b=JI2hYMaQo47LpWjeC55eFMutQV/KaX/V5bsIjX5vm5aIkGj+wZHRz5iLL8NBPCWRdXuc5D4q7
 CI+Egv1uBCfB4aZxnQa6Uql51rk7qZgiR0NnNkfFdKGW0fRPmQSzOcQ
X-Developer-Key: i=thesnowfield@sakurapi.org; a=ed25519;
 pk=Dqfco+7n8ei1aHjpgdKFE7199peEjAWgpdn1VbeKKCI=
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/20261208
 with auth_id=1787
X-Original-From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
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
Reply-To: thesnowfield@sakurapi.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Add the compatible string for the Rockchip RK3308 Video Output
Processor (VOP).

Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
---
 Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml
index fdf4b1109..5dab85fc8 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop.yaml
@@ -26,6 +26,7 @@ properties:
       - rockchip,rk3188-vop
       - rockchip,rk3228-vop
       - rockchip,rk3288-vop
+      - rockchip,rk3308-vop
       - rockchip,rk3328-vop
       - rockchip,rk3366-vop
       - rockchip,rk3368-vop

-- 
2.20.1


