Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4D4606A6A7
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9z9EyGX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C2AC10F093;
	Sat, 12 Dec 2026 20:46:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3067C10E496
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:46:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CD74161B0D;
 Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797108356;
 b=VNxoLGIgGkLzckjG1MD5xi/xLqDAGIid8C1IHQjBJNBWvd/HrjwYBtfRI21xFuYQJ48i
 ll6J8f3HnKVrOpJdSVBEo2jiZCkvM5HWZQhgqZMXLvHV2SsB6bEDPUPIlkOFjGa4+UGts
 4hyp30Xi/BNbZYrIkrMnuyOaH7tk+umdQ+THb1mIB3ujJeTIZcHQW5g+EUjzrATCrCHsI
 D55eAkihj+7Lr+VKBX6HsNFxPA0vuv9pcoZ6O9xpZl4bZHYiHgAUI4g4yYj4varP2caAB
 Qqzk82gFAvMqak6yaXMhdsy3bAYH5Pft3rk4COuND2e52Yu+Qu3UOltFPDHthtg6F8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797108356;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=AV07+q2wAJ+hqS8N0nWF4xTYltYpYdPz8Im20a7zl0U=;
 b=lgVtoRhCpARvRZEXYrwTEiXSUnBvhMyESwvPTG/LH9SZIZcTmug7JuDX9FvzlIWFylfe
 5FxSxyWywBzK6BcA717vXTk0F1WMGr25W1g7Y8fCfWzYMSMQJey/aTrip4e+Li1UVnoGG
 6uyxL48ixaRnhpz9qAONJy3FwNG/ggHLFLDc2xMpMPjBIwd/7l6BqL3i1K3t/hQLaZEVI
 hGBtl3XsmJrSDnA177GJfpHwulo26d9ck1aH16Af6MYr7hgiyCuNUl9F1OwJFAI5Uj3ur
 7E4p4OVI3Qf6XIn+WggHZSDhSnQRqT1i8i4NiOnJsjCys+6vHhDEaSMbayAgd8KaYnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0931B1F0156B;
 Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108356;
 bh=AV07+q2wAJ+hqS8N0nWF4xTYltYpYdPz8Im20a7zl0U=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=b9z9EyGX9F5otDJab3v1C+2wEUfJ86rF2tDs6iuL6OWYa4Mdz+WFqIZHJ+4NOD4f7
 R++1Rv5i2OluRsxGBmSsWtgS2u9LM4Ya/9oLB/pnykioLblosJsS2cgaztRWawbpiL
 uH5OsJy6q8LSdVn403/U42ii2t6RGs/+9KnKfFpycVmFwK30AgdOhteX2AkNXr/pRc
 rG0iZeblFyBGwJtQRGBvJdW3/wgA2AZh9USF/XaK59ZGxq/UibTjDzP84Ib5cIJeEt
 bQDRz55qeKHAd4nAmKovY899vfsldU/ZX/Y32KfSEFH6WTqhhFp/6tafy/pM+B2Lui
 V88zygX5VZ95A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 642D153089;
 Sat, 12 Dec 2026 20:45:54 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:03 +0100
Subject: [PATCH RFC/RFT v2 06/18] clk: meson: gxbb: enable rate setting for
 vid_pll_div
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-6-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1458;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=9ytZLgxYFxPsSUImShE2Jjj9A+Nhu3wcIWUth52N+uA=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspvzrh7+cmDfB/sc3+4UdIWFfzsoVMLAu0lppEf+ue
 ENmpzR7RykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCRadEMf8VnGTK4Hvw0e2pG
 6hG7tsm8QjypXelxLfe3+x25Hb1QTpvhD+8+3YBLPrWX501Psdm+m/37v0lnFbZMsDNg8TimPiM
 6gxUA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Now that `meson_vid_pll_div_ops` supports rate configuration, switch
`gxbb_vid_pll_div` from read-only to read-write clock operations.

Add the `preset` bitfield definition in `HHI_VID_PLL_CLK_DIV` and drop
`CLK_SET_RATE_PARENT` so the video PLL divider can adjust its ratio
independently of its parent clock.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index c2175da6c8d8..d30c38a31f85 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1967,6 +1967,11 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.shift   = 0,
 			.width   = 15,
 		},
+		.preset = {
+			.reg_off = HHI_VID_PLL_CLK_DIV,
+			.shift   = 15,
+			.width   = 1,
+		},
 		.sel = {
 			.reg_off = HHI_VID_PLL_CLK_DIV,
 			.shift   = 16,
@@ -1975,7 +1980,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 	},
 	.hw.init = &(struct clk_init_data) {
 		.name = "vid_pll_div",
-		.ops = &meson_vid_pll_div_ro_ops,
+		.ops = &meson_vid_pll_div_ops,
 		.parent_data = &(const struct clk_parent_data) {
 			/*
 			 * Note:
@@ -1988,7 +1993,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1


