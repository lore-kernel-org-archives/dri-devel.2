Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70BD606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 23:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sholland.org header.i=@sholland.org header.a=rsa-sha256 header.s=fm1 header.b=MurAowXO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=tXUVXxaH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB97A10E215;
	Sun, 29 Nov 2026 23:26:42 +0000 (UTC)
X-Greylist: delayed 382 seconds by postgrey-1.36 at gabe;
 Sun, 29 Nov 2026 23:26:31 UTC
Received: from fhigh-a4-smtp.messagingengine.com
 (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE08B10E215
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 23:26:31 +0000 (UTC)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 62D40140025D
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 18:20:08 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Sun, 29 Nov 2026 18:20:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sholland.org; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:message-id:mime-version:reply-to
 :subject:subject:to:to; s=fm1; t=1795994408; x=1796080808; bh=yT
 jUch3dhrv/SK2maCG2HwV3hy3545Lv0doj2EgRSbM=; b=MurAowXORqf0Rnqz7m
 1cz65Lv6WODlfOopSAMOGyTsmxYJ+wh2FMwfzydjniEkysnulTcF53B7RwsKr3e9
 sA2nbKIBjFghGTZRYob71JwBc3q9mTM4UM4lqsYfVgOquUO4BtG5qepBtD+bwoGj
 ZltnIKpxBZp9xAR00QxVmqswYt6yLCe/oFF2zb7q7D2r1kNJenNf5h6xKQZwN9JL
 pEtDND9kbMYVz+zNUfCU6ZPS+ZheV7hjpC/g6Iw3CS2CdfVLQTP4lnoUA5bpKWk6
 xK76Jprk2zomqx7elJfNXQ4rc66oeefkpQiotawrwmJqfUKWSfmEdlSRAvLYwfOF
 Xq3w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:message-id:mime-version:reply-to:subject
 :subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm3; t=1795994408; x=1796080808; bh=yTjUch3dhrv/SK2maCG2HwV3hy35
 45Lv0doj2EgRSbM=; b=tXUVXxaH4DjMPR1/sv61gPBuerhGOLczm+M8+QiT3EIR
 WBycbgjKVz1M92f5xdEwk9Ayca9PR+DixNh94bPz5t+T5Ts4SEDLRQ1bJpz63fIc
 jOOeDrN3alPlIO5bjRSqiROhcWluBBBXKqQZFZ9QO/1ZCy+6Q33im1MS8jgfDy5H
 DSEFGcEaCdxxFbJkCiNKgbucN2s5GmTD0lVBOqVCoDS0Gz9zL7sXtuxcUYQhWrFF
 u3IE1YdhdAPDuD825ZL3JcbU0eJEXhWn4ISot/iTojprYPjsFIvUJFUe1TZxgXY1
 X3ERxrZu8yilTTLqv5LfTpqysz75da8eFXSxOoWubA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=sholland.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795994408; d=sholland.org;
 mf=PHNhbXVlbEBzaG9sbGFuZC5vcmc+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm1:rsa-sha256:V96jf7DXBK0fk5mfJ9MGWpKKFowFtX3kLdsXQvLqK/XwWFv
 uIugKK8pYedaUACng70AWaSONy7gaOtHY94SkoGFIQMwd3SxTZNJJ36iGgH7khwt
 We6vuJmsokldWPUzSg95//+zgLbqKqTe2x40jnWCYWUcLuyeUszX1c6W97zqvaRu
 vlV8yXq8Cn+kuzd2ktv+DR3xxfH4wSNUSk8Azwa1z4NOoWHi6ZzxTNfnV4ZoSeuq
 X2dm558M8RpKYQuvB7fuyYKChukdCvcakLJ8xTnu8sRnjfjF6GzQBRGbedtz9MKj
 YUBqSC62uhPVB7TaO5SgWuxT89Tp+tFLDbQIerA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:UgZ2xAyxrqIYFq/a2fPA/kfpr7FYOD5SEpX9E/+1EE0=:JInmVPqVyffYQ+SUfeOsCaKQK1YLOpPJWhW3WuIvELM=;
X-ME-Sender: <xms:JbMMa8dB7ee_n2PX0gQrl9mxGYDMuCl2bPFyefDATZP7LQXXXgD6DA>
 <xme:JbMMa1IpdTNxPil-p7IvAV79acx_p5hjRh6dT9I4KyELFfTBgTpImEZKiXBYRtQeG
 m7ab-LBDCB3sKPPjyXKNahEWaq52ePlGa0yeaqllUlUzxxTKZOuPWg>
X-ME-Received: <xmr:JbMMaymWiREKT11LsgbWRlg0b8HURArrJZFehcY1ZFc-uxi9QF-XbawoMg0uuqSlpYWxq_xOP4SlpW88fXdEHm1dR6hXV77qQ-VcIyZGzPswqFT->
X-ME-Proxy-Cause: dmFkZTFmOKdjT/JxU3SGKX8RP9MKnFW5OtQA5rs47JAoIbmIWTJ/2MJwXaghWul7mTelCW
 5pA7RPQuj7SbnzzMfq5poCisq0YeLdIj0Wy/sWOBuxMnJitvliiEV1sdjaWnp9gnpQLFLA
 qTd06ymsbdG2y1AdrxB/BQnoO7rtZsE4T/NuL8w4jgwRvFaq5/Zu8EKDY/cEapO1m6NDjr
 f8LQChxSgAWn/kkMCIVr5MrQF7WiOWis2DyXE4+o8F+yAZlRGYi2jhsbUUDJ8ygL2UZw8b
 ydE3iD5mDj41bkbzl+n8Jn7abBnwlSyWDYwFvryhC6oFWGjYHOR6l16UoSDYYfTcthudMu
 F52v9ldgkl9zBx7i3zox7HJJr3YJMA69yAM5wl+kY5XZ67ueT3lNqtPVCtfgS3Sw3/JUM2
 BF1tZjkJIddoad9f1xTwLkcbf5tllXsrxHVDLHMwwr8xyUFNVlaldkCkNU3jy7Dkwp+qiz
 nyUBGVCy3qFnBVBaTBsMbPuGnXhzZgJxuicZE6NOr2d/SIXeJUCQc5ic8vKfbhD0OF6Bmg
 ffw8vN0gfsdwoJTIDutkAsA0oSCbX7DKm8Xl7nzXkUzxTqsMsmtfn+6u+tQZtyo53wGQdH
 cJRC/r6uh+DIm8SYByDn1NoWXEAi9OsRfetPYxdxihS2IB058JwtjHr+ZbTg
X-ME-Proxy: <xmx:JbMMa5H9_zR2IPG9xk3Vm1CP7YC8PLGyG_bZ_a2JaE3wWSzY4OPLdg>
 <xmx:JbMMazcx2iiTu7AS7CLStKb1GBvrdN-w69xFhSRatKgIgkDr_Z5FBw>
 <xmx:JbMMa-E1pPrfzQhOdPfDKl2n0ZHTbAYNpO5fNYt4HJmUIxn71b8Vqw>
 <xmx:JbMMa1FfCz3u1NXVE6YRvKG3KCMY4ZGzv52YLiLzAnNt6HwhZSdNfA>
 <xmx:KLMMa9TqEOhCvKmv1kBpp1Mb4JVq8eau_arretTpeKb4DZh3vjm-_nmh>
Feedback-ID: i0ad843c9:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 18:20:04 -0500 (EST)
From: Samuel Holland <samuel@sholland.org>
To: stable@vger.kernel.org
Cc: Andy Yan <andy.yan@rock-chips.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, Sandy Huang <hjc@rock-chips.com>,
 Maxime Ripard <mripard@kernel.org>, Sasha Levin <sashal@kernel.org>,
 Samuel Holland <samuel@sholland.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH 6.18] Revert "drm/rockchip: dw_hdmi_qp: remove now-redundant
 call to drm_connector_attach_encoder()"
Date: Sun, 29 Nov 2026 17:19:39 -0600
Message-ID: <20261129232003.1013697-1-samuel@sholland.org>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit 1738286ab46261bcf93dd6e1c13f73a0bb2b6e58. It was
backported without commit dcad6dd16e87 ("drm/display: bridge-connector:
attach the encoder to the created connector"), which moves the function
call to generic code. As a result, in v6.18.65, the connector is never
attached and HDMI output on RK3588 is broken.

Fixes: 1738286ab462 ("drm/rockchip: dw_hdmi_qp: remove now-redundant call to drm_connector_attach_encoder()")
Signed-off-by: Samuel Holland <samuel@sholland.org>
---

 drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
index 0953ff807310..f08cdd89b3ed 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi_qp-rockchip.c
@@ -563,7 +563,7 @@ static int dw_hdmi_qp_rockchip_bind(struct device *dev, struct device *master,
 
 	platform_set_drvdata(pdev, hdmi);
 
-	return 0;
+	return drm_connector_attach_encoder(connector, encoder);
 }
 
 static void dw_hdmi_qp_rockchip_unbind(struct device *dev,
-- 
2.56.0

base-commit: 4700e3adf3b24b39dd4929e9c6d62811ba3ccea8
