Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9074606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eMPP79pq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CD20112E47;
	Fri, 11 Dec 2026 08:00:20 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45A2C10E0A5
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:49:32 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38431138772so549923eec.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 22:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796971771; x=1797576571; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SgHBk5vZNeLZaea7tMezybbfjO1Lp9tPMCAvMquutYE=;
 b=eMPP79pq5cvqjVh7BkDZNbPpsi5DoM07XU4OwLS43J9XxGNwV3peOLBNT1KXC5BYOU
 hQNCgQ87Tfac/2kK+RbprxZliOencLlCvb1Pq1VRUxuCS6R1TGzJ5ujPuTRuw6upADs8
 M1zkXdPXXaIc6WVgOK03ZzlVZYJQPj7u6e+brY4bsN0fQCSVnhsVwXd0y+WrPW8Osp2y
 ArXP5L250Iiq9q5/kbGcpQe8FqoIS3E1JMtSgGVhjEb4f7wLjG446QxL5Ez8mwvIvXv+
 Rehe8/PRbj2i4xpE6qN1E512N3D8T0I3xebFrs3W25nboehCGzaMkjgyKkMaW22GRpLS
 vIow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796971771; x=1797576571;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SgHBk5vZNeLZaea7tMezybbfjO1Lp9tPMCAvMquutYE=;
 b=uhleJBbd/45uJwWy/1Z0rJbHTPOJf8FS824wV+azRZxV893EYZVwERRzhg2ikbe1xR
 XYlwZ/7cJJ0DDktp+HDyNDwWuT1LK1jJlsGDH6gEFiYh0WE6FtP0nHLzgQuawDgp1hNI
 Bi8DgGWc2bz98d+GD9qc5MEDyLlpyqf7M9DahudaKM0KOUCoPy9nQBPp9O2gaPwNG6xo
 ZchmED/eLwHBxQMD5iXgIx4fDKBh8AmHwMfPzNPkm9+gzyWFCsLdcJ0MPhEFbv+b5yzN
 edLSDs0azZsMgzRZlUXh/gpIpsql2ggIOmv/LeauhUf5LjnPIlaSuYl15H5PctKvAIr2
 eC+A==
X-Forwarded-Encrypted: i=1;
 AL+hErFO28T+sVmfx4Z+GW+hC1Hq+0tO0Go5wKMxZ0/pnwHaFTjS5pMTMZz6LLI9PYJgRkJNFfO1U7XHZnc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEhWLGgTpt9m8+F52dgtbGKUV9APdF7tlr0wP42w5XGrkxBJhAb
 /TXn+AckBMNsSCUMYSDln7fq7+WEFir2wPIenbNB+IXhJcpzVckzCfsH
X-Gm-Gg: AZFdTZc/wPTlB3UDktOsRSc5pmoonwEu5rvmJWyiTZcjAWNj0tUwzp2vFINKRHmkqxY
 nF/IZeLqXx7968+2/wh2B3Qui+mcxc/uEkEWXo/NwhFbgQXUBy5tV0R7tx/Uj2J+FLKEBtrFE8d
 1F2MrFGxtB/YzmOwQvFaySakdHaAuLQ5pkD+a/4TqVATShNUm9yoKN5wDEFSsmO7/xFO3YTwVd8
 +l/FZorgRgvSphUTo93ef4v2i50ASsCaTuSu105fFHFwzwsj/61qa+wStPYZzLYfgJKjoBCQuNG
 80MhL+bB4b4vXPLblpwnzj2XI/MhY5dW3LYSu39VeQcZ4/AR+zCp9ywBWb1oo0YuCjC982svVJ8
 o6Sfy5deYhKJUz29XLf0BX0FOofRh509iaz4i/3PLFXfq2iVjGzSqW08fbAIMObqiqsOVIusj0T
 a/OKGwksjDQWgFse25YbbTjnlxCNaJXXC04rKwQAvrhbdOXMLYrucF9Sd28OAdg1ETPe2/fqTMF
 L4Ino3Ayy0T3FIeE+8gknQ+JHd8LxkbN6It+Jtin+UJW42fr7ieQQmtjL0n+hE1thSeJ0ajpiS0
 GYVZU9fVx63HgxOF3xfkRtDe7nZ3qWTvhPRZ6Y6DZpKkKg==
X-Received: by 2002:a05:7300:80c5:b0:368:7c2d:a612 with SMTP id
 5a478bee46e88-389e35f4883mr1544560eec.10.1796971771024; 
 Thu, 10 Dec 2026 22:49:31 -0800 (PST)
Received: from evo.www.tendawifi.com ([103.98.7.208])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e773ce96sm2538108eec.9.2026.12.10.22.49.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 22:49:30 -0800 (PST)
From: Archit More <architmore303@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Archit More <architmore303@gmail.com>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: ti-tdp158: stop using deprecated
 devm_drm_of_get_bridge()
Date: Fri, 11 Dec 2026 12:18:09 +0530
Message-Id: <20261211064810.26387-1-architmore303@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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

Switch from devm_drm_of_get_bridge() to of_drm_get_bridge_by_endpoint()
as deprecated

Since of_drm_get_bridge_by_endpoint() returns a refcounted bridge,
store it in bridge.next_bridge instead of next in tdp158 struct,
so the bridge reference is automatically put.

Drop select DRM_PANEL_BRIDGE from Kconfig.

Signed-off-by: Archit More <architmore303@gmail.com>
---
Compile-tested only on x86_64 (W=1, CONFIG_DRM_TI_TDP158=m); no hardware available.

 drivers/gpu/drm/bridge/Kconfig     |  1 -
 drivers/gpu/drm/bridge/ti-tdp158.c | 10 ++++------
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index 43f4e0cc9bd2..a02be3d8f385 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -444,7 +444,6 @@ config DRM_TI_DLPC3433
 config DRM_TI_TDP158
 	tristate "TI TDP158 HDMI/TMDS bridge"
 	depends on OF
-	select DRM_PANEL_BRIDGE
 	help
 	  Texas Instruments TDP158 HDMI/TMDS Bridge driver
 
diff --git a/drivers/gpu/drm/bridge/ti-tdp158.c b/drivers/gpu/drm/bridge/ti-tdp158.c
index 8e3e99cbe41a..93e23ebe38c4 100644
--- a/drivers/gpu/drm/bridge/ti-tdp158.c
+++ b/drivers/gpu/drm/bridge/ti-tdp158.c
@@ -8,11 +8,9 @@
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
-#include <drm/drm_panel.h>
 
 struct tdp158 {
 	struct drm_bridge bridge;
-	struct drm_bridge *next;
 	struct gpio_desc *enable; // Operation Enable - pin 36
 	struct regulator *vcc; // 3.3V
 	struct regulator *vdd; // 1.1V
@@ -52,7 +50,7 @@ static int tdp158_attach(struct drm_bridge *bridge,
 {
 	struct tdp158 *tdp158 = bridge->driver_private;
 
-	return drm_bridge_attach(encoder, tdp158->next, bridge, flags);
+	return drm_bridge_attach(encoder, tdp158->bridge.next_bridge, bridge, flags);
 }
 
 static const struct drm_bridge_funcs tdp158_bridge_funcs = {
@@ -74,9 +72,9 @@ static int tdp158_probe(struct i2c_client *client)
 	if (IS_ERR(tdp158))
 		return PTR_ERR(tdp158);
 
-	tdp158->next = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
-	if (IS_ERR(tdp158->next))
-		return dev_err_probe(dev, PTR_ERR(tdp158->next), "missing bridge");
+	tdp158->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
+	if (IS_ERR(tdp158->bridge.next_bridge))
+		return dev_err_probe(dev, PTR_ERR(tdp158->bridge.next_bridge), "missing bridge");
 
 	tdp158->vcc = devm_regulator_get(dev, "vcc");
 	if (IS_ERR(tdp158->vcc))
-- 
2.34.1

