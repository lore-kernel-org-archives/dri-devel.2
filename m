Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F2C606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 05:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=arIH59Uh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0467C10E0D3;
	Sun,  6 Dec 2026 05:04:16 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BCD310E0D3
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 05:04:09 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-385d8a00598so3179434eec.1
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 21:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796533449; x=1797138249; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2QcTGXYmAZRpr/xgr4FLsdHMDpVe5BHqhmZ99TQpfFU=;
 b=arIH59UhiJ48aB/e1RCWmzLEkVDvZguQ6OpvUm1AkHWTWwN0NbQrKjGAb1pBNMSSXc
 E/llG4G0+XWOo0yc7Nug7ciT7EIVWN77Tg8mlYGEGXYlztnKkFBL+D1hDkfsL8roxExL
 9qPzGYzkha8uVxYZF2SP7U9963D5jfG9ceJb7H+KGowojvfYD2eh/gtb7lh3vhU4/7Ar
 THJ5lCAtmX0T8veNmUyVADNDWwLIXWQzbHSitZX16pVgWjQGhdPu7/O5obD1JPl4oVbH
 c8bM9U9r2OUPZUMKKi3iJ8PhAPso5Xzos3q/4QurZ/eCVxRGIql5pWgFj4Yb6OXCKVvU
 I9OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796533449; x=1797138249;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2QcTGXYmAZRpr/xgr4FLsdHMDpVe5BHqhmZ99TQpfFU=;
 b=ASBNhjQStYQJbAfXe8+7LT8SAEKtVTDgCJNQJ6eiHWA5NlMg3HURdEs4UD/XjHO/aT
 G4jucgHAeZb8spAJjj5N6wBPCfHP55C5J05uALRj7iN5dUT7wRwPdnnMIxEIxErILYY1
 ifD84ob6i4yMnf/YAGcWalZcRk1i06yGOiIAiy+aVHRQ12wLxIUQuJeL38VCtf03jipU
 ORDzmXmz1CDXjNapGhMVQxTr3UFaVSsNgljVK0YZKrw4tk2TccNruJb4G1f0wjR8auNG
 2AcDMQvZhR76Iw3XVqY6QQ51MtaILsrdS/GidBUoRPaV0UjPV8v5N1ZGZoivQ9kjrn9v
 OcgA==
X-Forwarded-Encrypted: i=1;
 AL+hErEhkPDMByy3HcTfEQ8/6Y9DXOn+tLPISV+HXfopvDXveXi8+4gQiCVzNNfIR1TSBnu2buvRi2u+yFs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uElve8lVbffhDdK9lP+hWV3QlEPLdEh5jyyB74BHvLgUumBOi11
 DLaj9CbUxb7mGIht0R1S0V/46A7TsXAC8katWKL0qH/TvIl3Ct/UL2+V
X-Gm-Gg: AZFdTZejzUReAB6AjGgB1XhU2zcB/aLaNo+PTwCCkwP2lzeL4M706arFS+vRh7TjjNd
 gt3aRFfcbYM1GIYpYDRPo7lOhD4kBc2l/l3sV2ic0oZlNdeNO4lflOaLgdGI/9BAMQB5CgPufyM
 +xP+mfByxDr88JOUtzILKWNt2EJVbamZhJ1WRzBi9BDvRjjBwvqPOvhP1xxwdkyFSo1LK+IzZjC
 XbEZEJlkaU2ai7UsUy62wiuzL0L+UGVSOZ/Yiyk6Fu6MHZXmumqdxl52gV5KgUNakqpzOG+YIpY
 9oI5YqVh3PNPHg3wcUIw4RTX+NrHCIXGNSXD32hqsvKSnMEmGjVe5xE7oyxuq6gO6T4Blb0CulE
 7TW4T8rEwM+s6UJilyvNiOUhWcZpCcLluxAJPU+9dOwJ5B0r4x8epuJELFreLchR+CcMpt7dY8/
 pIYuXM+zUDQTtUlVQV0O+5vtOHccR2cSY4Kt80xhp7blP6spDglCVDgj8yevkTfU5j2TMJYYLLl
 YZ0kTNh8YxuJVEt5dBfEmWCKxMK0HopTlzFg3yVoErKa4jjnLErCdVNM8RvVzpyiYnADO6Sf3RH
 Nv1WTVQMmxS2vaNgiLB2LxZ/xVUNa7PXi0BAkME=
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id
 5a478bee46e88-387521cb325mr6891100eec.29.1796533448587; 
 Sat, 05 Dec 2026 21:04:08 -0800 (PST)
Received: from arch.localdomain ([152.175.35.29])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875207ac8csm29086280eec.2.2026.12.05.21.04.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 21:04:07 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>
Cc: Jun Yan <jerrysteve1101@gmail.com>, Damon Ding <damon.ding@rock-chips.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject: [PATCH v5 RESEND] drm/bridge: analogix_dp: use
 devm_phy_optional_get() for the DP PHY
Date: Sun,  6 Dec 2026 13:03:58 +0800
Message-ID: <20261206050359.202772-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DP PHY is optional: the Rockchip RK3399 eDP controller has an
integrated PHY that is part of the Analogix DP block and is programmed
through the controller's own MMIO registers, so its DT node has no
"phys"/"phy-names" property. The other supported Rockchip variants
describe a separate PHY and are unaffected.

devm_phy_get() therefore returns -ENODEV on RK3399 and the driver logs a
misleading "no DP phy configured" error before falling back to a NULL phy.
Use devm_phy_optional_get() instead, which returns NULL when the PHY is
absent and propagates any other error, and drop the open-coded -ENODEV/
-ENOSYS handling and the spurious error message.

The behaviour is unchanged for both CONFIG_GENERIC_PHY settings, because
the real implementation never returns -ENOSYS:

- CONFIG_GENERIC_PHY=n: devm_phy_optional_get() is a stub returning NULL
  (devm_phy_get() returns -ENOSYS, which the old code mapped to NULL).
- CONFIG_GENERIC_PHY=y, no PHY described in DT: devm_phy_optional_get()
  converts -ENODEV to NULL, exactly like the old code, which mapped
  -ENODEV to NULL in its open-coded check.
- CONFIG_GENERIC_PHY=y, any other error: still propagated, as before.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Reviewed-by: Damon Ding <damon.ding@rock-chips.com>
---

Changes in v5:
  - Fix the comment and the commit message to mention RK3399 only.
  - Link to v4: https://lore.kernel.org/dri-devel/20261115053625.404795-1-jerrysteve1101@gmail.com/

Changes in v4:
  - Rework the commit message to explain why the behaviour is unchanged
    for both CONFIG_GENERIC_PHY settings, with one bullet per case, as
    requested by Luca Ceresoli.
  - Link to v3: https://lore.kernel.org/dri-devel/20261110023721.2014061-1-jerrysteve1101@gmail.com/

Changes in v3:
  - Add missing changelog entries and reference links
  - Link to v2: https://lore.kernel.org/dri-devel/20261013134659.335829-1-jerrysteve1101@gmail.com/

Changes in v2:
  - Added comments to explain the changes made.
  - Link to v1: https://lore.kernel.org/dri-devel/20260924020417.868588-1-jerrysteve1101@gmail.com/

 .../drm/bridge/analogix/analogix_dp_core.c    | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
index 8bccd20a224f..15d9e8ec1c27 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
@@ -1428,21 +1428,13 @@ analogix_dp_probe(struct device *dev, struct analogix_dp_plat_data *plat_data)
 	if (ret)
 		return ERR_PTR(ret);
 
-	dp->phy = devm_phy_get(dp->dev, "dp");
-	if (IS_ERR(dp->phy)) {
-		dev_err(dp->dev, "no DP phy configured\n");
-		ret = PTR_ERR(dp->phy);
-		if (ret) {
-			/*
-			 * phy itself is not enabled, so we can move forward
-			 * assigning NULL to phy pointer.
-			 */
-			if (ret == -ENOSYS || ret == -ENODEV)
-				dp->phy = NULL;
-			else
-				return ERR_PTR(ret);
-		}
-	}
+	/*
+	 * RK3399 uses the Analogix DP controller built-in PHY,
+	 * no extra PHY configuration is required.
+	 */
+	dp->phy = devm_phy_optional_get(dp->dev, "dp");
+	if (IS_ERR(dp->phy))
+		return ERR_CAST(dp->phy);
 
 	dp->clock = devm_clk_get(&pdev->dev, "dp");
 	if (IS_ERR(dp->clock)) {
-- 
2.56.1

