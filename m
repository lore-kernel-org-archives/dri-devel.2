Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47544606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JATzFt+H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA5A5112A9A;
	Thu,  3 Dec 2026 18:41:02 +0000 (UTC)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01AFE10E4DF
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 18:40:56 +0000 (UTC)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so84657b3a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 10:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796323256; x=1796928056; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dcghi5dHgZh7ZmYncSzK+uRWCczAiclTn9yPxLahk6Q=;
 b=JATzFt+HbDk59qkpvjZwiSG7mUzOlGbxXWGSOWpblop210DmbK/xeCsTSUcsqktKZ4
 gztVkK2azoHmRrf1RjkVuEmGlUWhoJWxwTR0U0UJtZG/0JpTlsRzHD2DF/nUalprYTlD
 6EuFqhwHxRT1xb8IjW3soG5D4suVkgFcRiqy/wgrLdzkqnuig5gC/sbZSmwtjK8cnbym
 v46lq9XDLkoL2vqa6+Zp9Rk3Sxqp3qzDIOX2PKdGfbB3eYIiz+jUa2UpmvyxxEie+yur
 lT6WZiR+PWACrFvLjZZgNOawEjKYikYrjBhLlguoJ4KzZhTl5xYH5iJP+Bpal6+/KnXg
 S3AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796323256; x=1796928056;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=dcghi5dHgZh7ZmYncSzK+uRWCczAiclTn9yPxLahk6Q=;
 b=cZG/KQn7SgN5Ar+c5hgoKZ+CaCSr/XFjTFXSngvA+8PsT+1VvITFR10bSybXw3OdNC
 B2vR/A1qIHneWncb4sl26QQpN/Pew1JYu/3Er2xpML9ooJ4d7s9fCI2g00DuE2qM4l04
 nwqfLIn/ZD/Wh36EHMU/qvqdWAGDEPwqnd6SB5STLyERWtAZ8d7tz+pe4N2d81CqNE9B
 TVEY8OK7cPQo2RapSzfxTQEJCKR0qK7YsQ53lq3/2uIzvWgV1AlYRxezWWMPuTX1WWvT
 hNNnLv+JEHuxGjLYOASrCyF7MRYqsaorDGYWqRtx77otPO2xn8vEl3qU/MQS7gZY10hJ
 Gedw==
X-Gm-Message-State: APuU4Z/z1M5TpZ1POMywezsskSrvB3RhtPqmjIuPhTWhnAVQYvp3r0Or
 I5Hs57F30bJ1NHFlWr3wmkWejWG3MvljSP00LXovmAODDu9KUtEAlwlw
X-Gm-Gg: AZFdTZfGe6ELkLaJa1ZQDFhbGHTw+mxcqbqSblbixbSldcaT876dd1XtTWrrfn9NReu
 JL8F9Wt/SUDknYkx3JIu+u/2KAeJDeL6vZ0I8VSC0mAD9wRTV8U4NvtctCwCmHQ0iyYbWrsKNx9
 4XxIHd8a/NctHb4W5sH0mo2vzY1n+ZAoJLfKQOZ3+PrYdEZCpqoITM6p4LUbOib2jSie5skMPoq
 IKmmHxyu7thVof1DC8g8swOWXvtuFNTxZXfB5n54vCqh3AP9xEQkxQ4z0tuYVuTiDtgTk/AV4Ox
 jKbzVpKfKFZhv7/pmvqQtQ4vfLvdx5cZtw474NzOhqvHrnu2yz6QkswLEpfrg/ZW1L9nMOiqoOO
 XwIomwEObrjpKAFeBcYWMPgjHVb/UvuZy6eQGh+hpF30M1sHdL/IJATOdNHfbuqM924JUMcA3ro
 NdustvJ3Nh+7glflDcKUVV/mNZpfL1RrzSrVI5wuoqL2YiBhIXHpNHRBgHSXEqiXE1gheuW5Atu
 fiiiUhpT/O1w8zSpcY6TSqVwJgsVbhUtRYVW6hETIEotJOwXFeav2z3iRF/2xToKkNcqKMMQFjt
 W+lK2pAWlcWQ7nHo9RglTPJfrQR7wRCCHF3Tynd8nckrHVZHLLFau8uGCoCs8xZ5xMkrbzdX4ob
 nqywPrz6WqK9CTj08ckfGyNNggyAk7yBniynLz5Y=
X-Received: by 2002:a05:6a00:1d8b:b0:881:fffd:26ab with SMTP id
 d2e1a72fcca58-8c87bfa89d3mr44415423b3a.24.1796323256338; 
 Thu, 03 Dec 2026 10:40:56 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com.
 [34.125.16.32]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de1397c685sm1668b3a.55.2026.12.03.10.40.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:40:55 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 03 Dec 2026 10:40:40 -0800
Subject: [PATCH] drm: fix drm_master_check_perm bypass
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-drm-master-v1-1-26b472a3607a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKe3EWsC/yXMyw5AMBBA0V+RWWvSVjziV8SidDASj8wgEvHvi
 uVZ3HuBIBMKlNEFjAcJLXOAiSNoBzf3qMgHg9U2M1YnyvOkJicbskpto01WpL7zOYRgZezo/GZ
 V/Vv2ZsR2ew9w3w9ZYdJEbgAAAA==
X-Change-ID: 20261203-drm-master-52b01685dfd7
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Emil Velikov <emil.l.velikov@gmail.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4694; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=0eHn5xA+HndzopA9SMR6PVvFeZbd8npKdVikySY0LEI=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNmC27f9t3ko4amzSStxu8rZ1TP3LfRIuSm+957pnAeHD
 l68u+z1s45SFgYxLgZZMUWWnUqfvwZmFF6+I9y4DmYOKxPIEAYuTgGYyJl6hv9x3O7ha25vPJOX
 +lTuSc3+/9Zr0s+01t5ZcnuyPrv4rT8VjAyLZ15/mMNjkHMpQL+y7+8tzldxZ9YX3PzAqlSfefG
 TUykPAA==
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
---
 drivers/gpu/drm/drm_auth.c |  7 ++++---
 drivers/gpu/drm/drm_file.c |  9 +--------
 include/drm/drm_file.h     | 22 +++++++++++-----------
 3 files changed, 16 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/drm_auth.c b/drivers/gpu/drm/drm_auth.c
index e5013b870ba06..9fa30b3ff52a4 100644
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
@@ -232,8 +233,8 @@ static int drm_new_set_master(struct drm_device *dev, struct drm_file *fpriv)
 static int
 drm_master_check_perm(struct drm_device *dev, struct drm_file *file_priv)
 {
-	if (file_priv->was_master &&
-	    rcu_access_pointer(file_priv->pid) == task_tgid(current))
+	if (file_priv->master_pid &&
+	    file_priv->master_pid == task_tgid(current))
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
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261203-drm-master-52b01685dfd7

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>

