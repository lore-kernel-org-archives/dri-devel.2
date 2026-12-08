Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BB7606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fGYWu8ag;
	dkim=fail reason="signature verification failed" header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=8IFqXgJp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 387F610F7B5;
	Tue,  8 Dec 2026 14:03:02 +0000 (UTC)
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de
 [85.215.255.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF9AE10F7B5
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 14:02:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796738559; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=i9RCEZPjH/ocFU0BrLWDb4WfRSknjZsJu1oYVJlWoBynooHPLt6HNbhLvZlz/raD6O
 p+E1cLHw2PJlEQU+VZQyUdtXaDKraT02j1JJdnc6+jQs8apt4Q9QJ/SjgLU1V/jNTUac
 psETJCPjR7+lDMVBXoxxR+/uZPGDY8dIFDUfIiFCnG+OohcqaxYG3N9XQr8FFFvF39WD
 JyZrr8CLrHaNKOW1Fnyia59AcW/K2058+f6AEyp64OXDngzEb9wI6a4L55L6Cm2NBRQo
 UyU4Xr7mtoCdgAGw1wIXS6mpOkAQVLyu5zx4W+zNqjn4f8LvJWtpro84UQW3Zc99WUyu
 Bi/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796738559;
 s=strato-dkim-0002; d=strato.com;
 h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
 bh=PpmwuyXV27wGNrsqFv0wupu/O8zk09PV9/8vSl+hRuc=;
 b=hZlMAxBbc2F4DxbarIgdGHGoFO0ZjYtTNJTjygqkKX5kPPUaEyKD6CeYhcnDNpCnp8
 g67NUsLbCTpvXd805C5mY1u6Qdi7eQjL3HbX7Mqahg16k/aEYlVGrG3/S34fQfKahriN
 WaWka14f7WSTRPTAg/aE9vo90IJM9fzEU0N6ZaVp8fXakSdYr3MQn6Yh6DVQRyHyb4v3
 HsnPLK/1HSXCgBJmRvICbIqPeJ/S3qbhfyewIVHS4c5mejZrhdxPz5RRc+DLoDT0N55C
 D0ew2KVrky2KAqHmXtvVlxvh8ohAZl5eBGXiZDDvhz7hNav4m/ZvoNRZibMfGE0pmTGQ
 QHsA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796738559;
 s=strato-dkim-0002; d=goldelico.com;
 h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
 bh=PpmwuyXV27wGNrsqFv0wupu/O8zk09PV9/8vSl+hRuc=;
 b=fGYWu8agc4TI+Ni9jcwG6HdHa7cfmHSmFmM/cEnI30UmAHQKUcVPbz2ls1BjGnV4ss
 /LUJZyDqwgmfZzIjpW9bVhHihnAEF36pEKW+C2g/HpAImlUPKJ/+xuJx+kFHnYs6JGhl
 4KplQxQ+tRrK5eA+9ZJVw8PkFoiP+oRisMiQQ9bBN7iV1jh0dP6TlqrDSUTQQULB7u41
 xHqT3NM1CO51BPKYdnB2Xx8ibyMGj7IlRGqjZOjrRI14Z/b4pA5x5di+q90EkWqq7UkQ
 LDiu9rTbjeLmfEaVZmlYXhalsyiO3dXZseOI+2lAAX2l1+ggkj4M7j8JWzUbHx3PT03R
 riKw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796738559;
 s=strato-dkim-0003; d=goldelico.com;
 h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
 bh=PpmwuyXV27wGNrsqFv0wupu/O8zk09PV9/8vSl+hRuc=;
 b=8IFqXgJpgxmgPhbClzwp4+cL6GGYy+Rz/MY5oiz7emnynEClWFmTvv/FBA7nTCX2iE
 Nuf+JTjy1ZT940odtRDg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box by smtp.strato.de (RZmta 55.6.3 AUTH)
 with ESMTPSA id Qb56a22B8E2c3O9
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Tue, 8 Dec 2026 15:02:38 +0100 (CET)
From: "H. Nikolaus Schaller" <hns@goldelico.com>
To: Paul Cercueil <paul@crapouillou.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org,
 letux-kernel@openphoenux.org, "H. Nikolaus Schaller" <hns@goldelico.com>
Subject: [PATCH] drm/ingenic: Initialize connector polling helpers
Date: Tue,  8 Dec 2026 15:02:37 +0100
Message-ID: <f3c6133246f6889bb186dec980ff8497d4c79f41.1796738557.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="us-ascii"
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

The DW HDMI bridge reports hotplug changes through the DRM HPD
helper. Without polling helper initialization, the helper returns
without updating connector status.

Initialize the polling infrastructure before registering the DRM
device and clean it up on registration failure and unbind. This
also enables polling for connectors that explicitly request it.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index b222e7f50e429..2f82c2f45e8fe 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -1427,16 +1427,20 @@ static int ingenic_drm_bind(struct device *dev, bool has_components)
 	if (ret)
 		goto err_clk_notifier_unregister;
 
+	drm_kms_helper_poll_init(drm);
+
 	ret = drm_dev_register(drm, 0);
 	if (ret) {
 		dev_err(dev, "Failed to register DRM driver\n");
-		goto err_clk_notifier_unregister;
+		goto err_poll_fini;
 	}
 
 	drm_client_setup(drm, NULL);
 
 	return 0;
 
+err_poll_fini:
+	drm_kms_helper_poll_fini(drm);
 err_clk_notifier_unregister:
 	clk_notifier_unregister(parent_clk, &priv->clock_nb);
 err_devclk_disable:
@@ -1459,6 +1463,7 @@ static void ingenic_drm_unbind(struct device *dev)
 	struct ingenic_drm *priv = dev_get_drvdata(dev);
 	struct clk *parent_clk = clk_get_parent(priv->pix_clk);
 
+	drm_kms_helper_poll_fini(&priv->drm);
 	drm_dev_unregister(&priv->drm);
 	drm_atomic_helper_shutdown(&priv->drm);
 
-- 
2.56.0

