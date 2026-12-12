Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E40606A335
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LERAYonU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6196110EA6F;
	Sat, 12 Dec 2026 20:46:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9036F10E496
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 61B6E44F8C;
 Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797108355;
 b=tfRX3B1n0LPSrNPKCC+I2as0ngHPDx00E6D9GtHiI8UiEJuDwfM4qguj+UdlifTtgT2Y
 PcHZGqwMgp0u/1QPCNtCIaC6iI9Yxys3CL+yo2s2oTJ7swo7U+vRJqvgxnPw570jJ0vGu
 KNV6Z3b4WJpY6cRk8wbOFYPLho1+3A4hgzN/+DhOAsr1yFGlc/RkPSsPgH2lU9EFE8CiO
 B+BbpN+hmdr+9e6MeQWI26dfYeZ3BDwnrLFNnfSTJ3RhSw62Y8mcNfeQX93BT8BtTWYnC
 v35cnWF2Sjk0t/BECk1O1t/R5PuZbSBPSUMtiCl5w4vF0Y/nw15Fv56ZM6kez9cCU2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797108355;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=GYrAEiaq9sauXK0K/NKlWrgI5GvqQHCz15tr4t5QI9I=;
 b=GlmGSbcPj+345C2H6NK5s7BHl9Y5O9yJgoYFG1YMTY0S0LTGH5AqabwTPoWKUERNKBeW
 QtCIKpvsaZKcvLQP4OlFB5niYNo1SddTa7TKHkuC0EBLTnOixN9WvjHdqgu8hdOiDU4X7
 Ecd1JCA+RjVjYcks7OxPJbSP2q3oLFfbvvM5rLJu9oYt2ufIFQovAUHLFwzEcJ+pBokLd
 Nv/79p8NHonzmklmV8fOenhKcK1Efbzg/n5k82pdLTQ7myY6e884P0XOhx1vTY7JJO4Bv
 4ITNi+iXjtoEsov2FIeeDy5ItEqD/Li6j+BJf3EoOS+Tf52huzm/o2OQEH/vAFAUBaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0A99E1F01564;
 Sat, 12 Dec 2026 20:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108355;
 bh=GYrAEiaq9sauXK0K/NKlWrgI5GvqQHCz15tr4t5QI9I=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=LERAYonUZdgVJAwNgaB7eeD7q10ryJKjQA4pVwrpmgT00fzfC3AgPGm0m+tlPye+u
 gsTj7jhTM91dDkCkfUR95AW85oXFbjy2Pim6VTglCUyd6U9vB0r4j2V0yu0apjm9DU
 bSnCIGyKvLAu/sq2Li06dXHOluWq9ROkk5Zll1QJKFGXO6aFQ9I2+HX10CVlOGjsn1
 TkSSt5K8imz2g7EZZPfP2pRK2ElPhlNIFGgAoz9P4OkTP4EXtOLToo3qk9Hf+O5aO6
 0yXBkCMLG1dhun/jMfx5Ykz1vqk+2Tcrs7cL8IKDx0AZCQ7LjSkCDnQ/R//VXSoxjC
 OvY8lMO8jF4Hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8972953079;
 Sat, 12 Dec 2026 20:45:53 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:44:59 +0100
Subject: [PATCH RFC/RFT v2 02/18] clk: meson: pll: add support for
 fractional mode enable bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-2-e23b60e8a3d8@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1451;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=0hKqE8XN4dFeNySSOQGjFkqEMXRJHzDvYuii+4V7+/U=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspmzHsFNptyyf8FzRsM5gi+bQ63HL8J1065GARrjhb
 1+jqws7SlkYxLgYZMUUWfrnWp54d/noma971FNg5rAygQxh4OIUgIk0MDP8r7o4u1u6RyA0IVpR
 51bDIu13brW1MYd/z/GIeeWk06txmeEPb3BozwWXPZOWb+36Y1JTdK32CpP8/jsJx7+w+D3vbrT
 hAAA=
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

Some Amlogic PLLs require an explicit enable bit to be set when the
fractional divider is used.

Add a new `frac_mode` parameter to `struct meson_clk_pll_data` and
update `meson_clk_pll_set_rate()` to set or clear it depending on
whether the calculated `frac` value is non-zero.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index c7ef84c8a23f..2caca36f7105 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -490,6 +490,9 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 	if (MESON_PARM_APPLICABLE(&pll->frac)) {
 		frac = __pll_params_with_frac(rate, parent_rate, m, pll);
 		meson_parm_write(clk->map, &pll->frac, frac);
+
+		if (MESON_PARM_APPLICABLE(&pll->frac_mode))
+			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
 	}
 
 	/* If the pll is stopped, bail out now */
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 1100bd795056..c8ca0a037413 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -24,6 +24,7 @@ struct meson_clk_pll_data {
 	struct parm en;
 	struct parm m;
 	struct parm frac;
+	struct parm frac_mode;
 	struct parm l;
 	struct parm rst;
 	struct parm current_en;

-- 
2.56.1


