Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB27606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=RIphXbPS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C98AC10E08E;
	Mon, 30 Nov 2026 07:33:31 +0000 (UTC)
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com
 [213.167.242.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EEB610E08E
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:33:25 +0000 (UTC)
Received: from killaraus.ideasonboard.com (unknown
 [IPv6:2400:2411:160:2f00:6854:c2c9:122:442c])
 by perceval.ideasonboard.com (Postfix) with ESMTPSA id BA6C24B0;
 Mon, 30 Nov 2026 08:30:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
 s=mail; t=1796023847;
 bh=VQGK+664ZUKiqny4Z3IYa+A7yUpXsk2FRJmWORAQ/rU=;
 h=From:To:Cc:Subject:Date:From;
 b=RIphXbPSJoSr3aVYOC2AuOTQe8d2O5lWbXYn2ebL4pnACoormQEg82JGxeFViZuGx
 LaRChP+MMoFaX3ZOIu3/1BCu9P2MeCoVeWZp6m3jvpN1zlVLwbWo3DL278nueEK0IG
 XQPIbwMFwoWxIy4AAwc/rI1e1MgyI2LYRW/RJO5s=
From: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-renesas-soc@vger.kernel.org,
 Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH] MAINTAINERS: Retire Laurent Pinchart from shmobile-lcdc
 maintainership
Date: Mon, 30 Nov 2026 16:33:20 +0900
Message-ID: <20261130073320.64363-1-laurent.pinchart+renesas@ideasonboard.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Geert has taken over shmobile-lcdc maintainership and I haven't worked
on the driver for a while. Update MAINTAINERS to reflect this.

Signed-off-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0afa391498d0..d72996b3c0df 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9148,7 +9148,6 @@ F:	Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml
 F:	drivers/gpu/drm/renesas/rz-du/
 
 DRM DRIVERS FOR RENESAS SHMOBILE
-M:	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
 M:	Geert Uytterhoeven <geert+renesas@glider.be>
 L:	dri-devel@lists.freedesktop.org
 L:	linux-renesas-soc@vger.kernel.org

base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
Regards,

Laurent Pinchart

