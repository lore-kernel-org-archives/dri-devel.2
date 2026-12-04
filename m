Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A4A606A32F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UhHH6NkB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B2B210E4B2;
	Fri,  4 Dec 2026 11:07:59 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE614112ED0
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 11:07:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 03B3EC026D7;
 Fri,  4 Dec 2026 11:08:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 25F16603C4;
 Fri,  4 Dec 2026 11:07:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 450F711EA18F3; Fri, 04 Dec 2026 12:07:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796382464; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=S5UvHN/j0C0rQhFmgUXtnoUoSM+OOsxiGHrq/FphHkg=;
 b=UhHH6NkBFycjTYCyvNoNlVG76O+QbvQLkeldvPGTS5mPDCN4E0kEh9Cj365IvjAqhje94q
 xPz+ca6JCOEsMh1uoG9Nb0PIV96Z5LLDhUQfI4ITnK38mobIPKppxYrstvGEwHOJCJ/EN4
 w+k8zRRaQPhtLUqgjoI55VEk2VCEYFU4dy1UofbXILAMPTqBOtCF8gpLlcKbYMNIdENZZ5
 OvX0flWt7V4epXofc/hT3eMCDvJ4qPkq/NsH60ONMdS2gdjwABn66XbaRKa8tNYmjr9lg9
 3AH0A93IBsPtO/iNFdCplFGr/JFiiOD+K5jekzK9Pq3rpE5AlNyfK/JEgVn+1g==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Fri, 04 Dec 2026 12:07:36 +0100
Subject: [PATCH] drm/probe-helper: reschedule output poll immediately if a
 delayed event is pending
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-drm-output-poll-10s-fix-v1-1-46fa0816517b@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDswScRKr1K6qDraEWtCJikF8
 e6Ndfk9eP8GylFY4VZtEPkjKn4tMJcK+tdznRhlKAZLtjGWahziG31OIScMflnQkOIoX+S6JR4
 75xxdobxD5DL/y/fHac3dzH06crDvP42rDJR7AAAA
X-Change-ID: 20261204-drm-output-poll-10s-fix-e480efb33307
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Daniel Stone <daniels@collabora.com>, 
 Marius Vlad <marius.vlad@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>
X-Mailer: b4 0.16.0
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

Before commit 9499d3bc41a2 ("drm: Send per-connector hotplug events"),
output_poll_execute() used to always send connector hotplug events when
mode_config.delayed_event == true (which was good), without taking
mode_config.mutex (which was bad).

Since that commit, it always takes mode_config.mutex before checking
mode_config.delayed_event (which is good, because delayed event needs to be
read-and-updated) but at the cost of having to reschedule when the lock
cannot be taken.

So now a delayed event could be missed for up to DRM_OUTPUT_POLL_PERIOD,
i.e. 10 seconds. This happens frequently (10~20% of the cases in my tests)
when writing the 'status' sysfs attribute, as in:

  echo on  >/sys/class/drm/card*/status
  #or
  echo off >/sys/class/drm/card*/status

This is because:

  CPU0                                   CPU1

  status_store() in drm_sysfs.c:
   * takes mode_config.mutex
   * calls connector->funcs->fill_modes()
   .   -> drm_helper_probe_single_connector_modes()
   .      -> dev->mode_config.delayed_event = true
   .      -> mod_delayed_work() // with zero delay
   .                    `-> wakes -----> output_poll_execute()
   .                                     -> tries taking mode_config.mutex
   * releases mode_config.mutex

The CPU1 code sometimes runs before mode_config.mutex is released, and in
that case output_poll_execute() reschedules 10 seconds later. When this
happens, a display or panel will react exactly 10 seconds later.

Avoid the 10 seconds delay by rescheduling almost immediately when a
delayed event is known to be present, so it will be picked up very soon.

Fixes: 9499d3bc41a2 ("drm: Send per-connector hotplug events")
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 drivers/gpu/drm/drm_probe_helper.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_probe_helper.c b/drivers/gpu/drm/drm_probe_helper.c
index 856b40fdaac4..fb93ae6f70e9 100644
--- a/drivers/gpu/drm/drm_probe_helper.c
+++ b/drivers/gpu/drm/drm_probe_helper.c
@@ -797,7 +797,13 @@ static void output_poll_execute(struct work_struct *work)
 	}
 
 	if (!mutex_trylock(&dev->mode_config.mutex)) {
-		schedule_delayed_work(delayed_work, DRM_OUTPUT_POLL_PERIOD);
+		/*
+		 * Cannot get the lock: reschedule after the default
+		 * interval, or "very soon" if a delayed event is pending
+		 */
+		schedule_delayed_work(delayed_work,
+				      dev->mode_config.delayed_event ?
+				      msecs_to_jiffies(10) : DRM_OUTPUT_POLL_PERIOD);
 		return;
 	}
 

---
base-commit: ae720e1e682846a3c23ba572d96a38f46709bef0
change-id: 20261204-drm-output-poll-10s-fix-e480efb33307

Best regards,
--  
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

