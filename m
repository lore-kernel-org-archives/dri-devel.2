Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772BB606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OsIa+x8E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E229211319F;
	Fri, 11 Dec 2026 08:00:25 +0000 (UTC)
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com
 [209.85.128.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02B2710E1BA
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:41:16 +0000 (UTC)
Received: by mail-yw1-f176.google.com with SMTP id
 00721157ae682-8b4e2ec4b42so3112087b3.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chrisdown.name; s=google; t=1796960476; x=1797565276;
 darn=lists.freedesktop.org; 
 h=user-agent:content-disposition:content-type:mime-version:cc:to
 :subject:from:message-id:date:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uh6Qrp/9rr1Y42qVJUQBFpUJ9F0Oe0WEspxIoPZ/e6Q=;
 b=OsIa+x8Eh1qjCR8JCS/rIMEMigXl1NVJE9g0ft4SfqUcmPHhBZyZmW87ZMO13/hAZu
 R4WdvLACTcvh1hb/QM6SjeBGRtDF3FHyvvF4H6NDf485BajM2EOPfopGitqlvBPsbdPd
 +SUTEivAoH1YIdvWP/nuUsE5FhGxafGWMTrQE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796960476; x=1797565276;
 h=user-agent:content-disposition:content-type:mime-version:cc:to
 :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uh6Qrp/9rr1Y42qVJUQBFpUJ9F0Oe0WEspxIoPZ/e6Q=;
 b=deYXeG0BUGAkuq4dggZlHZJRrno6/M7/V83tMnmQxAQzhTlwqOBqqKRR7zSGcDVIyQ
 Eze1E5pbyt50MYEHVMVHDkt74ILil9sDoY6SYPdQK7ekmKaGX11Ird+GlWIDkJchdF4N
 BsgGwHv3m0Bzg0AVghqixACu+LuiF8g0ZVBkXPS1X9W2bZAR4vFS3WwXg2Vi3Nunx3AF
 i1AmbrR+ZqGgthNVwfIXdUO3KGsp7z/BQWRMnWiPFHHN/JG0cgQ4NVYOOogjrKccCw8L
 On6KuUebJXeYmIjNa/u7tpZjgu7QPlrCkdni9I1kEQaVUg+0zuRvrp8LhHkrQXDrmTIz
 HuYA==
X-Gm-Message-State: APuU4Z8JSfV0mVVY+ZGEou/8Ir8zsqSze9E9gxIo2HCEESUUXxGvAkzO
 Mg1XkzYewdCwDSlYaH0AfnadKV5GIJejV+0E41FIrQNLTwnnot3RajBIOXPZpuQZHVo=
X-Gm-Gg: AZFdTZcr07eIjls3WrydXn5Mx4+LohK2M/3xegQOk7EgNUde+dZV79OjHs/Cto0jM1/
 kl85C1DGwxRAjaMn5/RojRn5vckjLwZKW3+TfXu+CG3uJwyJkaiPFJCeThypir6O0sxmjDHwA2u
 05D7o5n0E2TYO+gKswXB1e8VquF+vID4viKwtrFXGSd1peZMhV+cQ66sc99y4+mtpgr+tf+jASs
 u76gpm/yPFAi+EHzZeynsu7znkiytXwOcT3+d7tjMysm3JBdFuiwXpTMgOekaHNmT7isu+J5tXP
 W2cFl20415qqtYGnXYDg1mbYPOtfwCAuXCFREIpTI/2Z7WkoZb7y/K/s7usdnPcRICdDKYpY0sn
 dyVMVy9zqUINN2GZRFG39syugbs7gGBRN/qAOKDwn8UAVYQcC/WH3uR32KEM0iEXcK92DdCMY5c
 rTzOk1df5FYI//fZPoRVESKVI7nJU7fDCtLvkuyvxhdrZOAkt0VaOvTllJZnVK2sQAeTEfgdPdx
 Mr1k5F+aw2Qg12kfV73PkUNSeA+m5+80TsE/yBxl7JaualKp4ViLv/aUOBY+wTA6nAFHc2jePyX
 sviXi9BXrJlc8DYGHevy9wPEx0oFMojenRA1ZDJRchIpbWADH+gqE/JAOvHJ4kbsrTEZBvePNTr
 aQbl2T/1yXzc/doKPQZPom6IzaEFbKX2mF6bwfufuRhZgs7gwwtY7gLGdnxERcv6JcaZGM88BJf
 ybNn1Np000+f5yNG9SneADTV8lVDaiFNWAOsHNcDSc2BqEsPaJfaHXJgYNK10HXpEtTmutkIvKs
 I2kOqQ/ILexqmjOkpE=
X-Received: by 2002:a05:690c:6d82:b0:8b3:7782:675d with SMTP id
 00721157ae682-8b75eaf37e4mr8461077b3.47.1796960475746; 
 Thu, 10 Dec 2026 19:41:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b75ec1691bsm5175457b3.41.2026.12.10.19.41.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 19:41:15 -0800 (PST)
Date: Thu, 10 Dec 2026 22:41:12 -0500
Message-ID: <4392a1898f282679524976034d9d66ad5dd26812.1796960450.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] drm/log: Give each drm_log console a unique name
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Jocelyn Falempe <jfalempe@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>,
 kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_log_register() registers a console for each DRM device.
Unfortunately, all of them are called drm_log with index -1. printk then
gives each one the index of the console= option it matches, or 0 when
it's enabled by default, so with three GPUs and console=drm_log0,
/proc/consoles shows:

    drm_log0             -W- (E  Np  )
    drm_log0             -W- (E  Np  )
    drm_log0             -W- (E  Np  )

Their printing threads are all called pr/drm_log-1 as well, since
nbcon_alloc() names the thread before printk has chosen the index. As
console= goes by the name and index, it also can't enable the console
of one GPU without the others.

This gets worse with the per-console loglevel series [0]. This series
adds /sys/class/console/<name><index> for each console. With it applied,
the second and third console above each print

    sysfs: cannot create duplicate filename '/devices/virtual/console/drm_log0'

and get no directory, so there is no way to set their loglevel.

Let's fix this by giving each console a unique index.

Link: https://lore.kernel.org/r/cover.1796617059.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/axrdlRWteFEe_aDw@pathway [1]
Fixes: f7b42442c4ac ("drm/log: Introduce a new boot logger to draw the kmsg on the screen")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/gpu/drm/clients/drm_log.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_log.c b/drivers/gpu/drm/clients/drm_log.c
index 9df4217dc322..c9f145249e8b 100644
--- a/drivers/gpu/drm/clients/drm_log.c
+++ b/drivers/gpu/drm/clients/drm_log.c
@@ -6,6 +6,7 @@
 
 #include <linux/console.h>
 #include <linux/font.h>
+#include <linux/idr.h>
 #include <linux/init.h>
 #include <linux/iosys-map.h>
 #include <linux/module.h>
@@ -29,6 +30,8 @@ static unsigned int scale;
 module_param(scale, uint, 0444);
 MODULE_PARM_DESC(scale, "Integer scaling factor for drm_log, default is 0 (auto)");
 
+static DEFINE_IDA(drm_log_ida);
+
 /**
  * DOC: overview
  *
@@ -348,6 +351,7 @@ static void drm_log_client_unregister(struct drm_client_dev *client)
 	struct drm_log *dlog = client_to_drm_log(client);
 
 	unregister_console(&dlog->con);
+	ida_free(&drm_log_ida, dlog->con.index);
 
 	mutex_lock(&dlog->lock);
 	drm_log_free_scanout(client);
@@ -439,14 +443,14 @@ static void drm_log_unlock(struct console *con, unsigned long flags)
 	mutex_unlock(&dlog->lock);
 }
 
-static void drm_log_register_console(struct console *con)
+static void drm_log_register_console(struct console *con, int index)
 {
 	strscpy(con->name, "drm_log");
 	con->write_thread = drm_log_write_thread;
 	con->device_lock = drm_log_lock;
 	con->device_unlock = drm_log_unlock;
 	con->flags = CON_PRINTBUFFER | CON_NBCON;
-	con->index = -1;
+	con->index = index;
 
 	register_console(con);
 }
@@ -458,22 +462,29 @@ static void drm_log_register_console(struct console *con)
 void drm_log_register(struct drm_device *dev)
 {
 	struct drm_log *new;
+	int index;
 
 	new = kzalloc_obj(*new);
 	if (!new)
 		goto err_warn;
 
+	index = ida_alloc_max(&drm_log_ida, SHRT_MAX, GFP_KERNEL);
+	if (index < 0)
+		goto err_free;
+
 	mutex_init(&new->lock);
 	if (drm_client_init(dev, &new->client, "drm_log", &drm_log_client_funcs))
-		goto err_free;
+		goto err_free_index;
 
 	drm_client_register(&new->client);
 
-	drm_log_register_console(&new->con);
+	drm_log_register_console(&new->con, index);
 
-	drm_dbg(dev, "Registered with drm log as %s\n", new->con.name);
+	drm_dbg(dev, "Registered with drm log as %s%d\n", new->con.name, new->con.index);
 	return;
 
+err_free_index:
+	ida_free(&drm_log_ida, index);
 err_free:
 	kfree(new);
 err_warn:

base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
-- 
2.56.1

