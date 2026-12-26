Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6653B606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nate.com header.i=@nate.com header.a=rsa-sha256 header.s=s20231130tx header.b=dUHT6gok
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17C7510EA7C;
	Sun, 27 Dec 2026 17:20:04 +0000 (UTC)
X-Greylist: delayed 602 seconds by postgrey-1.36 at gabe;
 Sat, 26 Dec 2026 00:42:13 UTC
Received: from mailmtx3.nate.com (mailmtx3.nate.com [117.53.114.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0858C10E0D9
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 00:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=nate.com;
 s=s20231130tx; t=1798245127;
 bh=VNgg7qFjmsCAL25xx7bkvuBRKUidpvApPcYBT2OIocQ=;
 h=Date:From:To:Subject;
 b=dUHT6gokq8G4QTotxWoY+pSKpav/1XH337m0KiXkOU3YQktxH/R3WeExC+P04/Pac
 uS3obfO2KlXARCzrmYbQJk6+8j09am5mYyI/3F2T1ozwdnPtZmT/SjRn8SnYC0rJoy
 /VQg8oF583+llHZ9TpeEtLEn3QTDxHhhP6qGLr/4=
Received: from [121.143.20.106] ([121.143.20.106]) 
 by mailmtx3.nate.com ([117.53.114.18]) 
 with ESMTP id 1798245114.138966.140446335031040.mailmtx3 for <>; 
 Sat, 26 Dec 2026 09:31:54 +0900 (KST) 
From: Hwangyu Choi <asdsxc@nate.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Hwangyu Choi <asdsxc@nate.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Simona Vetter <simona@ffwll.ch>,
 Sam Ravnborg <sam@ravnborg.org>, shechenglong <shechenglong@xfusion.com>,
 stone.xulei@xfusion.com, chenjialong@xfusion.com
Subject: Re: [PATCH v2] drm: Fix NULL pointer dereference in drm_minor_alloc()
 on error path
X-TERRACE-DUMMYSUBJECT: Terrace Spam system *
Date: Sat, 26 Dec 2026 09:31:44 +0900
Message-Id: <20261226003144.1003-1-asdsxc@nate.com>
X-Mailer: git-send-email 2.40.0.windows.1
In-Reply-To: <20260929094322.1874-1-shechenglong@xfusion.com>
References: <85292368-03d6-49ce-b6df-3bf659347c0f@suse.de>
 <20260929094322.1874-1-shechenglong@xfusion.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TERRACE-SPAMMARK: NOT spam-marked.                              
 (by Terrace)                                            
X-TERRACE-PEERIP: 121.143.20.106
X-TERRACE-SID: 1798245114.138966.140446335031040.mailmtx3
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Sep 29, 2026 at 05:43:22PM +0800, shechenglong wrote:
> Fix this by using a temporary variable to hold the result of
> drm_sysfs_minor_alloc().  If the allocation fails, we return the error
> immediately, leaving minor->kdev as NULL (the whole minor structure is
> zero-allocated).  put_device(NULL) is explicitly allowed and safe.

Hello,

I also hit this oops when I was testing the error paths of my
out-of-tree accel driver with fault injection. I could reproduce it on
drm-misc-next (5eb3613c6c87) with in-tree code only.

I used vgem and failslab. To make only the allocations inside
drm_sysfs_minor_alloc() fail, I set the failslab stack filter
(require-start/require-end) to the address range of
drm_sysfs_minor_alloc(). Then I wrote k to /proc/self/fail-nth and
called finit_module() for vgem.ko in the same task. With the filter,
fail-nth counts only the allocations made under drm_sysfs_minor_alloc().
(With plain fail-nth, the n of this allocation was not stable. It
changed between 380 and 385 from run to run, so I used the filter.)

For vgem, there are 4 real allocations in this function: the struct
device kzalloc and the name in dev_set_name(), for the primary and the
render minor. Without this patch, all 4 of them give the same oops.
I tested 15 times, each after a fresh boot, and got the oops below all
15 times (11 times with the kzalloc failure, 4 times with the
dev_set_name() failure):

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000006: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
  RIP: 0010:kobject_put+0x2e/0x4d0
  RDI: fffffffffffffff4
  Call Trace:
   put_device+0x13/0x30
   drm_minor_alloc_release+0x67/0x130
   drm_managed_release+0x167/0x4f0
   drm_dev_init+0x69d/0x8c0
   __devm_drm_dev_alloc+0x4c/0x1a0
   vgem_init+0x9d/0xff0 [vgem]
   do_one_initcall+0xc6/0x560
   do_init_module+0x30b/0x940
   load_module+0x5e9f/0x7f90
   ...

RDI is ERR_PTR(-ENOMEM). This matches the explanation in the commit
message.

Then I applied this patch on the same tree and tested again. Now the
same 4 allocation failures just make the module load fail with -ENOMEM
(3 boots, same result every time). I also made each of the 582 slab
allocations in finit_module(vgem.ko) fail, one by one, without the
filter. I did not see any oops, KASAN/lockdep report or WARN, and
kmemleak did not report anything. After that, loading and unloading
vgem 100 times also worked fine.

Test environment: x86_64, QEMU q35 guest, with KASAN, PROVE_LOCKING,
kmemleak, failslab and FAULT_INJECTION_STACKTRACE_FILTER enabled.

I used an AI coding assistant (Claude Code, with the Claude Opus 5.5
model) for this testing. It wrote the test scripts, ran them in the VM
and summarized the logs. I checked the oops logs and the results
myself.

Tested-by: Hwangyu Choi <asdsxc@nate.com>

This patch already has Reviewed-by from Thomas, and the bug exists since
commit f96306f9892b ("drm: manage drm_minor cleanup with drmm_").
Could you please consider applying it to drm-misc-fixes? Similar fixes
were sent in 2021 [1] and 2022 [2], but they were not applied.

[1] https://lore.kernel.org/all/20211018135428.3971329-1-wanghai38@huawei.com/
[2] https://lists.freedesktop.org/archives/dri-devel/2022-November/379079.html

Thank you.

Best regards,
Hwangyu Choi


