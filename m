Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16537606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=earCwKLC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64C291123FB;
	Wed, 16 Dec 2026 00:27:13 +0000 (UTC)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB9C01123FB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:27:06 +0000 (UTC)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso860053a91.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797380826; x=1797985626; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5ChwRzvliZ1veRw+DNhziAw4lJCldIqHmJmAZN7fVik=;
 b=earCwKLCgqpsCrZxC0kmPoxq9OdlZOemQ4ORCo5i1RKCULRA4f5eJuZFRruDMEWbFG
 4jqRQj2UqNQPS8zVDQmGNMBoPKfR3/4d8u0kXfDEuRNFszy5qksOJouymIk/ON8anqh1
 auBm8ZQRCB8fiegW9w4mE95ZWlL8b+wZRg4jRXDbcc27cqu9rAEeChgNO53DMgT6Gh7W
 aDwybR62X2000RqAFNB6LTVJSBPsMCIbN4jMXzqUlA1lpWFhdC4/0ZaoQWyktXjI9QY4
 NV04qRUW8gFllvWcqB6cScBg5LFJr9MbwCnATL/x7u1mGbKM6q/EdSHTJxZVCMI6lS2x
 +0gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797380826; x=1797985626;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5ChwRzvliZ1veRw+DNhziAw4lJCldIqHmJmAZN7fVik=;
 b=LShs1lHKFQ1iwnBY4HWuDyebUKCORK3mf4A4SBO45hKmfqRA5/A6ZLSwkrQUXrSr5F
 05OpX+/thE0RSzHFszyEmjgzK9c65i6CeACNbQ7UF5mURO/jCV1ARSMoPNpJImB5eTY9
 1W95ys1bE8Rbox7SBb+Yhm1eBs81oD3xPa0ysjx7NBgbsvQ6AAGCNiC60X6A0B/tmDcl
 pGtjqFgihQcBnC5EoCkpNvazO9qqRrlnYixJk8qhthu6fZJv4F4GlFgetv8vG16zvZfx
 2F3LzMjdQ54OuKC3II6+Vwv3vj6sXxmiY3knfORpWVetPhYAHx9s8osfWiHS1Z3A8hJc
 fevA==
X-Gm-Message-State: AB4q+uGuLxFitq9NzEtzxyI1GhhWQcqu3NLS35V9babxT7I0M5WAn2OT
 PpDuXvzqbwFSEJIf4O47Gs7hQ8VlAnani2rdD5XbFDx24E55kT7LJ0BG
X-Gm-Gg: AZFdTZf5Ztxbl8Md8fTrlVeHfTIeoVnzrgLUFq4sTjeJlnC2Kcvd7ehbl1noraLaNl4
 Xp7+nRZ7NO3mktKFkRV79+2DcxXhTl1Jgyuo+eOKT/FFccaDa5JLR0DYsFh7P9VcsZgbqoIVL2h
 WtoKzIAv0JTQG6dyQC9bviNzsqQgD7nSqzifZjQHyIt3bzj6bpIMa8tnJ5TQU2G2179sZQgDbAa
 uUqhun9CYJnomLR9Fvp9lXdhNi06jBPfrpdAgdvFPDxKvvUD+bOPYUARm2nLdvonrnXQxXL4Huo
 gn3AMC9JMlVfZQMw/lEDxxu3dyRG2Ye+Q982GKdmZR/2BbBCv2juNmnzh1KbrWyaAb3ONzi3vlR
 QCzFcr3xtKmgTJjkp4OOxMdhKVUVTzB6azkmu0c5nlzOUJufXc8t7qcXc9h6qF+mvgd5bUt94iT
 bbQ6NuhoS5deRc1msFR/36AF7ypiYWL3CKA7YgGIHm1QPc69XLkP53ELIkShdWEJlwIwQSTtyV6
 Z1JBR5867cxUnCVsKzr7kH80VHVQtoORuFYw8D9/2sf9gYdGuiRuYtDbf63MMxxFpSfDpzNEh3Q
 OkHx8xCtR1cN3cLrfxzksHSE2PTklcPYjOKW+GkJZWqdQwNpScvj1U1npcsjm1uePKryEp7qQnw
 YcA91D2IzrITZVZg1BGOzfHxaci3wBa7zWxxobYMdOWrshrgmMNYHekxlSydV
X-Received: by 2002:a17:90b:3c8a:b0:3b9:4b27:f14a with SMTP id
 98e67ed59e1d1-3b94b27f1fbmr431941a91.12.1797380826237; 
 Tue, 15 Dec 2026 16:27:06 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com.
 [34.125.16.32]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934a153aasm6795955a91.1.2026.12.15.16.27.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:27:04 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Tue, 15 Dec 2026 16:26:53 -0800
Subject: [PATCH v2] drm: fix drm_master_check_perm bypass
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-drm-master-v2-1-bfb6967b3e0c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMzaIWsC/22NQQ6CMBBFr0JmbU07SDGuvIdhUegAYyyYFhsN6
 d2luHX5kvffXyGQZwpwKVbwFDnwPG2AhwK60UwDCbYbA0rUCmUprHfCmbCQFxW2UulzZXtbwzZ
 4eur5vcduzY/Dq71Tt+RCNkYOy+w/+1tU2fsbjkoogbo91WhKLWtzHZzhx7GbHTQppS/ck8TGt
 gAAAA==
X-Change-ID: 20261203-drm-master-52b01685dfd7
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Emil Velikov <emil.l.velikov@gmail.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, Chia-I Wu <olvaffe@gmail.com>, 
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5820; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=wP/5WIDKCJBCs4j6CopsPmffU/+fcqbArtRcKuqwmmE=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNmKt677/gl6blcWZZtpGe358Y7dk5f53TPPlq/tMeQKi
 ud+/NK9o5SFQYyLQVZMkWWn0uevgRmFl+8IN66DmcPKBDKEgYtTACbSf5/hn8GuuLtJS4TsTr50
 +fVo7jWZm1KxkyYEd7Nrz4nSCLw5/yfDP7tDggYrGB77e8jt5FjydlpmM4ve/PUyl+WvObypYbj
 1lRsA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an unprivileged client races with a privileged orchestrator as
shown:

  unprivileged client (A)            privileged orchestrator (B)
  -----------------------            ---------------------------
  any ioctl:
    drm_file_update_pid()
      filp->pid = A
                                     DRM_IOCTL_SET_MASTER:
                                       drm_file_update_pid()
                                         filp->pid = B
                                         synchronize_rcu() <-- sleeps
  any ioctl:
    drm_file_update_pid()
      filp->pid = A
                                       drm_setmaster_ioctl()
                                         drm_set_master()
                                           was_master = true

the client permanently gains the ability to set/drop master because
drm_master_check_perm returns 0.

For example, userspace with systemd-logind can have this setup:

  vt1: active, xdg session c01, graphical, drm_file is current master
  vt2: inactive, xdg session c02, pure text, no drm_file

The unprivileged client can make TakeControl + TakeDevice dbus calls to
systemd-logind to open the primary node for c02 from vt1 or over ssh.
The new drm_file will have was_master==false. The client can easily
trigger the race from there.

Replace was_master with master_pid and update drm_master_check_perm to
check only master_pid instead of was_master+pid. drm_file_update_pid can
no longer affect drm_master_check_perm.

drm_file_update_pid used to check was_master without master_mutex. Now
that the check is unnecessary, remove it to get rid of the data race.
This has a (positive) side effect: /sys/kernel/debug/dri/0/clients
always shows the latest pids even for clients that can become masters.

Fixes: 1c7a387ffef8 ("drm: Update file owner during use")
Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
Changes in v2:
- describe a concrete example in commit message
- simplify master_pid check; no need to check for non-NULL
- Link to v1: https://patch.msgid.link/20261203-drm-master-v1-1-26b472a3607a@gmail.com

To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Christian König <christian.koenig@amd.com>
To: Tvrtko Ursulin <tursulin@ursulin.net>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Emil Velikov <emil.l.velikov@gmail.com>
Cc: dri-devel@lists.freedesktop.org
---
 drivers/gpu/drm/drm_auth.c |  6 +++---
 drivers/gpu/drm/drm_file.c |  9 +--------
 include/drm/drm_file.h     | 22 +++++++++++-----------
 3 files changed, 15 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/drm_auth.c b/drivers/gpu/drm/drm_auth.c
index e5013b870ba06..83f5b55453ad5 100644
--- a/drivers/gpu/drm/drm_auth.c
+++ b/drivers/gpu/drm/drm_auth.c
@@ -156,7 +156,8 @@ static void drm_set_master(struct drm_device *dev, struct drm_file *fpriv,
 	if (dev->driver->master_set)
 		dev->driver->master_set(dev, fpriv, new_master);
 
-	fpriv->was_master = true;
+	if (!fpriv->master_pid)
+		fpriv->master_pid = get_pid(task_tgid(current));
 }
 
 static int drm_new_set_master(struct drm_device *dev, struct drm_file *fpriv)
@@ -232,8 +233,7 @@ static int drm_new_set_master(struct drm_device *dev, struct drm_file *fpriv)
 static int
 drm_master_check_perm(struct drm_device *dev, struct drm_file *file_priv)
 {
-	if (file_priv->was_master &&
-	    rcu_access_pointer(file_priv->pid) == task_tgid(current))
+	if (file_priv->master_pid == task_tgid(current))
 		return 0;
 
 	if (!capable(CAP_SYS_ADMIN))
diff --git a/drivers/gpu/drm/drm_file.c b/drivers/gpu/drm/drm_file.c
index ec820686b3021..8e1db4f779926 100644
--- a/drivers/gpu/drm/drm_file.c
+++ b/drivers/gpu/drm/drm_file.c
@@ -271,6 +271,7 @@ void drm_file_free(struct drm_file *file)
 	WARN_ON(!list_empty(&file->event_list));
 
 	put_pid(rcu_access_pointer(file->pid));
+	put_pid(file->master_pid);
 
 	mutex_destroy(&file->client_name_lock);
 	kfree(file->client_name);
@@ -454,14 +455,6 @@ void drm_file_update_pid(struct drm_file *filp)
 	struct drm_device *dev;
 	struct pid *pid, *old;
 
-	/*
-	 * Master nodes need to keep the original ownership in order for
-	 * drm_master_check_perm to keep working correctly. (See comment in
-	 * drm_auth.c.)
-	 */
-	if (filp->was_master)
-		return;
-
 	pid = task_tgid(current);
 
 	/*
diff --git a/include/drm/drm_file.h b/include/drm/drm_file.h
index 6ee70ad65e1fd..a3379c98fb91a 100644
--- a/include/drm/drm_file.h
+++ b/include/drm/drm_file.h
@@ -214,17 +214,6 @@ struct drm_file {
 	 */
 	bool plane_color_pipeline;
 
-	/**
-	 * @was_master:
-	 *
-	 * This client has or had, master capability. Protected by struct
-	 * &drm_device.master_mutex.
-	 *
-	 * This is used to ensure that CAP_SYS_ADMIN is not enforced, if the
-	 * client is or was master in the past.
-	 */
-	bool was_master;
-
 	/**
 	 * @is_master:
 	 *
@@ -276,6 +265,17 @@ struct drm_file {
 	/** @master_lookup_lock: Serializes @master. */
 	spinlock_t master_lookup_lock;
 
+	/**
+	 * @master_pid:
+	 *
+	 * Process that first acquired master capability on this file, or
+	 * NULL. Protected by struct &drm_device.master_mutex.
+	 *
+	 * This is to allow the same process to drop or re-acquire master
+	 * capability even without CAP_SYS_ADMIN.
+	 */
+	struct pid *master_pid;
+
 	/**
 	 * @pid: Process that is using this file.
 	 *

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261203-drm-master-52b01685dfd7

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>

