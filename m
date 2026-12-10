Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3852A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=w8DDdD9O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 965FC10E806;
	Thu, 10 Dec 2026 07:58:12 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7711410E806
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 07:58:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 316274E41940;
 Thu, 10 Dec 2026 07:58:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 04752604ED;
 Thu, 10 Dec 2026 07:58:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0C91E11ED04E5; Thu, 10 Dec 2026 08:57:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796889482; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=DLV+IZtUzzCZLfLXpt8kG6sHCBqQfYH6rL8yel9DOdc=;
 b=w8DDdD9OWW2YHqDCDywYw/Bvid9o3XbSbWky8KAKcykcjPa62tSDGa3C6jlWZPD0KBBvCo
 0/JSR+PniIKcXrufjyvcJgrXAfp1rtTovI7ZOL2esQ1u9OiRB0DMCUKWOQpVI0Lh2idWAl
 NaVcx0XV5IzXJQ332oP7R6Q2uwZV9s47+cUizcGB8mLpw8WX9TB8QxGCxWKRiqJETW6Tcx
 oeUbTvD3eW+cd9N8hASeJ2jfjwgTo3/M4axhbBZZKBRDPZecJ73GlAn8UB/C89ao1rwUeN
 SixoE8hB00dEzWJbT8pj7LfqLxsm25nzUGHs5xvfFRcv+yK3Zscc+51RKb6Zow==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Thu, 10 Dec 2026 08:57:53 +0100
Subject: [PATCH v2] drm/probe-helper: reschedule output poll immediately if
 a delayed event is pending
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-drm-output-poll-10s-fix-v2-1-3c8864e05431@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0K6dkynIBBX3sOwoDDIGGRIW4iGc
 HcLHsDl+/n/v1V5ckxeXZNVOVrYs4wRzClRTV+PDwJuIyujTY5GZ9C6F8gcpjnAJMMAqD10/Ab
 KSk2dTdNUFyquJ0cxPp7v1Y/9bJ/UhP1ub/Tsg7jPoV5w7/23LAgIWd7VusT8goW9WZEw8Hhu5
 KWqbdu+qBqC1NIAAAA=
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
 zhou liang <liang.zhou@gehealthcare.com>, 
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

The CPU1 code sometimes runs before mode_config.mutex is released by CPU0,
and in that case output_poll_execute() reschedules 10 seconds later. When
this happens, a display or panel will react exactly 10 seconds later.

Avoid the 10 seconds delay by rescheduling almost immediately when a
delayed event is known to be present, so it will be picked up very soon.

As an unlocked read is added, use READ_ONCE() around it and add
READ_ONCE/WRITE_ONCE() elsewhere.

Fixes: 9499d3bc41a2 ("drm: Send per-connector hotplug events")
Co-developed-by: zhou liang <liang.zhou@gehealthcare.com>
Signed-off-by: zhou liang <liang.zhou@gehealthcare.com>
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
Changes in v2:
- add READ_ONCE/WRITE_ONCE() (sashiko)
- use mod_delayed_work() to avoid up to 1 second delay from
  reschedule_output_poll_work()
- use #define instead of hard-coded msecs_to_jiffies(10)
- Link to v1: https://patch.msgid.link/20261204-drm-output-poll-10s-fix-v1-1-46fa0816517b@bootlin.com
---
Changes in v2:
- add READ_ONCE/WRITE_ONCE() (sashiko)
- use mod_delayed_work() to avoid up to 1 second delay from
  reschedule_output_poll_work()
- use #define instead of hard-coded msecs_to_jiffies(10)
---
 drivers/gpu/drm/drm_probe_helper.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/drm_probe_helper.c b/drivers/gpu/drm/drm_probe_helper.c
index 856b40fdaac4..40b5b5a848ba 100644
--- a/drivers/gpu/drm/drm_probe_helper.c
+++ b/drivers/gpu/drm/drm_probe_helper.c
@@ -264,11 +264,12 @@ static bool drm_kms_helper_enable_hpd(struct drm_device *dev)
 }
 
 #define DRM_OUTPUT_POLL_PERIOD (10*HZ)
+#define DRM_OUTPUT_POLL_PERIOD_QUICK msecs_to_jiffies(10)
 static void reschedule_output_poll_work(struct drm_device *dev)
 {
 	unsigned long delay = DRM_OUTPUT_POLL_PERIOD;
 
-	if (dev->mode_config.delayed_event)
+	if (READ_ONCE(dev->mode_config.delayed_event))
 		/*
 		 * FIXME:
 		 *
@@ -309,7 +310,7 @@ void drm_kms_helper_poll_enable(struct drm_device *dev)
 		return;
 
 	if (drm_kms_helper_enable_hpd(dev) ||
-	    dev->mode_config.delayed_event)
+	    READ_ONCE(dev->mode_config.delayed_event))
 		reschedule_output_poll_work(dev);
 
 	dev->mode_config.poll_running = true;
@@ -637,7 +638,7 @@ int drm_helper_probe_single_connector_modes(struct drm_connector *connector,
 		 * locks. Fire up the poll struct instead, it will
 		 * disable itself again.
 		 */
-		dev->mode_config.delayed_event = true;
+		WRITE_ONCE(dev->mode_config.delayed_event, true);
 		if (dev->mode_config.poll_enabled)
 			mod_delayed_work(system_percpu_wq,
 					 &dev->mode_config.output_poll_work,
@@ -787,7 +788,7 @@ static void output_poll_execute(struct work_struct *work)
 
 		scoped_guard(mutex, &dev->mode_config.mutex) {
 			changed = dev->mode_config.delayed_event;
-			dev->mode_config.delayed_event = false;
+			WRITE_ONCE(dev->mode_config.delayed_event, false);
 		}
 
 		if (changed)
@@ -797,7 +798,15 @@ static void output_poll_execute(struct work_struct *work)
 	}
 
 	if (!mutex_trylock(&dev->mode_config.mutex)) {
-		schedule_delayed_work(delayed_work, DRM_OUTPUT_POLL_PERIOD);
+		/*
+		 * Cannot get the lock: reschedule after the default
+		 * interval, or "very soon" if a delayed event is pending
+		 */
+		if (READ_ONCE(dev->mode_config.delayed_event))
+			mod_delayed_work(system_percpu_wq, delayed_work,
+					 DRM_OUTPUT_POLL_PERIOD_QUICK);
+		else
+			schedule_delayed_work(delayed_work, DRM_OUTPUT_POLL_PERIOD);
 		return;
 	}
 
@@ -862,7 +871,7 @@ static void output_poll_execute(struct work_struct *work)
 
 	/* Pick up any changes detected by the probe functions. */
 	if (dev->mode_config.delayed_event) {
-		dev->mode_config.delayed_event = false;
+		WRITE_ONCE(dev->mode_config.delayed_event, false);
 		changed = true;
 		drm_sysfs_hotplug_event(dev);
 	}

---
base-commit: c157bf895df548f74ff90cc1ae63067ee5acac68
change-id: 20261204-drm-output-poll-10s-fix-e480efb33307

Best regards,
--  
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

