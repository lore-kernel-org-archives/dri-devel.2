Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3B060795B2
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AazhjY7k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA6C510F96B;
	Mon, 21 Dec 2026 18:00:53 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4EB010F96A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 18:00:47 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso1748931f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797876046; x=1798480846; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
 b=AazhjY7kQVQ8O8QyttFz/o2vRUNH7nOXYunSwIEzffMO2IxDTL5tv0ywNjY+V9ylBE
 IEXpgsdMKuFy3MHrj1nrTJ1qjXgP6j2tf9KSXaqwoY59at5nJwftekH9Dyrgep0OYWn/
 xZCJOXtSPu0Jh7YGRoqZYdZcrm7OLWZ3q7UVS+leEUgWJpyrWq+UP6awyW0np85H1pJA
 jJ4LSAUJ9lt+6c6Rfh6wou4+1tdQWAwPeKHyFwhSxc0EH9k7uSNOlp8vdv44B5JMYCTK
 Cj4ytHzLrsA+nV3P0DndZUjy24Bh/FCxdM6ID3HTV5e38XoWIIEFWa9qZOwIYtlz9ID9
 fRbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797876046; x=1798480846;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
 b=wXqNtzd6LWA5VdLhVtDqfBdhpIclothBCXYEkBUheFjJABnP1x/SeXLsIJaPatossl
 wg/GBjIbzM/oD22dMroPIgbfHItEHKxFSH/o0d8kljNXxngjJkaOEUDpXK1MJIwApWJA
 HT3t+YAjRF6YsqOLlwm+lBfRUz9CvE5CkJs6uQQkwpXhigidBhZjrDfAar1lJzDPImTh
 d6cgnde+wM8YXcY6iejKz56eArhT9OVsNvcuT8rh6s3GWpDHv/Q9sy7ptlixMaWQHN37
 uRqlViJUmuROQoYCMF3/Bn7NuPmovA0hw9Pf2LvcJG+qJcP+iiggGzfFF/sz0CwStxBr
 Ocwg==
X-Forwarded-Encrypted: i=1;
 AL+hErEca0+S1t/VhvDT3Gc5SoI4W7OeeFIfmERmweKfpIfhMTLkKAfYx07hoLZrqg1oq9z+IdHsRW6ShMY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/Vd2RIxVNT6qX9wGvtM+Fuu/1ZcwOu/gQQlkh8bNyshcQIMo3
 0AT98nPBXvAzAWq4l4tIUNClYh+KEDSC7b8ra7NJK07lvQ7yPPldDV2g
X-Gm-Gg: AZFdTZfbFkWMneIXnmqOz5cBr0YLJ6fhhhqVFnqJQekK7P8s8UvwtTZL4zW3BqNL9MY
 bPJBwEHCabe2m18flDZDR0LKo6wZzFntOuzbNSkHxGKdHLU6OnvsIJSpvMX1+YNQilJ9J2U5Wyl
 7k5vaEGGeTmeuQjMPNkicUBQh+AKuAb2YMkW0MV+gyTn56vMASRyZ+EVltGXmM3xbnzIpFvjsBc
 LF9qf6vjOIyQICw2R/h2CjMK58kwJJsKpIVlbhObTkDEdiQMlvbDNxZOk8ybOOdwrf57MkTUQvo
 VaCA3Ns0IahEWdqeCnUtCl5frDQajge8XpKF6lj6m8UHOlOxrOfbZWCbnd7KDBTkr8EDj8EhUP/
 /F3ufxl7L6Y11P9pJXXcdl1ooeJFfREBK4VlwWWiu+cuq79UShk09/ZRrh3dU4jIwhvvUip1rRU
 JaLQSbLqCaM6nrPGZLiyRoH/z6wlo0PFeCyXS/CsR06VGHmkI2WyshLckERXVzjOxv8EGA8jb52
 5TJAY1/aAVlqO35OIZjSJ9t5Ht+gV3uDG2+JyOcP3xg4fnO9/eYL8rLA4xvdE+fA8ITJ4TuCFFX
 kYlMiHd2HLJW0vM6v80Wn9/SfVy2lgVgcaq2fQ9ZFoJUmGRgTKm9xDAWt5JWCblIrcTLoibZwsY
 4zPBC
X-Received: by 2002:a05:6000:22c4:b0:4eb:b895:f01c with SMTP id
 ffacd0b85a97d-4eee4bf615amr11780586f8f.53.1797876045703; 
 Mon, 21 Dec 2026 10:00:45 -0800 (PST)
Received: from biju.lan ([2a00:23c4:a702:d301:677:2b29:4c6:515b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa439c8b8sm14704110f8f.19.2026.12.21.10.00.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:00:44 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Biju Das <biju.das.jz@bp.renesas.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 dri-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Geert Uytterhoeven <geert+renesas@glider.be>,
 Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 Biju Das <biju.das.au@gmail.com>, stable@vger.kernel.org
Subject: [PATCH] drm: renesas: rz-du: rzg3l_lvds: Fix next_bridge refcount
 imbalance
Date: Mon, 21 Dec 2026 18:00:40 +0000
Message-ID: <20261221180042.1026724-1-biju.das.au@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Biju Das <biju.das.jz@bp.renesas.com>

The bridge core drops the reference held on bridge->next_bridge when
the bridge is freed. devm_drm_of_get_bridge() only provides a reference
owned by devres, so storing its result directly in next_bridge leads to
a reference imbalance and a possible use-after-free on unbind. Also,
devm_drm_of_get_bridge() is deprecated.

Switch to of_drm_get_bridge_by_endpoint(), which returns a bridge with
a reference held, to be released by the bridge core on free. Drop the
now unused <drm/drm_of.h> include.

Fixes: 7c4bda20eb0f ("drm: renesas: rz-du: Add support for RZ/G3L LVDS encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c b/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
index 99ad6445d359..9cfc753be62a 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
@@ -20,7 +20,6 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
-#include <drm/drm_of.h>
 #include <drm/drm_probe_helper.h>
 
 #include "rzg3l_lvds_regs.h"
@@ -223,7 +222,7 @@ static int rzg3l_lvds_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable Runtime PM\n");
 
-	lvds->bridge.next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
+	lvds->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
 	if (IS_ERR(lvds->bridge.next_bridge))
 		return dev_err_probe(dev, PTR_ERR(lvds->bridge.next_bridge),
 				     "Failed to get next bridge\n");
-- 
2.43.0

