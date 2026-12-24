Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09ED606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VudqedHW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 405B710E84C;
	Thu, 24 Dec 2026 07:52:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D518210E08C;
 Thu, 24 Dec 2026 07:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798098709; x=1829634709;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=gYdjMXrtf2b6GXaQsJP5VS6Ve7qdL0zmQ0wQDUCRhEY=;
 b=VudqedHWLguuwiUZZMWvJMtL6Z5M4T033CTdm9vfoJgm4GZoZFqvCFek
 3uYAxN8pH0N+yQX/4LRbZ3EeqMkFyAvDfP/ObEi+TArryIXMSnwHt12XW
 gaiBkJyCFIv3UKYZN7MMUEeJIjAtTykYFYpsVPplIzk9k3PNszwLp76UP
 aslrej1HF317RPaQwSFn5xb8sqrS5+JP/wVeYluyp17qQG9OskTsNXpOK
 K6S2xAIRUbHBCAfiC3ncBoN9HHc5xoCROdEsS9iRAgAM0WYlUWcwWGSRo
 9yD7Xn3Cvu5Ro4WWMAHiVahZcoTTlXUdPCvNAJ1R1//BGPbu1/hJcjz9y g==;
X-CSE-ConnectionGUID: 9kghSoLWTSuX6+cThiB0bA==
X-CSE-MsgGUID: 5T2YhPkiTL6hwhIuxhD28Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1965117"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="1965117"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 23:51:49 -0800
X-CSE-ConnectionGUID: DMpg1gJSTLm8XafRh8vCEA==
X-CSE-MsgGUID: zbNfP+s0Rj2L7JXLsouWtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19820640"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa007.fm.intel.com with ESMTP; 23 Dec 2026 23:51:46 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, chaitanya.kumar.borah@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH 1/3] drm/client: Move building the atomic state into a helper
Date: Thu, 24 Dec 2026 13:21:31 +0530
Message-Id: <20261224075133.3183419-2-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224075133.3183419-1-suraj.kandpal@intel.com>
References: <20261224075133.3183419-1-suraj.kandpal@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build the client's atomic state in a function of its own, so that the
next commits can build it again with a different configuration after
the driver rejected one.

No functional change.

Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <dev@lankhorst.se>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/drm_client_modeset.c | 52 +++++++++++++++++-----------
 1 file changed, 32 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/drm_client_modeset.c b/drivers/gpu/drm/drm_client_modeset.c
index 122ca1bf98e6..ba33440f156b 100644
--- a/drivers/gpu/drm/drm_client_modeset.c
+++ b/drivers/gpu/drm/drm_client_modeset.c
@@ -1031,33 +1031,21 @@ bool drm_client_rotation(struct drm_mode_set *modeset, unsigned int *rotation)
 }
 EXPORT_SYMBOL(drm_client_rotation);
 
-static int drm_client_modeset_commit_atomic(struct drm_client_dev *client, bool active, bool check)
+static int drm_client_modeset_build_state(struct drm_client_dev *client,
+					  struct drm_atomic_commit *state,
+					  bool active)
 {
 	struct drm_device *dev = client->dev;
-	struct drm_plane *plane;
-	struct drm_atomic_commit *state;
-	struct drm_modeset_acquire_ctx ctx;
 	struct drm_mode_set *mode_set;
+	struct drm_plane *plane;
 	int ret;
 
-	drm_modeset_acquire_init(&ctx, 0);
-
-	state = drm_atomic_commit_alloc(dev);
-	if (!state) {
-		ret = -ENOMEM;
-		goto out_ctx;
-	}
-
-	state->acquire_ctx = &ctx;
-retry:
 	drm_for_each_plane(plane, dev) {
 		struct drm_plane_state *plane_state;
 
 		plane_state = drm_atomic_get_plane_state(state, plane);
-		if (IS_ERR(plane_state)) {
-			ret = PTR_ERR(plane_state);
-			goto out_state;
-		}
+		if (IS_ERR(plane_state))
+			return PTR_ERR(plane_state);
 
 		plane_state->rotation = DRM_MODE_ROTATE_0;
 
@@ -1067,7 +1055,7 @@ static int drm_client_modeset_commit_atomic(struct drm_client_dev *client, bool
 
 		ret = __drm_atomic_helper_disable_plane(plane, plane_state);
 		if (ret != 0)
-			goto out_state;
+			return ret;
 	}
 
 	drm_client_for_each_modeset(mode_set, client) {
@@ -1084,7 +1072,7 @@ static int drm_client_modeset_commit_atomic(struct drm_client_dev *client, bool
 
 		ret = __drm_atomic_helper_set_config(mode_set, state);
 		if (ret != 0)
-			goto out_state;
+			return ret;
 
 		/*
 		 * __drm_atomic_helper_set_config() sets active when a
@@ -1098,6 +1086,30 @@ static int drm_client_modeset_commit_atomic(struct drm_client_dev *client, bool
 		}
 	}
 
+	return 0;
+}
+
+static int drm_client_modeset_commit_atomic(struct drm_client_dev *client, bool active, bool check)
+{
+	struct drm_device *dev = client->dev;
+	struct drm_atomic_commit *state;
+	struct drm_modeset_acquire_ctx ctx;
+	int ret;
+
+	drm_modeset_acquire_init(&ctx, 0);
+
+	state = drm_atomic_commit_alloc(dev);
+	if (!state) {
+		ret = -ENOMEM;
+		goto out_ctx;
+	}
+
+	state->acquire_ctx = &ctx;
+retry:
+	ret = drm_client_modeset_build_state(client, state, active);
+	if (ret)
+		goto out_state;
+
 	if (check)
 		ret = drm_atomic_check_only(state);
 	else
-- 
2.34.1

