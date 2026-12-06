Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEC5606A32F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 02:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=A5PMkdNK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51ED110E046;
	Sun,  6 Dec 2026 02:54:32 +0000 (UTC)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C007F10E046
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 02:54:26 +0000 (UTC)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so12882395ad.3
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 18:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796525666; x=1797130466; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9hpd3lY8Bgm4z6+UgiBAPUW3Ywj606Z24unPU+cax98=;
 b=A5PMkdNKyUg41af0pp87ycGcl2Y4THmGAX5wzgOLSwTMxHsTV2QJT5Gf/pV/Pb4dXa
 yZbhUi4t4tfcMQnqoyjOHeUY9jYrfFgQSKSoK+KkNfYuAwTVONAuXF6qeKV6KzyMpnXB
 C9UMfuYhe27OsRVHz4bpTZncI7oSAktvIHycM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796525666; x=1797130466;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9hpd3lY8Bgm4z6+UgiBAPUW3Ywj606Z24unPU+cax98=;
 b=gF0+cs248asUG0yZ1cx03oSdkn9oTuidp0e9NLYwyEjghCe119FC4HRPDPPwh443nh
 UfnLhRYaeFYN32HJaVq3g+Uc79RZPBPh8NnAagktTprrUIh21Xqvdatiz9TYh5O7lh4i
 LyoM7wcz8thsJCCKIJcImIQOgh2pseGdJOXAtML8XXWA1tFV91ghicHzfW+AUIA5nRv3
 MDadFl6TgVQ8yfSOGTU3DyCgWHJ70w2t8nJlmINyjD5szSWDX0+MgYzaef6UGbkQs01h
 5nZ+kQcMOUB5PaIKg+06tClEHfGUzr24Xhn0dybPusomUn3tJyxGgq0rWB5uVKKisnG9
 FFYg==
X-Forwarded-Encrypted: i=1;
 AL+hErFL+nDnlY3nJBveRmJ1R2U/lU1zqCDnH2EZ9p2m8+4eXQY+vkv5uyx7sttPlcOBuGoaRQooug2NskI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE0Onlw4AbUBPaIW4mWiROrSQ8xs0RsfbkpoqFE7kXFvj98vS66
 Nt+tUnx17h8CuAoLyqzVwixij3/A6WMnJlQnMpfT5jQKMI9ghjS4iWODqMHYxlJbgfw=
X-Gm-Gg: AZFdTZex4F8PwzV/5R3R+0oMtn/BQ0V15Qgl9A4crFfJ0hHo+bSw78JOvf+ih5bZaHq
 9XqINlvuUqmIB2C+3IoEkwpGzc0iEaqWzH6Xkx0bmSs2Av6iRejdGfb+W5bJtY+IvCzgxGoEc1l
 tXPHwUR33u7mS3oZ41RibUTSJ/Xcl82pDtACtBz7ZllIQAr5sONyRFJwztpxVzw/+OPOlbOYtwr
 tTLbLixV/VGaCCMZOvVVwkqtUcFSOyYB3ibQ23zK11i1XLq3vVJtJdUZqrSqwi/smXKZtKX3DO7
 gxk0qveEjATWt6Whw8H8lHVQ2IK631i8g2okwgumc9tOr63Bgm/KanZi1dKKxTh/rJ7Og0drBWk
 hKnI1TvKHd3B+FGlmDa8MK2o/ipPA036NI+QmI699RXzRRfiUqMwM4G4W5kR0MHRCmejlNMKIt+
 sdF0w5A8jG9T2sL+ZXmWzZ2itJNKqlHljVypm3fOAkKJ4QZgHhGZbaCwKbvFEYtLPVsoR8bBvEX
 D78IQ+869FOG/SQ90fjMoV1g6JOyMG185ZTC1yA9waMTtDbYXMgJa248rY2P9x0rQU4DheP+joT
 iLsduoYgGePCoF5bqp5AKOHsAgpSDHS1+fLCWIW+XQM+hzbrmrlGdEcj/pEae8aFJBP7e3Vz3hv
 7fEoU4mpl9XyXtA==
X-Received: by 2002:a17:903:2284:b0:2dd:c053:82f1 with SMTP id
 d9443c01a7336-2f1ba13415dmr62046635ad.40.1796525666083; 
 Sat, 05 Dec 2026 18:54:26 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b79405d5sm31832785ad.47.2026.12.05.18.54.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 18:54:25 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] accel/rocket: Count a core only after it is initialized
Date: Sun,  6 Dec 2026 11:54:07 +0900
Message-ID: <20261206025407.560876-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rocket_probe() increments rdev->num_cores before rocket_core_init() has
called drm_sched_init() for that core, and the DRM device is registered
when the first core probes. An open() during the probe of a later core
therefore passes an uninitialized scheduler to drm_sched_entity_init().
That is accepted today, but [1] is going to reject it with -EINVAL.

rocket_job_open() also reads num_cores separately for allocating the
scheduler list, for filling it and for passing it on, while a probe can
change it in between.

Count the core once rocket_core_init() has succeeded and read num_cores
once in rocket_job_open(). A file that is opened while cores are still
probing only gets the cores that are ready at that time.

Link: https://lore.kernel.org/r/20261203140128.6813-7-tvrtko.ursulin@igalia.com [1]
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_drv.c | 14 +++++++++-----
 drivers/accel/rocket/rocket_job.c | 10 ++++++----
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 5d7805c41dc3..9252bf51ba34 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -181,19 +181,23 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->cores[core].dev = &pdev->dev;
 	rdev->cores[core].index = core;
 
-	rdev->num_cores++;
-
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
-		rdev->num_cores--;
-
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
 		}
+
+		return ret;
 	}
 
-	return ret;
+	/*
+	 * The DRM device is already registered: count the core only now that
+	 * it can run jobs.
+	 */
+	smp_store_release(&rdev->num_cores, core + 1);
+
+	return 0;
 }
 
 static int find_core_for_dev(struct device *dev);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 9dc3c1814ceb..c9aca3fcd2f0 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -533,21 +533,23 @@ void rocket_job_fini(struct rocket_core *core)
 int rocket_job_open(struct rocket_file_priv *rocket_priv)
 {
 	struct rocket_device *rdev = rocket_priv->rdev;
-	struct drm_gpu_scheduler **scheds = kmalloc_objs(*scheds,
-							 rdev->num_cores);
+	/* Cores can still be probing, list the ones that are ready. */
+	unsigned int num_cores = smp_load_acquire(&rdev->num_cores);
+	struct drm_gpu_scheduler **scheds;
 	unsigned int core;
 	int ret;
 
+	scheds = kmalloc_objs(*scheds, num_cores);
 	if (!scheds)
 		return -ENOMEM;
 
-	for (core = 0; core < rdev->num_cores; core++)
+	for (core = 0; core < num_cores; core++)
 		scheds[core] = &rdev->cores[core].sched;
 
 	ret = drm_sched_entity_init(&rocket_priv->sched_entity,
 				    DRM_SCHED_PRIORITY_NORMAL,
 				    scheds,
-				    rdev->num_cores, NULL);
+				    num_cores, NULL);
 	if (ret)
 		kfree(scheds);
 	else
-- 
2.53.0

