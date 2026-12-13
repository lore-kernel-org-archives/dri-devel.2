Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23C7606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 04:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=udtZY2Ff
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1DE010E0B6;
	Sun, 13 Dec 2026 04:38:07 +0000 (UTC)
X-Greylist: delayed 161293 seconds by postgrey-1.36 at gabe;
 Sun, 13 Dec 2026 04:38:00 UTC
Received: from bg1.exmail.qq.com (bg1.exmail.qq.com [114.132.64.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4CBA10E0B6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 04:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
 s=iohv2404; t=1797136635;
 bh=PDT5s2Nwjw1ka9qkeaFW7/vCUFyC2eiPFktqYvCZxXI=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=udtZY2FfD50xMIWrDu0ceh8SdcalPw1c3PleoJT47B24G/TuoTp3K/85djbr9VG6g
 AkqPqxOgv1uOhLe15f16qr+oeJjV/crS4PK5cYS1uV4aA92LyQwBao+Ogdjfv19hTN
 i1eMTaLFEX527lzHO9XCIpwWQio6Zfuys0GbFM2o=
X-QQ-mid: esmtpgz14t1797136620t3c7957be
X-QQ-Originating-IP: Zq79HjFRpYqa4lAf0QyAQC5b6W0gpNN4g9Mqag3PrSc=
Received: from hepeiyang-vm.wu.lxd ( [36.152.24.145])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sun, 13 Dec 2026 12:36:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 4288684177962097812
EX-QQ-RecipientCnt: 15
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Mary Guillemard <mary@mary.zone>,
 Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
 James Jones <jajones@nvidia.com>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Peiyang He <peiyang_he@smail.nju.edu.cn>, stable@vger.kernel.org
Subject: [PATCH] drm/nouveau/vmm: fix nouveau_mem OOB read in nouveau_vma_new
Date: Sun, 13 Dec 2026 12:36:49 +0800
Message-ID: <261CA08244DF814A+20261213043649.2957865-1-peiyang_he@smail.nju.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: OFWsfmE1GYcu4YkQ7e8/QbDTmE7VNN3+ro2c8/cT++Qrifzm2yOUmfJP
 Dap78LD+A0ZO2q/G/+0FJiwXLQ1fBkV0ViE0eliOsZQBs3CThz8RAetcrXhi8vOvt8cGxY9
 kjZ2gE95G7BvRW3jKxqqo9HMNppRD/U/bbC8vAsCiL36lh7Oba+BPJBA/gVSn6K7zOeq7fJ
 qL+W3ENwzHKpduVS6H9q7aaDNOEk/ISt598JH6nYBUwLVkRq1XAPq/pq4fJ0i14QS0+wfh5
 xKVWMsEN/p7zGBLbWhhUzpYzF5/0RJkXYUBSCPLY5ZvOFS8EmQdHtr8usAesO41qaUCXyCp
 3/3JE55x0wPv/jOOCWsoTGYBrLtI8q2BG2zDVS6IpWyj3fLUaSFiDw24y4FJotR1skWzme+
 rtdJ8+W+VxgZvQ/c5D/YSsfMp9SPxHN948SsLV1NID4sYqPL0Zma5aHvzuF3ipsx7AqCWa1
 Z74d4wmlT/Sbmqpz9ZezpCgDV9TidOjC9KwvC5iizY3rz65Csqg+kMu4Xfn6Sk4kKY430Rj
 da00yq93in808/X4F9V3TilKjO75L3el0Btjf//mKfPG8DbgtO4Le7bWKK4eJLShFhWS/NX
 yeuLjOZsdbK0spWZ3rd6Hkbx93Sj1rWTnqYIp6rgDsXwJ8zOjMeiraQs29pYT1fy5Z1A9u6
 HpDNq4QaHg3t2cFBQY3N/0Eqsxf1hp8Rl1z2uD0J9svk6EGyLyAbagj8XghNOFO8Dp4h3A7
 dUZqstHS3KuAiMo+h7Y2JSeELDP9M5tyIzvKJe2Je/7z3vCjaEwqcKuZ8iUETwxJvOrFO5P
 XcY5uFLiFG1EWbLS6Aufp9wAICb6LojZObXKDLkDnNe2zShoixPGelB/TDuKsG2iFLhVVjQ
 QJ6zbKX3Dg/gpnLgN3C9sONft9d9YBhGjEPzO/kIq7acI3MfubpTMyKyjYcHjOPo3qnBTCs
 IQbWKhMmIAHJAadQcbAgOIT4SbPyt+aZeSElqMz4orEZd++zA3G5fNEfvzAnGbrvsvhcYb2
 jVZXpfs4/in6ZmLEm4B01IJDmtwfzzLtqxGbxJRzfV6I+vP0pCnY5oJx1F41J0P0YW5Zl+3
 g==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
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

In nouveau_vma_new(), nvbo->bo.resource is cast via nouveau_mem()
*unconditionally*. When a BO is in TTM_PL_SYSTEM (e.g. a legacy GEM BO
created without VRAM/GART domains, or an evicted BO opened by another
client), the if check skips the immediate map, but the else branch still
reads mem->mem.page and mem->mem.size. Since TTM_PL_SYSTEM is backed
only by a struct ttm_resource rather than struct nouveau_mem, this reads
past the resource and triggers OOB or UAF reports.

Only cast nvbo->bo.resource with nouveau_mem() when bo.resource is
non-NULL and mem_type != TTM_PL_SYSTEM, and pass nvbo->page and
nvbo->bo.base.size to nvif_vmm_get(..., PTES, ...) in the else branch.
This matches nouveau_bo_vma_add() before 24e8375b1bfd, where VMA
allocation always used nvbo->page and the BO size, touching mem
only when mem_type != TTM_PL_SYSTEM and mem->mem.page == nvbo->page.

Fixes: 24e8375b1bfd ("drm/nouveau: separate constant-va tracking from nvkm vma structure")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
Found during fuzzing with a tool built on top of Syzkaller.
We mannually wrote PoC and tested the bug is still present
in the latest nouveau code and confirmed the fix is valid.

BUG: KASAN: use-after-free in nouveau_vma_new+0x9da/0xa40 drivers/gpu/drm/nouveau/nouveau_vmm.c:109
Read of size 1 at addr ffff88812039a021 by task syz.0.39/9775

CPU: 0 UID: 0 PID: 9775 Comm: syz.0.39 Not tainted 7.1.0 #47 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0xa2/0xe0 mm/kasan/report.c:595
 nouveau_vma_new+0x9da/0xa40 drivers/gpu/drm/nouveau/nouveau_vmm.c:109
 nouveau_gem_object_open+0x49a/0x620 drivers/gpu/drm/nouveau/nouveau_gem.c:127
 drm_gem_handle_create_tail+0x2d1/0x490 drivers/gpu/drm/drm_gem.c:515
 nouveau_gem_ioctl_new+0x1cb/0x3a0 drivers/gpu/drm/nouveau/nouveau_gem.c:358
 drm_ioctl_kernel+0x2cc/0x380 drivers/gpu/drm/drm_ioctl.c:805
 drm_ioctl+0x6cf/0xba0 drivers/gpu/drm/drm_ioctl.c:902
 nouveau_drm_ioctl+0x146/0x210 drivers/gpu/drm/nouveau/nouveau_drm.c:1338
 vfs_ioctl fs/ioctl.c:51 [inline]
 __do_sys_ioctl fs/ioctl.c:597 [inline]
 __se_sys_ioctl+0x101/0x170 fs/ioctl.c:583
 do_syscall_x64 arch/x86/entry/syscall_64.c:63 [inline]
 do_syscall_64+0x136/0x4c0 arch/x86/entry/syscall_64.c:94
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f2f6a9a710d
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 90 f3 0f 1e fa 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 b0 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f2f6b8f2018 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007f2f6ac35fa0 RCX: 00007f2f6a9a710d
RDX: 0000200000000340 RSI: 00000000c0306480 RDI: 0000000000000003
RBP: 00007f2f6aa4ecaf R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f2f6ac36038 R14: 00007f2f6ac35fa0 R15: 00007ffc02097ab0
 </TASK>

 drivers/gpu/drm/nouveau/nouveau_vmm.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_vmm.c b/drivers/gpu/drm/nouveau/nouveau_vmm.c
index 5812f27bfecf..12775515ef24 100644
--- a/drivers/gpu/drm/nouveau/nouveau_vmm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_vmm.c
@@ -77,7 +77,7 @@ int
 nouveau_vma_new(struct nouveau_bo *nvbo, struct nouveau_vmm *vmm,
 		struct nouveau_vma **pvma)
 {
-	struct nouveau_mem *mem = nouveau_mem(nvbo->bo.resource);
+	struct nouveau_mem *mem = NULL;
 	struct nouveau_vma *vma;
 	struct nvif_vma tmp;
 	int ret;
@@ -96,8 +96,11 @@ nouveau_vma_new(struct nouveau_bo *nvbo, struct nouveau_vmm *vmm,
 	vma->fence = NULL;
 	list_add_tail(&vma->head, &nvbo->vma_list);
 
-	if (nvbo->bo.resource->mem_type != TTM_PL_SYSTEM &&
-	    mem->mem.page == nvbo->page) {
+	if (nvbo->bo.resource &&
+	    nvbo->bo.resource->mem_type != TTM_PL_SYSTEM)
+		mem = nouveau_mem(nvbo->bo.resource);
+
+	if (mem && mem->mem.page == nvbo->page) {
 		ret = nvif_vmm_get(&vmm->vmm, LAZY, false, mem->mem.page, 0,
 				   mem->mem.size, &tmp);
 		if (ret)
@@ -106,8 +109,8 @@ nouveau_vma_new(struct nouveau_bo *nvbo, struct nouveau_vmm *vmm,
 		vma->addr = tmp.addr;
 		ret = nouveau_vma_map(vma, mem);
 	} else {
-		ret = nvif_vmm_get(&vmm->vmm, PTES, false, mem->mem.page, 0,
-				   mem->mem.size, &tmp);
+		ret = nvif_vmm_get(&vmm->vmm, PTES, false, nvbo->page, 0,
+				   nvbo->bo.base.size, &tmp);
 		if (ret)
 			goto done;
 
-- 
2.43.0
