Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18DD606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 12:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eIi5EQTC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3ECF210E1E8;
	Thu, 31 Dec 2026 12:06:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 790B410E1E8;
 Thu, 31 Dec 2026 12:05:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7A98B601F0;
 Thu, 31 Dec 2026 12:05:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798718755;
 b=22n/8N5VcHpEdFyqFbsUVdyitmMrsJZvOh9pcnyYCcXFJ4Ke6ZTZJeepEnNrEZ7eE45K
 mEkkRuIhocZKqQTBi1knSQDYaCFzUovU9VrUpt+Gfjhck8KZJ5pJurHdGgucuNUMm/wX1
 FHFQX8A3g+dEp86LpsbSZXuJuuE5TwGw0p9nIFrZ1ktL8NfQAz+WzGbSq7jys5MxAp8MQ
 xiM3Mv5iiBZ6h1WBQozj4h0300S0JvqsOZ0EwG67DIonGVYslbTuTe7pwMmfLUUfBB3sq
 f+49TSeR4+HxBpYVN8MIivwT6JaYzvppK+gET4nQ3EVOsq5XQFyEqpfjdVxbhdOXizg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798718755;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=oy5H6ds5RQEpLgTEqdtg2SlZgiHoOx7JZDD6NA5NbYQ=;
 b=vJR8Dj3jMUYaxQlGPCsK3LFOSey132kB3Paa0KyvGatvjx/8ryqWeJLd6CbgzI7FQbSK
 FVoUs6M2USiApw4JSC4pJMjwhL0dUwf/sPLITRevCDov5XysuJYS9+JPpZdYw9/uZwI8W
 Ihw3RHaiX20MmJP1fx7ct0MEiKfF6v+N9yLW1lnvLj4r+kz7HpAN1bPsLgbYPMeiBYtIb
 8+jXaur9a6uO+zPZV8XjVA0N9j+7e+UdwcwymkDw2vqFba/P3kCMeUb8PvF0nWXgVOaXT
 NOx1bcdyYbne0lDyhqq1LktXBiL5/UY0wloJUEMMh9h6lu08TnmvS/4+PbjkU5zQ+yA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 92CF21F000DA;
 Thu, 31 Dec 2026 12:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798718755;
 bh=oy5H6ds5RQEpLgTEqdtg2SlZgiHoOx7JZDD6NA5NbYQ=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=eIi5EQTCKvTLf0AzDr3w1HXbXuKwAGFwbKhvNinwjzyRPs53M13KEF8tSmNuUZxtH
 syq7OmEJOgljmvmO/7wRnXEoWidCHrEKxtGrSxxsCCp5OTmnOAWISbwCauzttirHyY
 vC6u59amAw4kSuwiaSry+P7sX1X9VYC8GXg/nYCBI+CCJEWF2p5cEY6w72ySt+708X
 /wIldSQin5s6ZdmDnQoUF5/CA8kW2QDCj6tQ1Po6pwfCcONsLa4N+9jncSUVxtbc3S
 ILGfhNemoZn1w08ndWZPDb/GzSzbA3NWchO1GI6QIcsl8KaeqKL9Xcjew50vCxecB1
 ajK845XaukYQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E5B6358E70;
 Thu, 31 Dec 2026 12:05:53 +0000 (UTC)
From: Rahul Kumar Rai via B4 Relay
 <devnull+learn.rahul.rai.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 17:35:51 +0530
Subject: [PATCH v2] drm/xe/userptr: Wait for the deferred TLB invalidation
 before unmapping
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-gift-2-1231-173201-v2-1-e0a8d6f434e0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAyF4atEnrGEHRREr1IxtMQBM9AqSatKK
 HdvgO19w/t3SBJVEtzMDlG+mvS1VXBjYFoe2yyovhq4ZUdsCWcNGRnPTb3lltBz74PzJK4boB7
 fUYL+zuh9vJw+z1WmfJSglD/tSrchdgAAAA==
X-Change-ID: 20261231-gift-2-1231-173201-d27df6d1e649
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Rahul Kumar Rai <learn.rahul.rai@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798718753; l=3403;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=2FszXzLGbOcIyjWk6xI3CNd+vMvbiKymk/7duYEh3Qk=;
 b=RFV9WSEk7VLvD6KPObaQPisdC8eand7owia0jgYX7GfxN8XSN1cUt7zuCh75CuGWXZ4++pRDQ
 EzdD2i3FZhpA6nYGmgCQb3vSE6lwM87GNKUtWDQuHZPoa6sirttffUW
X-Developer-Key: i=learn.rahul.rai@gmail.com; a=ed25519;
 pk=FKMDyIZj21KmruJbeSaCjxqun1AusvFUl0dM21tRMF4=
X-Endpoint-Received: by B4 Relay for learn.rahul.rai@gmail.com/20260822
 with auth_id=970
X-Original-From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: learn.rahul.rai@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

If userptr->finish is already in use, xe_vma_userptr_do_inval() falls
back to xe_vm_invalidate_vma(). When the owner of the finish has deferred
its TLB wait, tile_invalidated is already set, so xe_vm_invalidate_vma()
finds nothing to zap and returns without waiting. The pages are then
unmapped while the owner's TLB invalidation is still in flight:

  invalidation A                    invalidation B, same userptr
  zap PTEs, submit TLB inval,
  return &finish
                                    finish in use
                                    xe_vm_invalidate_vma(): no wait
                                    unmap pages, return NULL
                                    caller frees the pages
  (TLB inval still in flight)
  invalidate_finish: wait

Two threads unmapping different pages of the same userptr can hit this.

Wait for userptr->inval_batch if tlb_inval_submitted is set. If it is not
set, pass1 took the finish because of an unsignaled bind fence and nothing
has been zapped yet, so keep the xe_vm_invalidate_vma() call there.

Found by reading the code and checked with a TLA+ model. Compile tested
only, I don't have hardware for fault mode. AI assistants (Claude Code)
helped with the analysis, the patch and this message.

Fixes: f7093ebf612f ("drm/xe/userptr: Defer Waiting for TLB invalidation to the second pass if possible")
Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
---
Changes in v2:
- Wait for the deferred batch instead of also calling
  xe_vm_invalidate_vma(), which has nothing to zap there and whose
  CONFIG_PROVE_LOCKING dma-resv check could fire spuriously after the
  wait (Matthew Brost, Sashiko)
- Keep the call for a finish that pass1 took because of a pending bind
  fence. Nothing has been zapped on that path yet. Say so in the code
  and in the commit message.
- Link to v1: https://lore.kernel.org/r/20261223-userptr-tlb-wait-v1-1-57cd101144d6@gmail.com
---
 drivers/gpu/drm/xe/xe_userptr.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_userptr.c b/drivers/gpu/drm/xe/xe_userptr.c
index 39806ca9f54a..c2aed309eeb6 100644
--- a/drivers/gpu/drm/xe/xe_userptr.c
+++ b/drivers/gpu/drm/xe/xe_userptr.c
@@ -166,8 +166,25 @@ xe_vma_userptr_do_inval(struct xe_vm *vm, struct xe_userptr_vma *uvma, bool is_d
 			XE_WARN_ON(err);
 			return &userptr->finish;
 		}
-		err = xe_vm_invalidate_vma(vma);
-		XE_WARN_ON(err);
+		if (userptr->tlb_inval_submitted) {
+			/*
+			 * The owner of userptr->finish has zapped the PTEs
+			 * and submitted the TLB invalidation, but has not
+			 * waited for it. xe_vm_invalidate_vma() would find
+			 * nothing to zap and return at once. Wait for the
+			 * owner's TLB invalidation instead, or the pages
+			 * would be unmapped while the GPU may still reach
+			 * them through stale TLB entries.
+			 */
+			xe_tlb_inval_batch_wait(&userptr->inval_batch);
+		} else {
+			/*
+			 * The finish was taken in pass1 because a bind fence
+			 * was still pending. Nothing has been zapped yet.
+			 */
+			err = xe_vm_invalidate_vma(vma);
+			XE_WARN_ON(err);
+		}
 	}
 
 	if (is_deferred)

---
base-commit: 956b03b2ecdd6305e204079df5d78236c049da40
change-id: 20261231-gift-2-1231-173201-d27df6d1e649

Best regards,
--  
Rahul Kumar Rai <learn.rahul.rai@gmail.com>


