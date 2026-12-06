Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD561606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 17:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eNewIPss
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 434C310E9D7;
	Sun,  6 Dec 2026 17:22:58 +0000 (UTC)
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 788CA10E9EE
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 17:22:52 +0000 (UTC)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-341eff9e381so5503515eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 09:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796577772; x=1797182572;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RVArg0H8f9u/jQAH0tO9T74g3rJMh9qGOAHdollx+g4=;
 b=eNewIPssrSktR8GisNyWJWDZ+gDHEeoCX/eGDwldli6dmiAK9YJAh/K6HYxA9fgLeZ
 KIbRTorRRxEqScLIuha9NaekwX2bDN+BO/NS76kJQigFkNJc7iVYLw/BYfHJC1VkOjPV
 jT3DDCGVLsioxgw7utAXdXSXzdFi/glQEhJ87Pgfsl+oubGMuck7Jgl0vzXjOGY9ZvUO
 nlidUFUIMgc7Ti6IcI+83/m1siyf+ucdRrOp3kOIW6JeTw89FnB2TBg1iKaAyaFn4TsW
 CTYXyxywi8RfYhmRMZ4E0B9eyl7nwjO9Y5de9NTZuL5Rjn9AviENv6751d+2kZMx2H57
 HsIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796577772; x=1797182572;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RVArg0H8f9u/jQAH0tO9T74g3rJMh9qGOAHdollx+g4=;
 b=cwK4Sl3bRc4jG7VNkxR5oZpuIpzLf71S7D/uipGBb6e3GiQ7oY2s0O/LVWpyexiB+R
 pTU9ty3TRXPCyRLFNK6wKraq4Z49RcY4m7diUQQ+o6aD7YumEkhMTZke7IxA3gVHbgA8
 BJjMD/hBVFUpvLb97wZdPBakm8BIBNK6izhN/DKZ8Xoo60JTjtCjZgmv5o1bk+/zBPk+
 sErCmFdzQI24pLA2JylnHdljD7Ty4ne4N9dPL3kcTZ4k6vrkck1p58rxScGI0zMbiOxQ
 sklFGXBiFmyB9WNpnw37azgRmkToza7uEFb7N629P6rO+wT0lfuD2WVQGZQs5rLDyHLo
 /gKA==
X-Forwarded-Encrypted: i=1;
 AL+hErFjfgBlR2dMUQaqMEFbOFoLfagga1Lw2h2fsg69JX964EISAXEYaxx+Rk2+ZLggr7TUehkYcHkSAdI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Ujdcu5oqnIDoPW0oCZlIJz1d0o8YPxH/VXyx8bp/5Fdbvrky6
 DuMFIi/eLatk+9NhfU6FMFAFsMJhu299DzuJX3pr3xxLBSckZBIyWCtxKxLr/vdiHvoxTl/hlGe
 C7z0KhDbtAg==
X-Received: from dled5-n1.prod.google.com
 ([2002:a05:701b:42c5:10b0:1b5:a9b3:6bcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:1113:b0:15a:4155:3d9d
 with SMTP id a92af1059eb24-1b5d71202b6mr7828650c88.31.1796577771107; Sun, 06
 Dec 2026 09:22:51 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:42 -0800
In-Reply-To: <20261206172242.3911853-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261206172242.3911853-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172242.3911853-3-irogers@google.com>
Subject: [PATCH 2/2] drm/amdgpu: Wait for ualink xcp sysfs kobject release on
 remove
From: Ian Rogers <irogers@google.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xcp->ualink.kobj is embedded in struct amdgpu_xcp_mgr (adev->xcp_mgr)
and initialized with ualink_xcp_info_ktype, which lacked a .release
callback. During teardown amdgpu_ualink_xcp_sysfs_remove() calls
kobject_put(&xcp->ualink.kobj) and amdgpu_device_fini_sw() later frees
adev->xcp_mgr without waiting for final kobject cleanup (for example
under CONFIG_DEBUG_KOBJECT_RELEASE=y).

Add a completion-based release callback to ualink_xcp_info_ktype and
remove/put/wait for it in amdgpu_ualink_xcp_sysfs_remove() and the error
path of amdgpu_ualink_xcp_sysfs_add().

Fixes: f04ff7571eb2 ("drm/amdgpu: Expose ualink info under each xcp")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 29 ++++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h    |  1 +
 2 files changed, 19 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
index 5aa90f1271e4..a5a275c8d070 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
@@ -891,15 +891,16 @@ static const struct attribute_group ualink_xcp_info_group = {
 	.is_visible = ualink_xcp_info_is_visible,
 };
 
+static void ualink_xcp_info_release(struct kobject *kobj)
+{
+	struct amdgpu_xcp_ualink *ualink =
+		container_of(kobj, struct amdgpu_xcp_ualink, kobj);
+
+	complete(&ualink->kobj_unregister);
+}
+
 static const struct kobj_type ualink_xcp_info_ktype = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix):
-	 * xcp->ualink.kobj is embedded in adev->xcp_mgr;
-	 * amdgpu_ualink_xcp_sysfs_remove() calls kobject_put() and
-	 * amdgpu_device_fini_sw() later calls kfree(adev->xcp_mgr) without
-	 * waiting for final kobject cleanup.
-	 */
-	.release = NULL,
+	.release = ualink_xcp_info_release,
 	.sysfs_ops = &kobj_sysfs_ops
 };
 
@@ -1682,21 +1683,25 @@ static int amdgpu_ualink_xcp_sysfs_add(struct amdgpu_xcp *xcp)
 	struct amdgpu_device *adev = xcp->xcp_mgr->adev;
 	int r;
 
+	init_completion(&xcp->ualink.kobj_unregister);
 	r = kobject_init_and_add(&xcp->ualink.kobj, &ualink_xcp_info_ktype,
 				 &xcp->ddev->dev->kobj, "ualink");
 	if (r)
-		goto err;
+		goto err_put;
 
 	r = sysfs_create_group(&xcp->ualink.kobj, &ualink_xcp_info_group);
 	if (r)
-		goto err;
+		goto err_del;
 
 	/* pin info so it outlives this node regardless of teardown order */
 	kobject_get(&adev->ualink.info->kobj);
 	xcp->ualink.sysfs = true;
 	return 0;
-err:
+err_del:
+	kobject_del(&xcp->ualink.kobj);
+err_put:
 	kobject_put(&xcp->ualink.kobj);
+	wait_for_completion(&xcp->ualink.kobj_unregister);
 	return r;
 }
 
@@ -1719,7 +1724,9 @@ static void amdgpu_ualink_xcp_sysfs_remove(struct amdgpu_xcp *xcp)
 	if (xcp->valid)
 		sysfs_remove_group(&xcp->ualink.kobj, &ualink_xcp_info_group);
 	kobject_put(&adev->ualink.info->kobj);
+	kobject_del(&xcp->ualink.kobj);
 	kobject_put(&xcp->ualink.kobj);
+	wait_for_completion(&xcp->ualink.kobj_unregister);
 	xcp->ualink.sysfs = false;
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
index dc6c4a4cc1b2..0c4a79b52120 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
@@ -104,6 +104,7 @@ struct amdgpu_xcp_ip {
 
 struct amdgpu_xcp_ualink {
 	struct kobject kobj;
+	struct completion kobj_unregister;
 	bool sysfs;
 };
 
-- 
2.56.1.915.g69d5ec7298-goog

