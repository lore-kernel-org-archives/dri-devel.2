Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B52F606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 23:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=minlexx.ru header.i=@minlexx.ru header.a=rsa-sha256 header.s=dkim header.b=oVgk5/e/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D908A10E7AE;
	Sun, 13 Dec 2026 23:04:22 +0000 (UTC)
X-Greylist: delayed 1736 seconds by postgrey-1.36 at gabe;
 Sun, 13 Dec 2026 23:04:17 UTC
Received: from sm24.hosting.reg.ru (sm24.hosting.reg.ru [31.31.198.150])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 102BF10EB8C
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 23:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=minlexx.ru; 
 s=dkim;
 h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
 MIME-Version:Subject:Date:From:Sender:Reply-To:Content-ID:Content-Description
 :Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=WEQhilqnGXnhgaYmA7ujqC/8zjZXd+rcYzu7CNOaaI0=; b=oVgk5/e/rq/tdnOz/k17T+oAUB
 XiZhwUEVEoUJus4JUnYGROodZyssAmzFyJpkn+hbrFdeUS5eLn0GxAwU2bC53flsZCWLCN5A6c0vc
 cI2OZP9jACvt0xtPA5DRBzOs9Md2Ue4xqPHhQmWdKZmL0I+vZSrcrEYrDVpvets4AG/E=;
Received: by sm24.hosting.reg.ru with esmtpsa (TLS1.3) tls
 TLS_AES_256_GCM_SHA384 (envelope-from <alexeymin@minlexx.ru>)
 id 1xcs9u-00000003Mm6-25GY; Mon, 14 Dec 2026 01:35:11 +0300
From: Alexey Minnekhanov <alexeymin@minlexx.ru>
Date: Mon, 14 Dec 2026 00:46:03 +0300
Subject: [PATCH] drm/panel: novatek-nt36672a: Make use of
 prepare_prev_first
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTvQSWwUryIuYjqt4yKWmbQIp
 Xc3tavHx4N/BWMVNrg1KygvYvLJFXRqIL1iHhmlrwbXukCOPObiQ7i4iJPyFJX3XXAQtYKpT56
 67sxXaqEW6jXI91+/Pw7b/HxzKnsStu0H0cb4ZH8AAAA=
X-Change-ID: 20261213-nt36672a-prepare-prev-first-cdc31554e810
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <quic_abhinavk@quicinc.com>, 
 Douglas Anderson <dianders@chromium.org>
Cc: dri-devel@lists.freedesktop.org, phone-devel@vger.kernel.org, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DSI link must be powered up to let panel driver to talk to the panel
during prepare() callback execution. Set the prepare_prev_first flag to
guarantee this. Errors without this patch look like:

 sending dcs data ff 22 failed: -22

Fixes: 9e15123eca79 ("drm/msm/dsi: Stop unconditionally powering up DSI hosts at modeset")
Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
---
Somehow this patch was forgotten during the last panel-nt36672a
rework. But during recent testing on top of linux-next errors
were reported, and we've found that this patch necessary to avoid
DSI transfer errors during panel probe / power on.

With it everything works: several screen off/on cycles went
through with no DSI errors.
---
 drivers/gpu/drm/panel/panel-novatek-nt36672a.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
index a5c1b1b8113b..0c2faa30e2d0 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36672a.c
@@ -912,6 +912,8 @@ static int nt36672a_panel_add(struct nt36672a_panel *pinfo)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
 
+	pinfo->base.prepare_prev_first = true;
+
 	return devm_drm_panel_add(dev, &pinfo->base);
 }
 

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-nt36672a-prepare-prev-first-cdc31554e810

Best regards,
--  
Alexey Minnekhanov <alexeymin@minlexx.ru>

