Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C79A60A2638
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iH7o5/qE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B5AA10EADA;
	Sat, 12 Dec 2026 20:46:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECCDD10F096
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4148A61826;
 Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797108356;
 b=z44bHbmcPDKA1uYfNitTdUBbqY/x/dRpHU1DPd3wy3ufC9QB9riVxRYLdv0RqJJeTwTN
 fHBD3KH0GGNyYodC/1iSpWfS9nL9Nk/vTiQtCksxuXoxbYnwWq1rOFBWJN4fUrLajqsld
 ZFJN/7rQXYPpf/ip50ID5umpDxv5oCR4EJo+3Ehg08DVYX2zkzRn9H3IlP3JmfEYonKAM
 YmKxlkm23fOyRsDv/OgzQ69FbejCh1xUn2mY7tu/uEFNK3W7A3wIdMVmdXHuZ/YvQjdUj
 43i0p/qDz6IHixmhB5Yl2z+e/ILzkTlJXH2ccOVyKgYyBK4h8j9eqDJgyWZxXkYtqhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797108356;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=fsVPJDM40qQ1y+XfNrEcjXDk19Nn0zR6DN5BHHiYvfc=;
 b=CrtgRoWtE6a9T3xBXhWCVzQzUB2puCCqL4ruGdCUy9SOBDDxgWBfhfFCospznobzy+1l
 1bBKlfzTVV3il5FJZAyx0fMDY2VgccqomU/rkPVNs3D+PCrFFZFCEgNfoYRRMZad0bIOy
 Dze2IqVk8zPORAXI4fEofv1tSTemL2o0Y+ui700b63xRMqVrqGVG4m13hgvPwwBQY9HjZ
 ow0qmHOs6icaPTExgjg6+PpGoLgzBeWvHe2mK8ujWTZR2XzVVMvOtjbnSEt9wlfmavXQB
 klbw/sWB+iJ2JC/x+5Df+PCGNZcVSmL498JftAVWizGSher1SUJHGm0Et1adTZwi27w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 432211F01565;
 Sat, 12 Dec 2026 20:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108356;
 bh=fsVPJDM40qQ1y+XfNrEcjXDk19Nn0zR6DN5BHHiYvfc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=iH7o5/qEuKrAl0cKNjWt4J6rM0FDG+BlXzMewzMU0909e1KL0z4/z0L0RQpqn8iDw
 PsPbXhGiJhhx65jYPFA8NGPRbC8K05Mre9f9aZhA81h/lhet6CNMKtHZ7dB2Os//13
 8j1APplLlezK0L45IW7ax8yFFIkSK+jWQs3ugGr/e4evoPb9knRxCFpRyXTz5NnzHg
 FReUUBMEtqL0ZpVyzzMOd4FYLZIx7i9G3zQRAALGhXVPNXElfEy6TWKfOaz/FATORl
 ChWS7rNsddt6b3l1lVMY9M7wrZPllYW1Ftx/XVYN48sgP8O08Ri4mfGoZOZ0aWMkSk
 HHLvbqMEP5Tyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C0E015307D;
 Sat, 12 Dec 2026 20:45:53 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:00 +0100
Subject: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate and
 determine_rate support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3952;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=ObCCiiq62o/VcTfGGpRCuMSdYDa3oSFaToa/XmSvNF0=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bsphzvnhmXnlevcgk+FLin7O6Kx8/mT5vu4JXFanL6b
 P0Vh9trO0pZGMS4GGTFFFn651qeeHf56Jmve9RTYOawMoEMYeDiFICJhH5jZHiumdDyRJgvednP
 pHuBT8NuJyyOd3PNdJ7iNpPZsWDWgr0M/8PuvarZ6LMvVm1TaD3v6Q7l5SEVmm8rNSYnHq87IHx
 chR8A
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

Currently, the Amlogic video PLL divider driver only provides read-only
clock operations (`meson_vid_pll_div_ro_ops`).

Add a `preset` parameter to `struct meson_vid_pll_div_data` and implement
`determine_rate()` and `set_rate()` callbacks to allow changing the
divider ratio at runtime. Export the new `meson_vid_pll_div_ops`
under the `CLK_MESON` namespace.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/vid-pll-div.c | 79 +++++++++++++++++++++++++++++++++++++++++
 drivers/clk/meson/vid-pll-div.h |  2 ++
 2 files changed, 81 insertions(+)

diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
index 2a3cdbe6d86a..0cf1657dd093 100644
--- a/drivers/clk/meson/vid-pll-div.c
+++ b/drivers/clk/meson/vid-pll-div.c
@@ -89,6 +89,85 @@ static unsigned long meson_vid_pll_div_recalc_rate(struct clk_hw *hw,
 	return DIV_ROUND_UP_ULL(parent_rate * div->multiplier, div->divider);
 }
 
+static int meson_vid_pll_div_determine_rate(struct clk_hw *hw,
+					    struct clk_rate_request *req)
+{
+	const struct vid_pll_div *div, *best = NULL;
+	unsigned long best_rate = 0, rate;
+	unsigned long best_diff = ULONG_MAX, diff;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		div = &vid_pll_div_table[i];
+		rate = DIV_ROUND_CLOSEST_ULL((u64)req->best_parent_rate *
+					     div->multiplier, div->divider);
+		diff = abs_diff(rate, req->rate);
+		if (diff < best_diff) {
+			best_diff = diff;
+			best = div;
+			best_rate = rate;
+		}
+	}
+
+	if (!best)
+		return -EINVAL;
+
+	req->rate = best_rate;
+	return 0;
+}
+
+static const struct vid_pll_div *meson_vid_pll_div_get_div(unsigned long rate,
+							    unsigned long parent_rate)
+{
+	const struct vid_pll_div *div;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		div = &vid_pll_div_table[i];
+
+		if (DIV_ROUND_CLOSEST_ULL((u64)parent_rate * div->multiplier,
+					  div->divider) == rate)
+			return div;
+	}
+
+	return NULL;
+}
+
+static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
+				      unsigned long parent_rate)
+{
+	struct clk_regmap *clk = to_clk_regmap(hw);
+	struct meson_vid_pll_div_data *pll_div = meson_vid_pll_div_data(clk);
+	const struct vid_pll_div *div = meson_vid_pll_div_get_div(rate, parent_rate);
+
+	if (!div)
+		return -EINVAL;
+
+	/* Clear sel, preset, val */
+	meson_parm_write(clk->map, &pll_div->sel, 0);
+	if (MESON_PARM_APPLICABLE(&pll_div->preset))
+		meson_parm_write(clk->map, &pll_div->preset, 0);
+	meson_parm_write(clk->map, &pll_div->val, 0);
+
+	/* Setup sel, then val under preset */
+	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
+	if (MESON_PARM_APPLICABLE(&pll_div->preset))
+		meson_parm_write(clk->map, &pll_div->preset, 1);
+	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
+	if (MESON_PARM_APPLICABLE(&pll_div->preset))
+		meson_parm_write(clk->map, &pll_div->preset, 0);
+
+	return 0;
+}
+
+const struct clk_ops meson_vid_pll_div_ops = {
+	.init		= clk_regmap_init,
+	.recalc_rate	= meson_vid_pll_div_recalc_rate,
+	.determine_rate	= meson_vid_pll_div_determine_rate,
+	.set_rate	= meson_vid_pll_div_set_rate,
+};
+EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ops, "CLK_MESON");
+
 const struct clk_ops meson_vid_pll_div_ro_ops = {
 	.init		= clk_regmap_init,
 	.recalc_rate	= meson_vid_pll_div_recalc_rate,
diff --git a/drivers/clk/meson/vid-pll-div.h b/drivers/clk/meson/vid-pll-div.h
index c0128e33ccf9..297d05302dad 100644
--- a/drivers/clk/meson/vid-pll-div.h
+++ b/drivers/clk/meson/vid-pll-div.h
@@ -12,9 +12,11 @@
 
 struct meson_vid_pll_div_data {
 	struct parm val;
+	struct parm preset;
 	struct parm sel;
 };
 
+extern const struct clk_ops meson_vid_pll_div_ops;
 extern const struct clk_ops meson_vid_pll_div_ro_ops;
 
 #endif /* __MESON_VID_PLL_DIV_H */

-- 
2.56.1


