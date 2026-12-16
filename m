Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A05606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=HQ8Wh+Jp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBA59112D69;
	Thu, 17 Dec 2026 08:05:08 +0000 (UTC)
Received: from mail-106110.protonmail.ch (mail-106110.protonmail.ch
 [79.135.106.110])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5869C112913
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797429088; x=1797688288;
 bh=8y9SZAY7X5XKFgRdpCFC9b8TqISOSHdb23fgvVToPNg=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=HQ8Wh+JpP1it39sYQx4MLIRsxs4m6WJI/h2FT5opskr14iBQ0jHzm79ry5i7QCoBI
 Jch3KZkFRlcKBraRY5CyXpRii6RmzDk0HbiKs9ryjc2vuOI3nO4qpvVXpm34RZ8fzf
 x1J+zgSDns77m1XZupm3rHYdke5nK1y9EOcKayAYI0RAd9KApD6hnlNIvAb411ZQhd
 rDhnqCOHP4ii3PhU4Hs1o0hhM1QTlGpQ92PIVjWPUMb1yBnJyhQWXJmQZcS3/C79qT
 BcX+bPkGPeptCRZ/jRWAJfgrDR6nudSUWtL4nEqj5vQ6Aaq+Lwq2O4TTsESn9WaV9k
 fjhE5v+TNQyXg==
Date: Wed, 16 Dec 2026 13:51:24 +0000
To: Sandy Huang <hjc@rock-chips.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: =?utf-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
 "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH] drm/rockchip: Release PX30 LVDS PHY on probe failure and
 remove
Message-ID: <AC6eV_C4qZVOjq8VRrUC_aQ_sIULUz513D3j7fnsz55KOGCmOTJhNPlqs9_JC_j48k_22hIyMjELmk2c0Eu-K_tOJeMzQx665erzXvoQL2M=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: c32979ea05da7246c40afbe44e8f2c823840c1d8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

px30_lvds_probe() initializes the D-PHY, then sets its mode and powers
it on. A mode or power-on failure leaves the PHY initialized. The
successful path also has no matching power-off or exit when the device
is removed.

Register managed cleanup actions after initialization and power-on.
Device resources run the power-off action before the exit action and
also unwind initialization on later probe failures.

An x86_64 QEMU KUnit test forced phy_set_mode() to fail in the actual
probe helper. The PHY init count remained one after device cleanup
before this change and returned to zero after it.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: cca1705c3d89 ("drm/rockchip: lvds: Add PX30 support")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/gpu/drm/rockchip/rockchip_lvds.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.c b/drivers/gpu/drm/roc=
kchip/rockchip_lvds.c
index 6b51fab44eb566ae332bb3ef0a761030a4179cbb..adc24b7c384843f9299bcaad8b7=
55d7454ff0ab1 100644
--- a/drivers/gpu/drm/rockchip/rockchip_lvds.c
+++ b/drivers/gpu/drm/rockchip/rockchip_lvds.c
@@ -478,6 +478,16 @@ static int rk3288_lvds_probe(struct platform_device *p=
dev,
 =09return 0;
 }
=20
+static void px30_lvds_phy_exit(void *data)
+{
+=09phy_exit(data);
+}
+
+static void px30_lvds_phy_power_off(void *data)
+{
+=09phy_power_off(data);
+}
+
 static int px30_lvds_probe(struct platform_device *pdev,
 =09=09=09   struct rockchip_lvds *lvds)
 {
@@ -498,12 +508,21 @@ static int px30_lvds_probe(struct platform_device *pd=
ev,
 =09ret =3D phy_init(lvds->dphy);
 =09if (ret)
 =09=09return ret;
+=09ret =3D devm_add_action_or_reset(&pdev->dev, px30_lvds_phy_exit,
+=09=09=09=09=09lvds->dphy);
+=09if (ret)
+=09=09return ret;
=20
 =09ret =3D phy_set_mode(lvds->dphy, PHY_MODE_LVDS);
 =09if (ret)
 =09=09return ret;
=20
-=09return phy_power_on(lvds->dphy);
+=09ret =3D phy_power_on(lvds->dphy);
+=09if (ret)
+=09=09return ret;
+
+=09return devm_add_action_or_reset(&pdev->dev, px30_lvds_phy_power_off,
+=09=09=09=09=09=09lvds->dphy);
 }
=20
 static const struct rockchip_lvds_soc_data rk3288_lvds_data =3D {

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


