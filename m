Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7207A606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fy0eWv3f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0A0610E24D;
	Mon,  7 Dec 2026 07:12:41 +0000 (UTC)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACFC310E24D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 07:12:35 +0000 (UTC)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b421e8d111so1827945a91.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 23:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796627555; x=1797232355; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EziDOwaria52+MyKp/hLaSwOIAcMEoHNKDxMe8QY6GA=;
 b=fy0eWv3f/wqk7uYW8yzmIAOHOBqeJXO+9tkblS0eSD6GUJu2mritjBNcOGF8JW8yE8
 3UPYh29wIksDkEt19MZVqugMt4VIhUN/a2Hbl0ihXQ+EUTD8cGciLJqRZwlErkbOdWyk
 VnUxNQNDV2pTwp829Ke2oUeupn6rrQ9yVmiWI2Skqa7jsMbXpwBGUqrigqKeY4b5ssDp
 0aO9ZHFjmnt0A36acYWacwtsQ8f/qHlL1V48noCF5PVtbc4gnmLRavJ2OHFBIKk5TAdq
 2ddNwdSNHnKILI7rRaCgR7qwliNeXHX8dCUoLEj5N6HFEKISWWNQhgUgLVrP+tyNpifR
 JVCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796627555; x=1797232355;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EziDOwaria52+MyKp/hLaSwOIAcMEoHNKDxMe8QY6GA=;
 b=a1bhX7xTs834Yu4QdkzjQOEEOLHMO1aZPxczkhuHteaviXEHJuBqvn75slecEnnx/0
 M1jq+MIJZiPkjntxneyNX8XQl9tHFF8B3rEdLIgo9P6jj3RyLMYdNxC/uKbNcVHNFwrI
 nayMP2S/O2RTv2MBM3CgHI6voUgv+SRoJ0hA8mw33bI99uVtOf2OWMtuU6JeZYVvCZce
 hQP2qQA319kdIyrrl5uu9MeB0lnxbe6Iu8cNV5EgVv4z/6426WTW3cvuC8Kyp4QhJMAk
 I9dkfl0xl5BcSLcwRI0lAvCr631Lssz9sORg5NlKZc00A3NenziOADzRpO0AaF9tKtdj
 VYhA==
X-Forwarded-Encrypted: i=1;
 AL+hErEYGSr9686i7jGOIcGUkNKauEUarQTUj2lGrHBQxROSmt4KU5ePMl5LMBKkZboG/IbcQ6HlqDNdjzI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH4LQS43YUpvlO/xnOSYfitmgU+MqyMdx/FR3eLyOep26zROW4E
 C+p7lNKOYs6gQVQKhHXD7LtyQV8WYkMi9AuG6QAvR2ZEO8HofRwknl/6
X-Gm-Gg: AZFdTZed8l2NQXwynykloyvG62QTDT0hswQKc2BgXZ3kxmsXuVHIHMsqraTt2DYD+6w
 JyH9ZudSMHEqRX9wxpGAYi5kNy1kuqQlPS5WROeoq6n5SlDlmHdN4knckH0gB1Cv0EWudRGqWsO
 nZct2pIJ5qVsSi7inMkZGdFchKdAgww6iyfksVuYfitQXAXxAwjGmL8p5mpuGdN3WywbDQd4V1j
 LeL3XIeCS/YjcQ9LL280d+eEC03HCPrb2yL2BY8tEVSJk0iCO93xzX8el/uZddcqRjV4DdM+Xr7
 +3WBpbP07qPr1ooyFn6WODNqDZ4cZ6AmWYdyqFnB1RkFO52J76SAECNREYO/Wr3LBnoWCt0fUOw
 sfNb4G5iGl0une8zdCY4oRaPjZUWILcdW6v82JznIUtc07bg4BvaHRJLo1zh/DpvL9Yhe5DH4mL
 juLRZdvbKZQDxP9vZMtcEUPt1qTfhjTai9fTZDU3enebxbI+kjTvciYcXX0zAoHtadeqSJIJOj4
 4LA3fSs22EG33y3UYcVpdnLQYy62jTp7pDpjgEobIDpb+oqzAeT+N+ZF/OE6LUrNqqA6A4SrO3G
 fChsVgpvpDh9x6aUzvvrUzqOpR++VhLOK2sK31wod2BVg3Qa6bUFnD6VP0FwiQlWGCJulV7DGnY
 wi57foIjVf9+bPy+Ixe4Fo8DcMKYAbtsqqZobRUF2hFlAzmk=
X-Received: by 2002:a17:90b:4c4d:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b5e067af16mr8757830a91.28.1796627555096; 
 Sun, 06 Dec 2026 23:12:35 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddb881bfsm15433460a91.1.2026.12.06.23.12.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 23:12:34 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sam Ravnborg <sam@ravnborg.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: lt9611uxc: enable IRQ only after probe finishes
Date: Mon,  7 Dec 2026 15:12:27 +0800
Message-Id: <20261207071227.2606341-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

lt9611uxc_probe() requests and auto-enables client->irq before calling
drm_bridge_add() and attaching the DSI host(s).  Since bridge->hpd_mutex
is only initialized in drm_bridge_add(), an early interrupt can schedule
lt9611uxc_hpd_work() and hit an uninitialized mutex in
drm_bridge_hpd_notify(), or run while DSI attach is still in progress or
failing.

Request the IRQ with IRQF_NO_AUTOEN and enable it at the end of
lt9611uxc_probe() once bridge registration and DSI attach succeed.  If
probe fails earlier, err_remove_bridge frees the disabled IRQ cleanly.

Because the IRQ is falling-edge triggered and some interrupt controllers
drop edges while masked, split the status read/clear logic into
lt9611uxc_process_irq() and call it once after enable_irq().  This
drains any HPD or EDID event latched in 0xb022 during probe and updates
cached edid_read/hdmi_connected; both paths serialize under
lt9611uxc_lock() and only clear 0xb022 when non-zero.

Fixes: 0cbbd5b1a012 ("drm: bridge: add support for lontium LT9611UXC bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on x86_64, arm64, and drm-misc-fixes.  No
physical LT9611UXC hardware is available; tested in x86_64 QEMU (KASAN +
DEBUG_MUTEXES + lockdep) using real drm_bridge and genirq core with
simulated ocm_lock and 0xb022/0xb023 registers (unpatched triggers
DEBUG_LOCKS_WARN_ON on hpd_mutex; patched passes replaying/non-replaying
edge models, concurrent IRQ races, probe unwinds, and late
drm_bridge_hpd_enable() where detect() reads 0xb023 and wait_for_edid()
uses cached edid_read).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/gpu/drm/bridge/lontium-lt9611uxc.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
index b3bb7f2cebb3b..ffd23be9a0bee 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611uxc.c
@@ -132,9 +132,8 @@ static void lt9611uxc_unlock(struct lt9611uxc *lt9611uxc)
 	mutex_unlock(&lt9611uxc->ocm_lock);
 }
 
-static irqreturn_t lt9611uxc_irq_thread_handler(int irq, void *dev_id)
+static void lt9611uxc_process_irq(struct lt9611uxc *lt9611uxc)
 {
-	struct lt9611uxc *lt9611uxc = dev_id;
 	unsigned int irq_status = 0;
 	unsigned int hpd_status = 0;
 
@@ -156,6 +155,11 @@ static irqreturn_t lt9611uxc_irq_thread_handler(int irq, void *dev_id)
 	}
 
 	lt9611uxc_unlock(lt9611uxc);
+}
+
+static irqreturn_t lt9611uxc_irq_thread_handler(int irq, void *dev_id)
+{
+	lt9611uxc_process_irq(dev_id);
 
 	return IRQ_HANDLED;
 }
@@ -827,7 +831,8 @@ static int lt9611uxc_probe(struct i2c_client *client)
 
 	ret = request_threaded_irq(client->irq, NULL,
 				   lt9611uxc_irq_thread_handler,
-				   IRQF_ONESHOT, "lt9611uxc", lt9611uxc);
+				   IRQF_ONESHOT | IRQF_NO_AUTOEN,
+				   "lt9611uxc", lt9611uxc);
 	if (ret) {
 		dev_err(dev, "failed to request irq\n");
 		goto err_disable_regulators;
@@ -865,6 +870,9 @@ static int lt9611uxc_probe(struct i2c_client *client)
 		}
 	}
 
+	enable_irq(client->irq);
+	lt9611uxc_process_irq(lt9611uxc);
+
 	return 0;
 
 err_remove_bridge:
-- 
2.34.1

