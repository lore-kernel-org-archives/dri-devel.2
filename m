Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EDD606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=p3KXxbHZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 282F810F1B4;
	Mon, 30 Nov 2026 15:17:22 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E21D10E23A
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 14:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1795962298; bh=9cUwnjO64mnAD/mXv0/VDg3+KfLpwi28eSY5hwBrz5c=;
 h=From:Date:Subject:To:Cc:In-Reply-To:References;
 b=p3KXxbHZKcB3f7lrottHXETkXDFHpZwWRI4ji348+FTqdG2KaSPGH0/7/f8PictHh
 QqXxbsY/Mg9uWgdmLlF/Br+Ws22HMEf6t3hQsIjDhbrb0Z/1Mja5JljAg6R10PXW5y
 /H/D2uvPmqjRKugpskp9lyQPB3M8fCjXjsFjQvfo=
Received: from [127.0.1.1] ([5.195.0.150])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795962234tmxqmo5zn
Message-ID: <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznSqTugOIIMC6TW6osxm6tCP90uy9xiO706IUEHUA4gJi199hJT7
 NPeH7ix6lN967q0x8GC5V044yOu7GsSJLM4ECZi52arR/cCUsXYeX70oNYAM01H+vzlnldztnU4e
 eEdQTO0roo/wqzuV8QCz30KWQ4YTEigp/wXS5hQQh72t7jGMJPebEUvX4GKQMgzY0247+kds/5ra
 Wfx2qEDYLOEyzquQ7l6sVFbvD2yAz3YrglT8CzdFT7CMvWvfHM5VAOkkrwHqlzUivpgMXkbDFse+
 lCFdW6BcJccrolJmNKft5+qLt/NmYZOi/Yv8oJB4J852OdwqYgCZPk1CYhYWlZHPrJvMI19qvgcS
 S0bnx8rB0rj5SwW7orGvXNtRMULDBE9TO2hnrZCYDcFd0E2jO6XR08W9dPHzWDUAfylQ909sQ8SF
 I9NOS6MIPrYrllsHlCzP4t5uR8+ocPRaFv96ybRS3YkczKZVvSRobQDyZEddvafxOxyVuv51KoaH
 xNVruHLNjE2VNaSovnZXg8fARyjF0JrTwtCcdLR/eX9FtKwTX6E8SLvSGTHdse5vtIKowCV7beLu
 T1/1EKDpZka/QvJlllPPwyE93DG80dwvRv5uk3GQeBnMAPcaZtDo/0Eg9dn9MtnzWPfOKj671OKp
 ibPlgtsE39AfpP1PFHumIza7+MLYHAr7Y3IhyuVKQx/4JUzp1jSW0zfoJl4fUjnz8e+oAQMu4bJB
 L2A4c84oY236vA7ydLmFtjR9Y0T4oA8jpFRzcHIigFCYrWZhjgauxm5O4AP0mprBzJ7k+iXEJdiR
 Waz/dqTAwUVZ8FfJlUK25PQObnbbMm7tJcEmniH75g2tSLzb42aW7nfl4ndqg4Kp56wWJ2q1HZqb
 lm3TAyWXefyK+PLXGzvCkogWuF/F752BbXoVyX7B12LPQUxFmlmBcrvE09tHL45IMX1/E98jUxrV
 /0Z+vdaBlrkCUaKhCGHQYQl5y/PadXjGj9A9lKFOOB2mb621zlb1+lKrVpo6dfEVwkseZfSamBlp
 iGWlJSCXLp8kszRomOPa2ah8m7iye4d7hUkNYmP2B7CLsaDL7+2RGEGQn5fAYMmjBD2le1Fg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 17:05:07 +0400
Subject: [PATCH 2/2] drm/sun4i: layer: stop frontend programming after resume
 failure
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <7f14cd334c1f1a04741c.2.20261129142251759689@1298662399.qq.com>
In-Reply-To: <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com>
References: <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com>
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sun4i_backend_layer_atomic_update() ignores a failed
sun4i_frontend_init() and still programs the frontend through MMIO. Now
that the runtime resume callback can report clock and reset failures,
stop the update before touching the frontend.

pm_runtime_get_sync() returns 1 when the device is already active, so
only a negative result is an error. On failure it retains the usage
reference, which the existing deferred-vblank path releases when the
plane is disabled.

Fixes: dd0421f47505 ("drm/sun4i: Add a driver for the display frontend")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/gpu/drm/sun4i/sun4i_layer.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/sun4i_layer.c
index cdfefbeee7b88..384e210d78503 100644
--- a/drivers/gpu/drm/sun4i/sun4i_layer.c
+++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
@@ -84,11 +84,17 @@ static void sun4i_backend_layer_atomic_update(struct drm_plane *plane,
 	struct sun4i_layer *layer = plane_to_sun4i_layer(plane);
 	struct sun4i_backend *backend = layer->backend;
 	struct sun4i_frontend *frontend = backend->frontend;
+	int ret;
 
 	sun4i_backend_cleanup_layer(backend, layer->id);
 
 	if (layer_state->uses_frontend) {
-		sun4i_frontend_init(frontend);
+		ret = sun4i_frontend_init(frontend);
+		if (ret < 0) {
+			dev_err(frontend->dev, "failed to resume frontend: %d\n",
+				ret);
+			return;
+		}
 		sun4i_frontend_update_coord(frontend, plane);
 		sun4i_frontend_update_buffer(frontend, plane);
 		sun4i_frontend_update_formats(frontend, plane,
-- 
2.34.1

