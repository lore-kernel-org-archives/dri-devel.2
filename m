Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48380606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=iM15rIPS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFEDD10E97F;
	Fri, 11 Dec 2026 12:23:40 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAB1110E969;
 Fri, 11 Dec 2026 12:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
 s=iohv2404; t=1796991756;
 bh=KOzPV0X18PLIh7OLktvQwehDv21aX3HihnS9wY/ljGc=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=iM15rIPS9bRj1GbFJCcf54iCz0PRjGnY3FIb5yCdiuQ0aEDOyRXZCLlYmHiOM+PAo
 wvMC83dGJB7efAtxzUoFxUGycvLj78lb277UkarXKmbiLlR+egTAYWuUVK111ZwYF1
 0IDJ4FXtX4A13AyA0Sbk8HRTg4raNq4XtF5gewCU=
X-QQ-mid: zesmtpsz4t1796991740t1d19bce1
X-QQ-Originating-IP: jrE0NYnnU6g/F/NWFih2s1BFsFBWj7bK3/kDog4+gvU=
Received: from hepeiyang-vm.wu.lxd ( [114.212.83.113])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Fri, 11 Dec 2026 20:22:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 6595846395876144666
EX-QQ-RecipientCnt: 14
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Mary Guillemard <mary@mary.zone>,
 Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
 James Jones <jajones@nvidia.com>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Peiyang He <peiyang_he@smail.nju.edu.cn>
Subject: [RFC PATCH] drm/nouveau/uvmm: use valid_domains in select_page_shift
Date: Fri, 11 Dec 2026 20:22:01 +0800
Message-ID: <A12FB3660A114EBE+20261211122201.2892447-1-peiyang_he@smail.nju.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: Nt+z/y60tPnUa/B32q54FCezia4XHSLHRJeyY0l4Hb9hUtIqy2+zBjjs
 ahHbeJxxvd+SjGNtHOwKsbdCKLX7Bj7CmD//LbmgJEECk99KMooak3VF8xEErHrmG2cylt6
 mFs50FGwbVKRMf3nBfrGYO7xz5HastzvVVl9xmmlM5u0FWmj5FB+SXsvPQqUOGz96IpvMge
 ELjq9JgIwnFFiE0yQ6fSaAr+2SLAJXt5uZN08wc2PB429oc+4yGVjLpG3YwipfQVQa8BOBV
 2IcqbjUvFlEGEBYHqSk23/rNeoRPvC8N+IOdMHBNlgV7eLAj/xD5fOG+P1MWCsa98vMBvIo
 aVOoG/Cm6NlJEO+o3ko1SF7WQSxzwmMkaex3XHM6HacThCWbVdnJEaZ6dSw22dauAGH1swZ
 PhiefGKAe6g2lleco1KApuEV6UHxFs0BOE6RCt6mCWXAlMxAddQgdfD2k82rR4hKOh3cyg8
 76ULmimswvF74UjcEcIScjGMvutCHXseCgydIKPaINTEK8avQYVx1KPwuMFnvC3t4Waqg9b
 stlwFJ5nOADBymz192lHc6fsrQk7wlXYqgC0zV4TRvZ9KkgmnPUrV99WlLURyHRrnAxk142
 nyejHpLAWmnYIv2vAr6M1XTS1TPsZkQmGC7q0ozu+DoJ7MWogrVhbZ0Dd7vfal2olHFAtzi
 Ep9IsK8Gr0OjBFSlPoLm9+pDZqWisc4wfQP7SbPT1+c2eoB2bdQZOnL/kuVt4EZqeq4sGch
 6W4O9Vm4hsbAtYC/TtN1kaPtJagfmPt4O5JGipacj9DrNQZq058gjrHF2l4JSAMb+Lufeqp
 3plWX20fWQthNftkh+qA/9+vmcOyHRR3DK5f+gZPCC2CvmrcbhH3gKe960dmf9/34GjNiBn
 JmnXlEOJ9zV27TAWDLvV63HpmYCX/IhWpkYMAJJEwOb71qrQ9GmGEFKikvGREwx43yfVMLx
 m07fhYr3EqatIjxUDxZGUYYyJhmb5/ltSw95+Nuxnn4yxKx+cfzgScRN4IkDjjl/muKfJpl
 ryIUVLCI3EX4At/x2Bi3PlyL8Uze0yGKhFtKaMRJzPZs+PR8WkSIvMDBXgacY=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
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

select_page_shift() runs during VM_BIND prepare/unwind before
bind_lock_validate() locks the BO's dma_resv or validates its placement.
When the mapping alignment does not fit nvbo->page, it casts
nvbo->bo.resource via nouveau_mem() and reads mem->mem.type. This
exposes two UAF paths (see the Link tag for logs):

1. Type confusion on TTM_PL_SYSTEM resources: a BO currently in
   TTM_PL_SYSTEM (e.g. created without VRAM/GART domains or evicted to
   system memory) is backed by a plain struct ttm_resource rather than
   struct nouveau_mem. Reading mem->mem.type reads past the end of the
   ttm_resource allocation and can hit an adjacent freed slab object.
   This path shares the same root cause as CVE-2026-98517. But that fix
   covers only the asynchronous op_map() path, not this earlier
   prepare/unwind path.

2. Race with concurrent migration: since dma_resv is not held here, a
   concurrent nouveau_bo_move() can replace and free the struct
   nouveau_mem behind bo.resource while select_page_shift() reads it.

Using bo.resource here may be semantically wrong. uvma->page_shift is
chosen once during prepare to pre-allocate page tables via
nouveau_uvmm_vmm_get() and persists across later migrations. bo.resource
only reflects the BO's transient current placement (which may not be a
nouveau_mem and may change before dma_resv is held), not the domains the
BO may reside in over its lifetime. For a BO allowed in both VRAM and
GART, inspecting only the current resource can pick a page shift
incompatible with the other domain after migration, and can even differ
between prepare and unwind if the BO moves in between.

Checking nvbo->valid_domains instead may be better. It is set once
at BO creation (in nouveau_gem_new() or
nouveau_gem_prime_import_sg_table()) to the *immutable* bitmask of
permitted GPU-mappable domains (VRAM and/or GART). This matches how
nouveau_bo_alloc() selects nvbo->page up front, ensuring the downgraded
page shift remains compatible with all allowed domains across migrations
and deterministic between prepare and unwind.

Replacing bo.resource with nvbo->valid_domains fixes both UAF paths at
once. select_page_shift() no longer touches bo.resource or
nouveau_mem(), and only reads an immutable field inside struct
nouveau_bo (pinned by the op's GEM reference). Thus a TTM_PL_SYSTEM BO
cannot cause a ttm_resource-to-nouveau_mem OOB read (while
bind_lock_validate() still rejects non-VRAM/GART BOs with -EINVAL), and
concurrent nouveau_bo_move() can no longer cause a UAF in
select_page_shift().

Fixes: c488a94e7e14 ("drm/nouveau/uvmm: Allow larger pages")
Link: https://lore.kernel.org/all/B4383D47831D6091+9872b3fc-abcd-427f-a6b4-665fcc52bef6@smail.nju.edu.cn/
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---

 drivers/gpu/drm/nouveau/nouveau_uvmm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_uvmm.c b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
index 2026fe6b48c6..9b1138c9d130 100644
--- a/drivers/gpu/drm/nouveau/nouveau_uvmm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
@@ -480,7 +480,6 @@ select_page_shift(struct nouveau_uvmm *uvmm, struct drm_gpuva_op_map *op)
 	if (op_map_aligned_to_page_shift(op, nvbo->page))
 		return nvbo->page;
 
-	struct nouveau_mem *mem = nouveau_mem(nvbo->bo.resource);
 	struct nvif_vmm *vmm = &uvmm->vmm.vmm;
 	int i;
 
@@ -491,9 +490,10 @@ select_page_shift(struct nouveau_uvmm *uvmm, struct drm_gpuva_op_map *op)
 			continue;
 
 		/* Skip incompatible domains. */
-		if ((mem->mem.type & NVIF_MEM_VRAM) && !vmm->page[i].vram)
+		if ((nvbo->valid_domains & NOUVEAU_GEM_DOMAIN_VRAM) &&
+		    !vmm->page[i].vram)
 			continue;
-		if ((mem->mem.type & NVIF_MEM_HOST) &&
+		if ((nvbo->valid_domains & NOUVEAU_GEM_DOMAIN_GART) &&
 		    (!vmm->page[i].host || vmm->page[i].shift > PAGE_SHIFT))
 			continue;
 
-- 
2.43.0
