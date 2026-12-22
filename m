Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349F3606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=sOUSv1Ym
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5723610EFA3;
	Tue, 22 Dec 2026 08:15:19 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0304510E288
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:15:08 +0000 (UTC)
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi
 [91.158.153.178])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id 4666518C7;
 Tue, 22 Dec 2026 09:12:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1797927133;
 bh=+P+kLrwiUquX9ucZzfm7Z8Dh4bPSCQELy+aDWZa0gCE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=sOUSv1YmNVMRAp+9YmxB6EC1+OGbDs1Fh2Y032Pkfjbzqsl6L4lWIlhrLRt+A9Peh
 O4tivCf6jAdRNer0LO5kJsh1pD53SJLlyni/51sbrBBHJo95GCRI/LPdJbSzlV1JTi
 jAcbdfqoJh1kkXf8n8CR3+KNEAlSsTUHI1EIKIcQ=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Tue, 22 Dec 2026 10:14:26 +0200
Subject: [PATCH v8 09/11] drm/tidss: Add support for AM62P display
 subsystem
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-beagley-ai-display-v8-9-fabb678aefee@ideasonboard.com>
References: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
In-Reply-To: <20261222-beagley-ai-display-v8-0-fabb678aefee@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1532;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=Ocah2BgPgDTYFVFQFk4MgwMlSCb4uMmkx2EYyG4SZBU=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrKjF64k9qfEBkVYJvpxdSbYVt6RA6XFl8fnFa/
 I/QIrqqp1mJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCayoxegAKCRD6PaqMvJYe
 9ReVD/9WNArNzg/ojZfpX9NK69mjQGfeogAln/EewqqRGqw+4Gm3yJ1pLazkYfIjG8sA7G5lltN
 MrFA5J4+PafAlpMNORd9xE+alaSNZpdn9fqx3qMxZAI3iFhS1xk1qaaBcAN5qwO9+mvzndlZVF6
 HjynHkj1Od7J45DePuHTiD0iqCMKY7Ghs0i9LYFAHZabW0z0H7k6yJcQ0evcrJFwVCR+06japki
 ST3pJHngw/t+gWq/bXuIIg2ve6VU75q98/EaYnkSWvgHU98nVAMWVuUzhKiRTLgULlFwUvVR3Ru
 zMaS+NTS+GowBoi1MzfnhQJbWTMlUR79n9RAX1Cr8zvv864t1uXQQ8aDM5OTF6aFI9w/D61j4lH
 5JPZke7iMyzCAIRiCz5d+qRT2VEjOhgAh7MPfaNZdbdS+h1EAIp/miggP7GsnWsEGRqnvDWZMWy
 gljYG72juDTNcj5RsUgdLT/gJ9j18L99KndSy+VF/i89n5NcaAL4zAZFwL1Dlj4viMLeRNctMeG
 eG90LWyBGuXQi1Yqb68sSRDyBRDZBmC3tCU1kVAbn7NzZueWSmMPfya/5UfKirWZrKI8TmUzox2
 IqsahG2BmGJ+Hds+M+Z7O7gx1jS6xb5qX0/saGlfm0giAg42zACLfYLZknjvv1jAXwLKbQduwxX
 QD0dRcC4RKE3BIQ==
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

From: Swamil Jain <s-jain1@ti.com>

The DSS controller on TI's AM62P SoC features two instances of the TI
DSS. Each DSS instance supports two video ports, similar to the DSS
controller found on the TI AM62X SoC. This allows three independent
video streams to be supported: OLDI, DPI, and DSI.

Since the DSS instances on AM62P are architecturally similar to those
on the AM62X DSS controller, the existing dispc_am625_feats
configuration can be reused for the AM62P DSS support.

This commit adds the necessary device tree compatibility entry for
"ti,am62p-dss" in the tidss driver, pointing to dispc_am625_feats,
thereby enabling DSS support on AM62P devices.

Signed-off-by: Swamil Jain <s-jain1@ti.com>
Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/gpu/drm/tidss/tidss_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/tidss/tidss_drv.c b/drivers/gpu/drm/tidss/tidss_drv.c
index a16101fb9ad9..9aa463b81b86 100644
--- a/drivers/gpu/drm/tidss/tidss_drv.c
+++ b/drivers/gpu/drm/tidss/tidss_drv.c
@@ -268,6 +268,7 @@ static const struct of_device_id tidss_of_table[] = {
 	{ .compatible = "ti,am625-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am62a7-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am62l-dss", .data = &dispc_am62l_feats, },
+	{ .compatible = "ti,am62p-dss", .data = &dispc_am625_feats, },
 	{ .compatible = "ti,am65x-dss", .data = &dispc_am65x_feats, },
 	{ .compatible = "ti,j721e-dss", .data = &dispc_j721e_feats, },
 	{ }

-- 
2.53.0

