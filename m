Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA18606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nate.com header.i=@nate.com header.a=rsa-sha256 header.s=s20231130tx header.b=XlRIdBYd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1030E10EA75;
	Sun, 27 Dec 2026 17:20:01 +0000 (UTC)
Received: from mailmtx2.nate.com (mailmtx2.nate.com [117.53.114.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A25C10E452
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 12:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=nate.com;
 s=s20231130tx; t=1798372923;
 bh=VDsbmwMkBvTUL8o1tKPWUxc9d9pp4cRe7RLhGLf7NOU=;
 h=Date:From:To:Subject;
 b=XlRIdBYdEIFUHXx1gv924CF2BWZyoI9pH5I1nVA4ReEGnvtihbGpmARiZj4rKcraX
 QpNC6u2n+XRTqAA3Np0d4LKo4YWrb+Acvv+GuUbR3x7v5G05K3K/iA+gYPBZUPYL5d
 1PjOv3Ct78wR33GpT9SuzTGWl9H1U/Zs4EC4Ub0g=
Received: from [121.143.20.106] ([121.143.20.106]) 
 by mailmtx2.nate.com ([117.53.114.18]) 
 with ESMTP id 1798372914.89616.139954996528896.mailmtx2 for <>; 
 Sun, 27 Dec 2026 21:01:54 +0900 (KST) 
From: Hwangyu Choi <asdsxc@nate.com>
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Hwangyu Choi <asdsxc@nate.com>, Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 =?UTF-8?q?Jos=C3=A9=20Exp=C3=B3sito?= <jose.exposito89@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/vkms: Don't fail the module load if the default
 device fails
X-TERRACE-DUMMYSUBJECT: Terrace Spam system *
Date: Sun, 27 Dec 2026 21:01:41 +0900
Message-Id: <20261227120142.669-1-asdsxc@nate.com>
X-Mailer: git-send-email 2.40.0.windows.1
In-Reply-To: <azDBwlaAn6KrQxCa@Oarora>
References: <20261227043219.1238-1-asdsxc@nate.com> <azDBwlaAn6KrQxCa@Oarora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TERRACE-SPAMMARK: NOT spam-marked.                              
 (by Terrace)                                            
X-TERRACE-PEERIP: 121.143.20.106
X-TERRACE-SID: 1798372914.89616.139954996528896.mailmtx2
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oarora,

Thanks for the review. v2 is here:
https://lore.kernel.org/all/20261227115308.1432-1-asdsxc@nate.com/

On Sun, Dec 27, 2026 at 08:59:51AM +0100, Oarora Etimis wrote:
> Failed module init must fail the load.

Agreed, v2 fails the load again.

> The card case belongs to the core module unloader, not to the driver: the
> unload path already waits for references to drain before freeing a module,
> and the init-failure path is missing that step.

Agreed. I tested Mahanta's v4 [1] with v2, and insmod waits until the
card is closed, then the load fails without an oops. So I left this
case to the core.

> vkms only needs to unregister configfs on the error paths and return the
> error.

I tried this first, but it is not enough because of mkdir. If
userspace creates a configfs device while vkms_init() is running,
configfs_mkdir() takes two module references. On the error path,
configfs_unregister_subsystem() just detaches the subsystem with the
device still inside ("Tried to unregister non-empty subsystem!"), and
nobody can rmdir it after that.

Without [1] the module is freed, and ls in that directory oopses:

  BUG: unable to handle page fault for address: fffffbfff8101c58
  RIP: 0010:configfs_get_name+0x88/0x130
  Call Trace:
   configfs_readdir+0x1f2/0x9b0
   iterate_dir+0x267/0xb30

With [1] insmod never returns (still waiting after more than 5
minutes):

  vkms: init failed but 2 reference(s) are still held after 10s

The race is narrow. I needed CPU pinning and SCHED_IDLE for insmod to
hit it.

[1] doesn't help in this case, because it only waits for the
references to go away. For the card, the open file holds the
reference, so close or process exit always drops it. For configfs,
the device itself holds the two references, and only configfs_rmdir()
drops them. But detach_groups() skips the devices made by userspace,
and the vkms directory becomes S_DEAD. From the code, rmdir then fails
with -ENOENT: by path the vkms directory is gone, and from a cwd
inside it may_delete_dentry() sees S_DEAD. Killing the process that
made the device (its cwd was still inside it) doesn't help either. I
tried that, and insmod was still waiting 5 minutes later.

In v1 I said registering configfs last only moves the problem to the
card. With [1] that is not true anymore, because the card case ends
when the card is closed. The configfs case never ends, so I think vkms
has to avoid it, and that is why v2 registers configfs last. It could
also be fixed in configfs, but configfs_unregister_subsystem() expects
the caller to remove all items first, and registering last is a much
smaller change. The -EBUSY gate I mentioned in v1 also works, but it
needs a flag that is set only after init succeeds, which is the same
as registering last.

[1] https://lore.kernel.org/all/20261207114202.3068-1-mjambigi@linux.ibm.com/

Thanks,
Hwangyu


