Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576E0606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 04:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fX0rwCgn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC36210E513;
	Fri, 25 Dec 2026 04:23:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62BC010E551;
 Fri, 25 Dec 2026 04:22:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4D4194101A;
 Fri, 25 Dec 2026 04:22:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798172546;
 b=ilHVftT0pFDRorcgCBw8s16G8h+HtOyZEUAkpJ3QHRC1urJIn4FTAQ88ar65yPN2LRVh
 4vbmcHX8VvqR17YH8AgIoCMvZvW1T7Q9p8GKle59JE1AN575ITq0S6u9WDT4jayI+kl+C
 GViEIz73wq4C/zvmsPd8ckBvU3lJuQ3V8PtI+g9+HdRNqQ5CUMyEeyQ78YXfoUSfl/uIP
 HWaCRfZ9/+Mq6KvdIcntwwnov9egW0Jw/FMR4zxq1xASyBIllVxpgjEZL124ZaVsnJTZ9
 x8ODvgFJmsrUxQjThcEvl/lqHN00qVQkxF2sey88WDA2FfkyFCPoh0r8UcxF5Y5pbAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798172546;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=IgubCWjE8qAugY3NPhZnWZ2bf5fwYR0FRzDHtfvNQT0=;
 b=X/bOWkW5A5rBiE8l9jj/7eMlik6FZcQSIA18pjyATmswIgKdpiBzUavblv9ZpU7qCZgt
 7TI0o3YoXAshDTNYsizOC7Lov3vZ4lja7pb9is2zSshI2DPfmrQvE6YXwgLQbqEf91CNh
 ubZ8b/jyFqYrokrXZSn794NcncCVRwIN94lCQlbw/3jLdCFaGmdQCqiN9nXQ18vvFKn6T
 kcBRzaXs3Tk8gXYIfn0lz99Sr6pDOCupDWK8dW6Q3O/ueWiXV1l/hlf1Fv/5EA2FUa//Y
 oDc44TA5GPui/j7bFLILP+BMamJ4BuA+eqE/gxtkLoNsZFpRDpchSFR0uGTxQPTFP4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F0D161F000DC;
 Fri, 25 Dec 2026 04:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798172546;
 bh=IgubCWjE8qAugY3NPhZnWZ2bf5fwYR0FRzDHtfvNQT0=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=fX0rwCgnhcGjljmlj0HJiWgLQ+vthSmOgO/6LQAUFJxn2u3q72JbWWmWZHC0YRHD1
 MGrdi9i6zpaoTxg4vOSmYkzEW/AwaYFDugJX9NYIDlCz78cDcLsiN5qeaOWWNrbY7c
 uwzxRmpUP9KQ+CV2YrDp1kJ443glJE+lJQCuJXOUOXOlmmU7qP0AZ8yiXVRbxifiEI
 8oVusyW7pkWaq/KHTVHCP4Y5RGt5llCxIAY7vVRSQvocgtC0TYVQagpSsTneOiyYLV
 0vTZi/0ylU7P7EdnsFZQvTxUL2ndanFAXPfuMmRJhlxOdSLt5o2hv9VzLuPtNxUavB
 wLIyA+N5YBF+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7E002577DE;
 Fri, 25 Dec 2026 04:22:24 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 04:22:23 +0000
Subject: [PATCH] drm/msm: Reject copy-on-write mappings of native GEM objects
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-msm-cow-v1-1-dc374c7bf8e5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAH7vLWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNT3dziXN3k/HLdJFNjgzRLY8sUS4M0JaDqgqLUtMwKsEnRsRB+cWl
 SVmpyCUi7Um0tAG7ay+1rAAAA
X-Change-ID: 20261225-msm-cow-b530f939d90f
To: lumag@kernel.org, robin.clark@oss.qualcomm.com
Cc: konradybcio@kernel.org, jesszhan0024@gmail.com, 
 freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org, 
 abhinav.kumar@linux.dev, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, akhilpo@oss.qualcomm.com, simona@ffwll.ch, 
 marijn.suijten@somainline.org, airlied@gmail.com, sean@poorly.run
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798172543; l=1582;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=CbBPEtm/qNRKeArhYWagU2Qbn9hjm+lF3ZnOzBLguEI=;
 b=PxrJhblZ988B4dEk69PVHRSrKnewzipG1PBu3NhRpShcxnOB7OMow4AmOSPewoYvDK2RelBOO
 U1nxFqhHzp0CCINT/+JGui/lmW1H3HBdIwSMRDDpmHFQTnBSh9vmavh
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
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
Reply-To: shyckless@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

msm_gem_object_mmap() sets VM_PFNMAP, and msm_gem_fault() inserts
PFNs with vmf_insert_pfn(). However, the mmap callback does not
reject copy-on-write mappings, which vmf_insert_pfn_prot() does not
support with VM_PFNMAP:

	BUG_ON((vma->vm_flags & VM_PFNMAP) && vma_is_cow_mapping(vma));

So a page fault on a private mapping of a native GEM object can hit
this BUG_ON().

Reject copy-on-write mappings with -EINVAL before setting VM_PFNMAP,
as drm_gem_shmem_mmap() does since commit 39bc27bd6880
("drm/shmem-helper: Fix BUG_ON() on mmap(PROT_WRITE, MAP_PRIVATE)").
Imported dma-bufs are not affected, as they are mapped by the
exporter.

Found with a static analysis tool and checked by hand.

Fixes: 8246913a2e30 ("drm/msm: Switch to pfn mappings")
Cc: stable@vger.kernel.org
Reported-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested only (arm64, W=1). I don't have the hardware, so I have
not run it.
---
 drivers/gpu/drm/msm/msm_gem.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
index 6ee0e7d14615..e9af767eb567 100644
--- a/drivers/gpu/drm/msm/msm_gem.c
+++ b/drivers/gpu/drm/msm/msm_gem.c
@@ -1143,6 +1143,9 @@ static int msm_gem_object_mmap(struct drm_gem_object *obj, struct vm_area_struct
 		return ret;
 	}
 
+	if (vma_is_cow_mapping(vma))
+		return -EINVAL;
+
 	vm_flags_set(vma, VM_PFNMAP | VM_DONTEXPAND | VM_DONTDUMP);
 	vma->vm_page_prot = msm_gem_pgprot(msm_obj, vma_get_page_prot(vma));
 




