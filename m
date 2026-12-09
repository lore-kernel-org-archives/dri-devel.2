Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564C5606A684
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Ia8mjEhF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 050D01124B9;
	Wed,  9 Dec 2026 16:51:20 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3525311248A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:51:05 +0000 (UTC)
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi
 [91.158.153.178])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id BCAB4DDE;
 Wed,  9 Dec 2026 17:48:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1796834899;
 bh=w2ZG4TsfmxQCVqTBlEyelaxwTjuufGasdd9LJofLlkk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Ia8mjEhF2Pg5PmL/Sa46xxb5BFddrEtmzrdA3D3OQTt0uBNmvD3WypabZwlbjhuQX
 LoJf0PXdsk4DxpkXNqvkZsLk8spEM5QxQDGofSeglsu4Zq88HdKms2IV2j2WRkrpu4
 b6pjBjBF4/53P2gvTJjosO5c+6mkG3pgbg5uUv1U=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Wed, 09 Dec 2026 18:50:28 +0200
Subject: [PATCH v6 05/12] drm/tidss: oldi: Use a local 'dev' variable in
 tidss_oldi_init_one()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-beagley-ai-display-v6-5-191e4892223a@ideasonboard.com>
References: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
In-Reply-To: <20261209-beagley-ai-display-v6-0-191e4892223a@ideasonboard.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Aradhya Bhatia <aradhya.bhatia@linux.dev>, Nishanth Menon <nm@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Swamil Jain <s-jain1@ti.com>, 
 Devarsh Thakkar <devarsht@ti.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, Jyri Sarha <jyri.sarha@iki.fi>, 
 Jayesh Choudhary <j-choudhary@ti.com>, Aradhya Bhatia <a-bhatia1@ti.com>, 
 Tero Kristo <kristo@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Jyri Sarha <jsarha@ti.com>, Tomi Valkeinen <tomi.valkeinen@ti.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3113;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=w2ZG4TsfmxQCVqTBlEyelaxwTjuufGasdd9LJofLlkk=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGYbsqxqm6VCNjnXJE+1NdY5p7xqL4opgjyfMs
 ObkUkofh1WJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxmG7AAKCRD6PaqMvJYe
 9WEbD/9wzxx08OQS+4zOfv/H4UqZmGBrnudgt8hKP5y4RSglkSQN/QM1DU82EsvQ2uhG11FuJgu
 n3retpim9Z0MD9NG0fpBNNJljtLoZNuFE97Jfq+NlH19uzfGC46CJSsfaSNEQqVBUBw5+R/UVVJ
 hgwC027GvHDQ0sxEZnrCzWmHF/06wBy3HCZXxluqRUF6KFgX/ci4cchpQvngzU0U5eQxmfblLra
 XZ7CeZ0pCF+TLcEbl39gJC1KQAD2WSQS4lSW2mtyfU6CoI1De2SpsvvSCXd+orGL5F+Of0mPiWP
 MYVXkADI0Gc+ZgNPA04BIwCz+aHcpTy++po5lUqqHqNoYYGbXp1avTqGoJ6cqze/eM3CXqIo2XH
 dKjGfFvWYXWitkWhbZqO8RwqHhK0093Nt+1tirJ7fFGB3saRjt1LPrT9wYMDiFaNCpKyoutyatP
 DniC1EMpz534D0NwXQP4dqPCdiUWhYB90oGmNUggNinxf3NjkKUJ9KyywsQB36tt8dNjbNDjFnI
 47xH7HkRIWJ6w5kpHgKWSd7pVL4TMP+JkpHJ0/dropdkbZk3HFsuaHapVi+/Bg9FsPMQqqhizy2
 /IffDE+A03NupClUGRPwA9LZPAM41j8Fu8oPXuv3cfjCyYeDoKx+qXFEinT34nWv+ZD3T8fzhY/
 tzoUNnXwQRbDPvA==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tidss_oldi_init_one() uses tidss->dev in multiple places. OLDI will be
converted into an aux device, and tidss->dev will no longer be a valid
way to refer to the device. To simplify the upcoming change, change the
function to use a local 'dev' variable.

No change in behaviour.

Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_oldi.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/tidss_oldi.c
index f5af745d5de8..e8cbe232e3c1 100644
--- a/drivers/gpu/drm/tidss/tidss_oldi.c
+++ b/drivers/gpu/drm/tidss/tidss_oldi.c
@@ -473,6 +473,7 @@ void tidss_oldi_deinit(struct tidss_device *tidss)
 static int tidss_oldi_init_one(struct tidss_device *tidss,
 			       struct device_node *oldi_tx)
 {
+	struct device *dev = tidss->dev;
 	struct tidss_oldi *oldi;
 	struct drm_bridge *bridge;
 	u32 parent_vp, oldi_instance;
@@ -501,7 +502,7 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 
 	link_type = get_oldi_mode(oldi_tx, &companion_instance);
 	if (link_type == OLDI_MODE_UNSUPPORTED) {
-		ret = dev_err_probe(tidss->dev, -EINVAL,
+		ret = dev_err_probe(dev, -EINVAL,
 				    "OLDI%u: Unsupported OLDI connection.\n",
 				    oldi_instance);
 		return ret;
@@ -524,7 +525,7 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 		 * Till that time, this driver shall error out if it
 		 * detects a clone mode configuration.
 		 */
-		ret = dev_err_probe(tidss->dev, -EOPNOTSUPP,
+		ret = dev_err_probe(dev, -EOPNOTSUPP,
 				    "The OLDI driver does not support Clone Mode at present.\n");
 		return ret;
 	} else if (link_type == OLDI_MODE_SECONDARY_DUAL_LINK) {
@@ -552,13 +553,13 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 		 * We don't want to have an OLDI node connected to DSS
 		 * but not to any sink.
 		 */
-		ret = dev_err_probe(tidss->dev, PTR_ERR(bridge),
+		ret = dev_err_probe(dev, PTR_ERR(bridge),
 				    "no panel/bridge for OLDI%u.\n",
 				    oldi_instance);
 		return ret;
 	}
 
-	oldi = devm_drm_bridge_alloc(tidss->dev, struct tidss_oldi, bridge,
+	oldi = devm_drm_bridge_alloc(dev, struct tidss_oldi, bridge,
 				     &tidss_oldi_bridge_funcs);
 	if (IS_ERR(oldi)) {
 		drm_bridge_put(bridge);
@@ -570,7 +571,7 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 	oldi->oldi_instance = oldi_instance;
 	oldi->companion_instance = companion_instance;
 	oldi->link_type = link_type;
-	oldi->dev = tidss->dev;
+	oldi->dev = dev;
 
 	/*
 	 * Only the primary OLDI needs to reference the io-ctrl system
@@ -590,8 +591,7 @@ static int tidss_oldi_init_one(struct tidss_device *tidss,
 			return ret;
 		}
 
-		oldi->serial = devm_get_clk_from_child(tidss->dev, oldi_tx,
-						       "serial");
+		oldi->serial = devm_get_clk_from_child(dev, oldi_tx, "serial");
 		if (IS_ERR(oldi->serial)) {
 			ret = dev_err_probe(oldi->dev, PTR_ERR(oldi->serial),
 					    "OLDI%u: Failed to get serial clock.\n",

-- 
2.53.0

