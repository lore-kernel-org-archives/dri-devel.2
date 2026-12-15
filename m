Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE35606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjTUDxex
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9AE1A10E0E8;
	Tue, 15 Dec 2026 04:21:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CECFD10E0E8;
 Tue, 15 Dec 2026 04:21:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 98BEF601CA;
 Tue, 15 Dec 2026 04:21:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797308468;
 b=TYsYlX97pTHjJWlJ7RSeCAyyBt3FpmShuGskRBr5fqgaHulyXnF/2Md5HGSOF61SRFY5
 RXIiQEPmWGuF4sQiVVPY7VUxpBqqADUunmFnQaIBxm1V+1GtVLT831Yc51t9ybvuen4ec
 XKYbVywj17x3bGhwrsIwIBiSU07qEqYEt0ubcTlLYL9J753VqNS2mZaU89MTfo/FlRAFw
 y0f58N40rZCVo5Woio65Y2sH1ybdHlwSMHc21ZdyLvljk9yxbF0kD8eMxbwMUE92IDnO5
 NOf0xPu3jy27lbfRTaDeTUzRpIIjR6dGHixjdeMKWftiw2pnw8zsZ7iX/0WOUUMNkdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797308468;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=dF+1rkgQmB0unpWHbLTwXWKRR/jSvG5fBfdL8emC7HM=;
 b=07TnqPzNwDAxmlqHj1BEJW7njlHJqg9odh8XFKTANaTbc4nl9h9vHni7dMtEm+bjQx1h
 DuRR94zX748XaClbHeRBBzziM1Q4uhmEjk2mstwxNQkTa+/PVQjKuPloERVagfpnwbLY8
 G8i5DQzfrhjwvpDj7cq49vCXVzLYSMhKsbFOrfbkPdApJe1ruu3EaqYx71v14k22pwlTc
 W7RQy0ySJJNG9kpxYZ+SF92cF4IoRV9RpCup6auuXgo9pbXPvmQgPImmgo2jBp9hRAQ9j
 O9lgB6PmQwS9v41DKeuUUYs6fsYlqpFYwKbvYxpHhlqlV+aVa9kimBU6lQPaNHI/orA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C2D2D1F00936;
 Tue, 15 Dec 2026 04:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797308468;
 bh=dF+1rkgQmB0unpWHbLTwXWKRR/jSvG5fBfdL8emC7HM=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=OjTUDxexfrwY/16UBNzKjoVXVFCFr8iOvmDq6JSd73FnghI4zRlY3TXEFAGQjkk75
 gEP+g3b0UUQYbiIg19W4k3TCsIa1WmNqFigr6hgeBZsw+S0I0VMp1M4apS5wovM4Bw
 v2Je2tSEWyBf0GQsZaWcqqgS4Ihdl7C1m9HSMJ8TDum5T3ulHI4Snqt2szFMD5AtUC
 s0Iaw6tc48rLY2ET6WWzCK8cRKGcD88uZHxCa+MC6VTgWCztdrjgTTm2drSvP/++kw
 aAxjUWPTtagQWaCTZs3UhwD04VqFfoZSxfm1Ecm7sQByhz9rI8lirHIrFY7VP2sqaQ
 xvSoVvZS1emAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2412853F73;
 Tue, 15 Dec 2026 04:21:07 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 11:21:07 +0700
Subject: [PATCH] drm/i915/userptr: Fix sg table size for objects of 4 GiB
 or more
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-kbug-l3171-v1-1-b76978276693@gmail.com>
X-B4-Tracking: v=1; b=H4sIADLAIGsC/yXMQQ5AMBBA0avIrDUxlWq4ilhUDQZBWkQi7q5Yv
 sX/F3hyTB6K6AJHB3te5gCMI7C9mTsS3ASDTGSGEpUY670TU4oaRZYr1NJYrYyBEKyOWj6/WVn
 99ns9kN3eA9z3A6mZlXFuAAAA
X-Change-ID: 20261215-kbug-l3171-695172ac75aa
To: Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nirmoy Das <nirmoy.das@intel.com>, intel-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797308466; l=1975;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=PBUfCn3X/xIsjJDszctUb0wOEA/CFF1ju8cpH8SSjYg=;
 b=H4rXgJ9YNSSgf4Gh/1P34Hs4xPeIqD5dbVm/43UPwDCH1oCGgtaZ2fp9BMjDu5KOGNsfTqmmK
 CdPq69W4mFZApa/jWFcUvfESSK5Y0sQ0K6NMVONRgdzxXTBB5Hzo2dB
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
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
Reply-To: anhnh.4work@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

i915_gem_userptr_get_pages() computes the sg table size as
num_pages << PAGE_SHIFT in 32 bits, which wraps for userptr objects of
4 GiB or more. The sg table then covers less than the object: the GPU
mapping is wrong, and page lookups near the end of the object walk past
the end of the table. Widen num_pages before the shift.

Tested under KASAN on the i915 mock device in a KVM guest with userptr
objects from 2 GiB to 8 GiB: at 4 GiB and above the unpatched kernel
hits a slab-out-of-bounds read on the last page, while the patched
kernel matches every page and passes i915.mock_selftests=-1. Built
cleanly on x86_64 and i386 with GCC and Clang (W=1).

Found by a static analysis tool.

Fixes: c3bfba9a2225 ("drm/i915: Check for integer truncation on scatterlist creation")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/gpu/drm/i915/gem/i915_gem_userptr.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/gpu/drm/i915/gem/i915_gem_userptr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gem/i915_gem_userptr.c b/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
index 043095f93ac6..fa709b1030e0 100644
--- a/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_userptr.c
@@ -123,7 +123,7 @@ static int i915_gem_userptr_get_pages(struct drm_i915_gem_object *obj)
 
 alloc_table:
 	ret = sg_alloc_table_from_pages_segment(st, pvec, num_pages, 0,
-						num_pages << PAGE_SHIFT,
+						(unsigned long)num_pages << PAGE_SHIFT,
 						max_segment, GFP_KERNEL);
 	if (ret)
 		goto err;

---
base-commit: 508ef3a1c389c1e24eb9a96d673bc09297527d2c
change-id: 20261215-kbug-l3171-695172ac75aa

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


