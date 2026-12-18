Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F64B606A682
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EmHE+fCU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD8F61139A2;
	Fri, 18 Dec 2026 18:30:29 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 369AC1139A5
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:30:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id DEC0BC01332;
 Fri, 18 Dec 2026 18:30:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C6C276044E;
 Fri, 18 Dec 2026 18:30:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CB94F103C1A89; Fri, 18 Dec 2026 19:30:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618610; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=atk1B5L9J9QsNKvxXZdMvIIeHYggswrH1naBzJuHAR8=;
 b=EmHE+fCUCK+qSnLrwXBotAprHC4RE0QfrOfIK9rtkl35zsFA1ng9j6qx1GnAsTI9zFI+8A
 nEicmefpTy70j8RGNM/raX8t29qHZlaBd1G95AN29OSNJYndVSmTFJU0INTUuQvVZl7WjR
 cRhBrC4HgSviPivDvgmjWRcovmteOWFc8UlEHwfqTGe1EWfderMlxxw51uxCGuNSG0wzuM
 VCEnGs7t9KmUhqDUL5dI8IAMRfF2r+eXsZB7uIU0kLVdGon+mlgvV/N3diqhYNOpDN6PQU
 zyRG+L6/CADxoyVwU/0HfW83jvLnNpKj54DXK4L9GYOocW8fDjx2R7UfQXSEKQ==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:03 +0100
Subject: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0 for
 debug
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito@redhat.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=801;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=Eka4pxx4LbPZCTqRRY0lq1Uu7CqnMvejZ2Ab3FpglQs=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs3svnZgr4lsihT91kVZ5zyQYT4Ft//yfuiz
 3ss6Fv+PLGJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOItCg//WPyVFJp5dPNWigWOFA1nhSQIs2tw2Nv
 KC82iGj+rLKw46qwqFGW5w5izR/cUnsiwojlwY8cSc1cWO9L/Ahf4DNgHfAulXsZp4eGCelWzOZ
 +TyJ4Y7LCKxurwiPNOazch9/huEjXWxidT3NHmYYpoxylQl0LGb4+AJF0R9nyo4viUl/0H1sb8u
 dTlHf5WMYk//8M2nJpbHCQqMnvZme7lPJaTwMWoel6//jGddmApwDhep0JvchCfU4FFAAdbDfhM
 esIF6nONlJMcp/FqKZQbbwR435YGpcHBfqPwngynWu+BLlhMejpQyFQMewLwOtG0Al/lMk1+L/F
 jLaQ72E2juJpM5rVX8lgwnV7mm8w0mJtBQRuxuWkxmKljU0LkuTVaFnVMPBiWmorDUn+axKPVaQ
 3miNxixV9pQNHuH2ARPYw7h9IkOJUjXOjBcoL4iOmS92xh9YCDgjFg6y3Z9vWHM4ErRplQYKUCB
 8owvIw0K9yCPN2cNn15/+3R7jvXVhuDQdaKzwnEadhZO4pR6yERMxj4RsUcemq8D3/tgz8FYcUa
 Q9nyf53J1Uta1QmIp1Gb/WjsuCJneqA/ETxE+HOhrqJj2WcZJ7DQWELWk/vO7N2qWJvQMDWVp7g
 1WsaOC5L+1rJ0fGCKeJXr4Xg2quHUw9h7FMBlKglBP4kQP5U/Z5E=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3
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

Debug information are mainly read by human, so display human
readable values.

Reviewed-by: José Expósito <jose.exposito@redhat.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/vkms_config.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/vkms/vkms_config.c b/drivers/gpu/drm/vkms/vkms_config.c
index cccb5e0dc800..84574bfef38d 100644
--- a/drivers/gpu/drm/vkms/vkms_config.c
+++ b/drivers/gpu/drm/vkms/vkms_config.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 
 #include <linux/slab.h>
+#include <linux/string_choices.h>
 
 #include <drm/drm_connector.h>
 #include <drm/drm_print.h>

-- 
2.56.0

