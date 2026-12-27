Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB522606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nate.com header.i=@nate.com header.a=rsa-sha256 header.s=s20231130tx header.b=kbEeXQNh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 573B210EAA4;
	Sun, 27 Dec 2026 17:22:18 +0000 (UTC)
Received: from mailmtx2.nate.com (mailmtx2.nate.com [117.53.114.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E87ED10E183
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 14:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=nate.com;
 s=s20231130tx; t=1798381119;
 bh=DRAHcUMbABrwuwqvTBvn4YRCkqTUSiz6WmUUEHxvqsM=;
 h=Date:From:To:Subject;
 b=kbEeXQNhq2dbwH191Armhrf1B8+l6Fe8bS4wzx5w6VT52ZpuYr28tPDD0maKCTqe2
 e6KcXd2cib+S2cpSFdsSAntf70oRzTvkaw9wA9IjCgcT9oro029IJue4nNnaSASmqr
 ij3V0sYm63k7Bl/bdX39oFN34qIegByzCBn2wPj0=
Received: from [121.143.20.106] ([121.143.20.106]) 
 by mailmtx2.nate.com ([117.53.114.18]) 
 with ESMTP id 1798381112.717820.139954889692928.mailmtx2 for <>; 
 Sun, 27 Dec 2026 23:18:32 +0900 (KST) 
From: Hwangyu Choi <asdsxc@nate.com>
To: Sebastian Wick <sebastian.wick@redhat.com>
Cc: Hwangyu Choi <asdsxc@nate.com>, Louis Chauvet <louis.chauvet@bootlin.com>,
 Oarora Etimis <oaroraetimis@gmail.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 0/2] drm/vkms: Fix races on ConfigFS device removal
X-TERRACE-DUMMYSUBJECT: Terrace Spam system *
Date: Sun, 27 Dec 2026 23:18:22 +0900
Message-Id: <20261227141822.537-1-asdsxc@nate.com>
X-Mailer: git-send-email 2.40.0.windows.1
In-Reply-To: <20261205001701.1125045-1-sebastian.wick@redhat.com>
References: <20261205001701.1125045-1-sebastian.wick@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TERRACE-SPAMMARK: NOT spam-marked.                              
 (by Terrace)                                            
X-TERRACE-PEERIP: 121.143.20.106
X-TERRACE-SID: 1798381112.717820.139954889692928.mailmtx2
X-TERRACE-CLASSID: Terrace Spam system                                      
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

I hit a use-after-free in vkms_connector_detect() while testing another
vkms patch [1], and this series fixes it. So the series fixes not only
the lock contention but also a UAF.

It reproduces as root with configfs only. There is no fault injection
and no race window:

  1. Create a vkms device in configfs (1 plane, crtc, encoder and
     connector) and write 1 to enabled.
  2. Open the new card and keep the fd.
  3. Write 0 to enabled, then rmdir the device.
  4. Call DRM_IOCTL_MODE_GETCONNECTOR on the fd.

After step 3, vkms_destroy() has only called drm_dev_unregister(), so
the ioctl still works, but the rmdir has already freed the config. In
step 4, fill_modes calls vkms_connector_detect(), which reads it.

Without the series, on drm-misc-next (5eb3613c6c87) with KASAN, I got
the report below 10 times out of 10:

  BUG: KASAN: slab-use-after-free in vkms_connector_detect+0x156/0x170 [vkms]
  Read of size 8 at addr ffff8881011943b8 by task conn_probe/1436
  Call Trace:
   vkms_connector_detect+0x156/0x170 [vkms]
   detect_connector_status+0xe3/0x150
   drm_helper_probe_detect+0x7a/0x140
   drm_helper_probe_single_connector_modes+0xa39/0x1730
   drm_mode_getconnector+0x511/0x1560
   drm_ioctl_kernel+0x184/0x320
   drm_ioctl+0x544/0xcc0
  Allocated by task 1392:
   vkms_config_create+0xa9/0x2d0 [vkms]
   configfs_mkdir+0x4b7/0xf30
  Freed by task 1443:
   kfree+0x2e4/0x620
   vkms_config_destroy+0x3cb/0x590 [vkms]
   device_release+0x8f/0xf0 [vkms]
   config_item_cleanup+0x12f/0x2a0
   config_item_put+0x5e/0x80
   configfs_rmdir+0x8b2/0xaf0

On a kernel without KASAN, booted with slub_debug=P, it crashes 10 times
out of 10:

  Oops: general protection fault, probably for non-canonical address 0x6b6b6b6b6b6b6bdb
  RIP: 0010:vkms_connector_detect+0x31/0x60 [vkms]
  Call Trace:
   drm_helper_probe_detect
   drm_helper_probe_single_connector_modes
   drm_mode_getconnector

With both patches applied on the same tree, step 4 returns -ENODEV, 10
times out of 10. I saw no oops or warning, and rmmod worked after that.
I got the same result with the series applied on top of my patch [1].
Both patches applied cleanly, with only some offsets and fuzz.

I only tested the connector path. I didn't test the CRC debugfs path
that Louis commented on.

Test environment: x86_64, QEMU q35 guest. The non-KASAN kernel also has
the module unload patch [2], which doesn't touch this path.

I used an AI coding assistant (Claude Code, with the Claude Opus 5.5
model) for this testing. It wrote the test scripts, ran them in the VM
and summarized the logs. I checked the logs and the results myself.

Tested-by: Hwangyu Choi <asdsxc@nate.com>

[1] https://lore.kernel.org/all/20261227115308.1432-1-asdsxc@nate.com/
[2] https://lore.kernel.org/all/20261207114202.3068-1-mjambigi@linux.ibm.com/

Thank you.

Best regards,
Hwangyu Choi


