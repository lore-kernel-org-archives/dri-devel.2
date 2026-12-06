Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04520606A332
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuTDLPjc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47A5F10E93B;
	Sun,  6 Dec 2026 11:17:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3251510E93F
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:17:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4B97B611BB;
 Sun,  6 Dec 2026 11:17:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796555837;
 b=aMCVsDosTAfmjYl9feQp9sw9mX/pDl+L3h366S87cICxHYZJFYf7y9y8VUh2AhitNQgw
 A8vPT5kHUT/ezwYFyKEpzR0dlslsQM+qd6nkuoTboL1siyXvmmizSs8Wv+htmWoqeVwUW
 5dEd3lDspG5sZJ/T9F0ganWj1ulIshAayx7zdrPfN/ClHhGICgM7JBVqvTt/cQ6KzVBWw
 HPLqh8usIdN85kB4ivRl60QjjUmw5wetpLfSQJAQWATUuMo36N+ZcQDUx2N6ogwCoeq9M
 w7x7AiS6Kt1p6jYQEEvHs9Hf5lQqM1c22u7ni+3DSDNOW6d6/tH2B653bucPAkQ8VNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796555837;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=hLkxJsP+YBA8lD3/0pV+dBzFl6aGVfi4KB6rTgw1YLg=;
 b=pxRrJpRIJfS5uom0y7y5yRv7MmtBqhl6KLgVf+JpJhfpKGbvt5PmFZJdtviqrKwUz3MN
 k/STAvTxuadxznJed4E9q0RVJ6tE6s9uwK/qh0E6cHKaA8hmrhAEL9aTlyCeCvZRZ4IJV
 Z+4L2IWhdWZKYBsF2EEI38HPw58rDrkr60kHqwCFmkTyl6Yy9rV9QWfxgeRQ6hNxHKQFU
 xCQPOkGBkPC4nskUBpwosF8lBGkBmGe/8X2qOBeED6MVZrc6fVi4U02qFXr6IlUgCE6PB
 iIYVWwtplaFdl/lKzSDNO/JLm+WEoGPQZHI8d5U3uw4VrSm6Kg7C1jJFSi290WDQiQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 85E521F0093B;
 Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796555837;
 bh=hLkxJsP+YBA8lD3/0pV+dBzFl6aGVfi4KB6rTgw1YLg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=GuTDLPjcSkirelxxrzLC3vYm7QZ3tChLG4ngwbwptMQZFUSkBYnFpLQfO7T5fx/AT
 OMEAJ2lvWdFHMHyylOo1vnjwKH38BnU12GWXtQtGFkF5vJGWyPEsNp0ZyXQ2tA9Ufo
 C3JQ5oIfu/bpF8VgPxGrCejGZqRecS4FMQPk2A30iZ6kZlyKg0IL8uD6QUj62LLEm8
 apUofFHTWgyQXBUhxmy8kT/3q1y84YbgAAxXGOyVPDWlIm7xNg3HJhiSm591jh9wFa
 eTkSyYyzp3CaNsI6RAQdg1RtSK7bHv0PhuhQYN4tXzxXrWmRx/3OKlhUnMqezMlrfB
 pbRY4hpikl7Gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0D3D95073C;
 Sun,  6 Dec 2026 11:17:16 +0000 (UTC)
From: Chiyuki Akatsuki via B4 Relay
 <devnull+thesnowfield.sakurapi.org@kernel.org>
Date: Sun, 06 Dec 2026 19:17:10 +0800
Subject: [PATCH 1/3] dt-bindings: display: rockchip-vop: Add RK3308 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-b4-rk3308-vop-v1-1-f686c327e0e7@sakurapi.org>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
In-Reply-To: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
To: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>
Cc: Yuanpai Zhang <ssp97@sakurapi.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chiyuki Akatsuki <thesnowfield@sakurapi.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=963;
 i=thesnowfield@sakurapi.org; h=from:subject:message-id;
 bh=cerGCLWAHc39JlEjpTeWtvOWM+ZlAU6EnpyT/Itq3IY=;
 b=owEBbQKS/ZANAwAKAf0QWRfOSKdCAcsmYgBrFUQ3Td2/RtfKO2lgtGRI7ZHAQuWh8SSiJ3JLR
 as4JQd6VqmJAjMEAAEKAB0WIQTMQFercuRbcSOsU3v9EFkXzkinQgUCaxVENwAKCRD9EFkXzkin
 Qi15D/9T4oJDirGEIeWCEsixG5lycFY2U7MQ+M53Qz0ydygH5BVQntEEMMIfTrA0u2glR5MkvpU
 AvgZhoUtIVw4epMmX1gEQtXlUrqNKPUj73chFkk78eudOyHDeuxSvShUKBVrnYWYidaow4R4f+p
 NmpIpie8SwEfftLip7xi3Jf4n+pi7EsX9Uvk6IFmKNEaRcizwbivV8z2jEVoVQqDqSB4VHk4Qza
 wDAB9X691FpD2hn5NuERoTkhuE4QbeFgzxvUSYRLECXHwu3s6Ce/ejUSdlDQOZx+dbdUOy9mtqT
 4DARFPNIeDAO050GJ2qYn7UdVrqM4FxZzlvew65XhNaY788QLkTd9XHZVOxTdWNlSVzImDMSsPN
 UKOXpOzDTQJHaN2MeuvAOIPDCLhcNPsY31HJijc1A7Yr4bj6Va/l94TFuohklpu3d6h7WQCIEzh
 sWbpASxWgJJsrvPwZJceqqKWvf97PLlB9qAIsuYp9Rkf+19vVx1QrmKAkL+Isys4PKGg7A6Vj0Q
 LOoo3kl3Ka/kHXnycjd1Ruv7G01vlI2RlIYXH9OU6S2f5emHuPPJUObsnXYZA96YueCT9OGFrrN
 ybgQ3K6GVmYtsLbIQvYoV8Yu65aGH0dQpLyabjeku7od9gE3wxnq3c6nT08YjYMTt1IZJ1usyHH
 aJGK/qaC1agANaw==
X-Developer-Key: i=thesnowfield@sakurapi.org; a=openpgp;
 fpr=CC4057AB72E45B7123AC537BFD105917CE48A742
X-Endpoint-Received: by B4 Relay for thesnowfield@sakurapi.org/default with
 auth_id=1762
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
2.47.3


