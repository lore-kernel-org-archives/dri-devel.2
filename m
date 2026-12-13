Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14335606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtFEfFGm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58EA410F871;
	Mon, 14 Dec 2026 17:23:41 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D2EC10E26F
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:00:39 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b5e015ce05so1625001a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 00:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797148839; x=1797753639; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9mXLQNcSSBJ/f9tZG+ih5LBdIsX0FTPqpU9oKw1wWKQ=;
 b=MtFEfFGmLcnKMLIOmFq1GBDhVjGKOPMeCx03TJCO6Kr6t0jMm5IkOfJkLDlN54b7bX
 cN0gUZjUrYAMIQboRZPCW0vk3YE8dW9IYZ3Z6Va2cpLhxLdalnEfub7tcLniMP5s67XX
 hna5x7FNvB5GztAA53wz4ZbZ5K8KXjmK1cFHnobkOPUIGdgrX8iHaLLawqgol0Wiwfkv
 tp2ldpGWsil5ScFQcB38l0qne9+19fTRDhr8yQGxmlZCQ0V40e1s7k7BjKyRqsQbp9dS
 05n8uVu0SfIK7C/jib/WHb3yVKB54xy1pnAH9NbeE82eZQV7S17Pk8T1vabgbjv4fUiq
 3VmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797148839; x=1797753639;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9mXLQNcSSBJ/f9tZG+ih5LBdIsX0FTPqpU9oKw1wWKQ=;
 b=Mp8aPnQZIDVA4QUBV0vy+53xPxmTWHMW/Vhg4LUbofIGCe8/qqHMYtTBwycy9WFRA6
 ZzlMzX+BzNmFJpwX78fWgFToevhzuYwB8mjgfROThlmjv+EFFykmIRdSWxrnV+97JjsZ
 HoJHZoJMlZcdHpB1DmO+mGvNbxl/jpJTAv+UUs4XtMfZnov606y/K4BY8+hQ+h3+XjFB
 4JgLYkBHl0LsQj7oppARgZDzecdMAhZ51Wa4NdlgqU1jIiENn88qZ8gcH3mg2NZBO3TD
 /Del5qsY+FebyD81qHHjB18j0thj/N+mGBQtqUfeLNfZ9G8QrUCmiZjKbx6qzq2Sf44I
 +nYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGHl4lOLn1ZbjGYIL0miozQOXOKgs4ZEVXPZXd737iQA881KC/VKJhooTfVI99JZtqGDJbl6OtkG7U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH5DiiWB7ebSxCcgySIOFvkeQ3J0ppVx/GyyFZ0E3tRRKdy65fq
 EGWG2uEHslPkjwR+PfG2FyzNDzBwRK/SIH/0juAokPomisUYp/5Vu4yx
X-Gm-Gg: AZFdTZdNc+o+79qe9WIBSKRUhD37U6hIv/BOixg2rkBo5mTIhZg9X80/nbQq2V9jlng
 rqOfb8msCWEqEj1d83ZLSH2uGuMk7QuCwADw6eTtl4e+1iO7ZpenzDXYDbEszQm0QuUzHK6vUmC
 dyWFHWNGeqmgIkCjSHbHmq1kzrqopGGm8fOWCPyFVeBekw4Wo2Q0wC/hIhQL/YpTeoxpN7QQ78m
 lC9m9GjZr9dzAaiF6UP1Yxf0lgV3Ts64JwyuQeNt8V00mkPAQh58UFy+r8BHDDB7GsA2PVjHUos
 p+RxUmox8r6XgLQ2b2NzLMkkdVPHEBQH3LXS5K6RNyjmBFCSZ4F7qFoiZ7a6H6BlrJN80H9rAgj
 xHJ/h9VCfeWJLJF9NLJUnzyveDgkIsdbXRn04itckwaouETyktZf0XFMqBxPVmn4L6jKRIzB48Y
 +r+pyDtaOl+R8tMK06G4Uu1QUYReNQBtEqEKAdgvPLjfY0mBghC+ZiqOOH9aNrI1NhBW9nPVxqA
 5jl+zufCvYL7RTxwAcldZBYZvlSESEGkbJrShsSh99xjVi2FxT38XRQCGZoZgZw0WZjeHYXCAAc
 czlSp9t/c1nxmuAKPOhQLcVm9YvzgD1+7GmFmR/3dJ31kAsG2KHEvbdJcHHsDYjM2FrJjOQNzDp
 PO0j7zMHQhDBo3zbHP8h8K1g4WOpRuZuZMADU4R7Fg3yCbsp0PLAXWDQWP7Fb09q2c3fquQiQrm
 OP8/cxzyH0pnGACIbwl3vVtv9KqUXjAPtA0uQ=
X-Received: by 2002:a17:90b:5610:b0:3b5:a3:442a with SMTP id
 98e67ed59e1d1-3b8ea018905mr2229159a91.40.1797148838878; 
 Sun, 13 Dec 2026 00:00:38 -0800 (PST)
Received: from steven-studio-System-Product-Name.tailb2763c.ts.net
 (2001-b011-7013-bacd-097d-7a7d-7849-2613.dynamic-ip6.hinet.net.
 [2001:b011:7013:bacd:97d:7a7d:7849:2613])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8c6ce177esm10155824a91.13.2026.12.13.00.00.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 00:00:38 -0800 (PST)
From: Che-Wei Yu <stevenyu.supreme@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Imre Deak <imre.deak@intel.com>, dri-devel@lists.freedesktop.org,
 Che-Wei Yu <stevenyu.supreme@gmail.com>
Subject: [PATCH] drm/tests: connector: Don't tear down the dynamic connector
 twice
Date: Sun, 13 Dec 2026 16:00:32 +0800
Message-ID: <20261213080032.680640-1-stevenyu.supreme@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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

drm_test_connector_dynamic_register_cleanup() unregisters and puts the
test connector, unregisters the device, and then calls
drm_test_connector_dynamic_register_early_cleanup(), which unregisters
and puts the same connector again.

The first drm_connector_put() drops the last reference, so the
connector's ->destroy hook, drm_connector_cleanup(), destroys
connector->mutex and clears the structure. The second
drm_connector_unregister() then locks the destroyed mutex. With
CONFIG_DEBUG_MUTEXES this triggers:

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0x1072/0x29a0

in the cleanup of the first drm_connector_dynamic_register test case.
The warning also turns off lockdep for the rest of the boot, so lock
issues in the KUnit suites that run afterwards go unreported.

Remove the redundant call to
drm_test_connector_dynamic_register_early_cleanup().

Found by running the DRM KUnit tests under KASAN and lockdep with the
help of an AI coding assistant.

Fixes: 9ce43bba6569 ("drm/tests: Add tests for drm_connector_dynamic_init()/register()")
Signed-off-by: Che-Wei Yu <stevenyu.supreme@gmail.com>
---
 drivers/gpu/drm/tests/drm_connector_test.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/tests/drm_connector_test.c b/drivers/gpu/drm/tests/drm_connector_test.c
index 2856294bafd..88ad6a94fe1 100644
--- a/drivers/gpu/drm/tests/drm_connector_test.c
+++ b/drivers/gpu/drm/tests/drm_connector_test.c
@@ -513,8 +513,6 @@ static void drm_test_connector_dynamic_register_cleanup(struct kunit *test)
 	drm_connector_put(&priv->connector);
 
 	drm_dev_unregister(dev);
-
-	drm_test_connector_dynamic_register_early_cleanup(test);
 }
 
 static void drm_test_drm_connector_dynamic_register_on_list(struct kunit *test)
-- 
2.53.0

