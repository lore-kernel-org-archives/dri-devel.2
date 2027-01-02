Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CA5606A685
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 08:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nate.com header.i=@nate.com header.a=rsa-sha256 header.s=s20231130tx header.b=aL1MINrT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B521F10E0F7;
	Sat,  2 Jan 2027 08:43:59 +0000 (UTC)
Received: from mailmtx2.nate.com (mailmtx2.nate.com [117.53.114.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 633BA10E0F7
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 08:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=nate.com;
 s=s20231130tx; t=1798879429;
 bh=hXv8Iz0BNEC0+w02U+PBqF7XEPxvCWr4NdYr1lD6xRw=;
 h=Date:From:To:Subject;
 b=aL1MINrTKFldEn0adhcMx8ya5acHxrnLk8qCRxxzyyaueNJFwV9iicL3VCgxVYnZb
 YMVIsTLl4RPVXWDAApYCHXOnS/9Arkep/2kCH7C2HPtbcl/IxK36rO4HSwSOKnLr3R
 vGLFPE2LrILs+Xxcbn8s+J3E5UnGxafZpe4nqhqc=
Received: from [121.143.20.106] ([121.143.20.106]) 
 by mailmtx2.nate.com ([117.53.114.18]) 
 with ESMTP id 1798879418.590935.139954874980096.mailmtx2 for <>; 
 Sat, 02 Jan 2027 17:43:38 +0900 (KST) 
From: Hwangyu Choi <asdsxc@nate.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Hwangyu Choi <asdsxc@nate.com>, Haneen Mohammed <hamohammed.sa@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>,
 Oarora Etimis <oaroraetimis@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 =?UTF-8?q?Jos=C3=A9=20Exp=C3=B3sito?= <jose.exposito89@gmail.com>,
 Sebastian Wick <sebastian.wick@redhat.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/vkms: Register configfs last in vkms_init()
X-TERRACE-DUMMYSUBJECT: Terrace Spam system *
Date: Sat,  2 Jan 2027 17:43:24 +0900
Message-Id: <20270102084324.164-1-asdsxc@nate.com>
X-Mailer: git-send-email 2.40.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TERRACE-SPAMMARK: NOT spam-marked.                              
 (by Terrace)                                            
X-TERRACE-PEERIP: 121.143.20.106
X-TERRACE-SID: 1798879418.590935.139954874980096.mailmtx2
X-TERRACE-CLASSID: Terrace Spam system                                      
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vkms_init() registers configfs before it creates the default device,
and does not unregister it when that fails. A failed load then leaves
the freed vkms_subsys linked in configfs (list corruption on the next
load, use-after-free on mkdir).

Unregistering it on the error path is not enough: a mkdir during
vkms_init() can create a device that configfs_unregister_subsystem()
cannot remove. So register configfs after the default device is
created, and destroy the device if the registration fails.

Fixes: 13fc9b9745cc ("drm/vkms: Add and remove VKMS instances via configfs")
Cc: José Expósito <jose.exposito89@gmail.com>
Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Hwangyu Choi <asdsxc@nate.com>
---
v3:
- Shorter commit message, without the fault injection background and
  logs, which are in v2 (Oarora)
- Add the Reviewed-by tags from v2, no code change
- v2: https://lore.kernel.org/all/20261227115308.1432-1-asdsxc@nate.com/

Sashiko is right about v2. If configfs registration fails after the
card is registered, a card fd opened in that window can still reach the
freed config in vkms_connector_detect(), even with [1]. My v2 test note
and my reply to v1 on the open card case only covered a failure inside
drm_dev_register(). This is the same bug I reported on Sebastian's
series [2], and with [1] and [2] the fd gets -ENODEV instead. I left the
code as is, since Louis reviewed v2 with this in mind.

The v2 test kernels also had the drm_minor_alloc() fix [3], but this
patch does not need it. Louis: the rcu_barrier() note for your v8 15/42
[4] from v2 still applies.

As in v2, Claude Code (Claude Opus 5.5) wrote most of the patch, the
commit message and the tests. I checked the code and the logs, and I am
responsible for this patch.

[1] https://lore.kernel.org/all/20261207114202.3068-1-mjambigi@linux.ibm.com/
[2] https://lore.kernel.org/all/20261205001701.1125045-1-sebastian.wick@redhat.com/
[3] https://lore.kernel.org/all/20260929094322.1874-1-shechenglong@xfusion.com/
[4] https://lore.kernel.org/all/20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com/

 drivers/gpu/drm/vkms/vkms_drv.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index f851cef..dcee3d4 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -222,12 +222,8 @@ static int __init vkms_init(void)
 	int ret;
 	struct vkms_config *config;
 
-	ret = vkms_configfs_register();
-	if (ret)
-		return ret;
-
 	if (!create_default_dev)
-		return 0;
+		return vkms_configfs_register();
 
 	config = vkms_config_default_create(enable_cursor, enable_writeback,
 					    enable_overlay, enable_plane_pipeline);
@@ -235,14 +231,27 @@ static int __init vkms_init(void)
 		return PTR_ERR(config);
 
 	ret = vkms_create(config);
-	if (ret) {
-		vkms_config_destroy(config);
-		return ret;
-	}
+	if (ret)
+		goto out_config;
+
+	/*
+	 * Register configfs last. Once it is registered, userspace can create
+	 * devices that hold module references, and a failed init cannot
+	 * remove them.
+	 */
+	ret = vkms_configfs_register();
+	if (ret)
+		goto out_destroy;
 
 	default_config = config;
 
 	return 0;
+
+out_destroy:
+	vkms_destroy(config);
+out_config:
+	vkms_config_destroy(config);
+	return ret;
 }
 
 void vkms_destroy(struct vkms_config *config)


