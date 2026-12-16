Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC1C606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcgNm2j0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E71110EE80;
	Wed, 16 Dec 2026 18:55:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 171BB10EA04
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:55:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2DC566192C;
 Wed, 16 Dec 2026 18:55:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797447331;
 b=kID+JRSHjQrTUItw8hJXlhv2p2fWcl0scgX0EpH28rfh83gipWFUqsdBpet0JX9Fm032
 HSMq3I3rhsDikT3Kt2JCjN0VAtcrEjy4ugnppl+kLnEqh6dGXfKWj3sB5txq1KG7Rwm2z
 yPMj+WOpqlR5ahMPePoxWkwK9ONYW/GKEA9bHSN9L/5KLms+9g0fhaWP/UpxmZlzFMoCn
 LnxUMKMYrXDVpl+XRrlkkpB2Bvdv9Bohaz4Q+Iemkf7h6A25cWfo1TqD8XNX4zreDdz1W
 ZuO+c6bMK1dxO9sMH9aJSHNXwxvbLUFd6oOEQF9CCn0UoZy22AfEP10DECQLgCEtOHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797447331;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=KFcKS0yhBBY80SpgvqdKZST7fmJWe6SYkzLjvC0SVIs=;
 b=r6KeOiXCwbJoG5Ho9ak7F5Z3/IqedAchpr/Gk2oM0SRyINQKMS35VTJCPohFF1ejzYZm
 RuAjhYzFr/AGLkCWPDerZRNa0Uk0UgGmak1+FjkG90UyvIkKJCXLK63CshZO7DnhO7n8M
 YQ2SrMji9U/6hGa98z2R6ZAqm51uyBFxI96nkj0SISvHUm6N9H0vRqzOtuH09qu2Ak2yI
 BVrdSqHAh+N5iC4qNozgpRIHaFo2j+ftkNjZDvL/Gmihqs5DnWLGRpHBQRlaqWAfvy6CN
 vSu0mHCHYcCmC8vpvblxuL/pM3pYJe0fBlZ4jqDQHRb0NmZuvc5VRKmFnOnuwQk5eUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5F23A1F00936;
 Wed, 16 Dec 2026 18:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797447331;
 bh=KFcKS0yhBBY80SpgvqdKZST7fmJWe6SYkzLjvC0SVIs=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=QcgNm2j0w8YzE2ZeZouU/AnPsgF9+oX7BY/0lD3u0gM3Mt8pZtv0sAHg4s8rgCo36
 HNxi+OgzOGmWqi/PtQbOgfJ6AOpnwmki0H4QGboLE05+vsW4iiCIps0nn4nIaG1JGP
 Ao9FCskodnIdLWrqseS9ggx1E54L9ZtpKk3Tsc2zbjNGkDK9UTISZmMJs3XH8xyJ7T
 Ay686ozTaxuC1xCPeA5bu2hV4D/LCMSIeX7ri9Wh+F/E4yvTtubXvEs/wMNXSXeIrI
 TUGfwd70q0PbOFVZueDTJqlN57z61Qnk+weQIIDArOFsnSveczDFsOVbxB8lR1TmcM
 iyLnTYULqZ+XQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B1AE254873;
 Wed, 16 Dec 2026 18:55:30 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/print,dyndbg: mark __drm_debug __read_mostly,
 restore to uint
Date: Wed, 16 Dec 2026 11:55:22 -0700
Message-Id: <20261216-drm-print-rd-mostly-v1-0-14000622b0d5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AE9TSXEVcRDO2AzXKRKRFv
 LvgO8A7UMRUCgIdMNm16JIRyFWE8RPzW1gTAsE/fOu8aznZzKtp3tgSz0vZvn+WONT1s0nDa/S
 oCKvJpL977frzvAAdLlSmZQAAAA==
X-Change-ID: 20261216-drm-print-rd-mostly-eab4475db9c2
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jason Baron <jbaron@akamai.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797447330; l=1379;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=5Hrvgsw/3R/bwFLnjwgHLdz8tOLKMSsn875zt0hIa4k=;
 b=NXrUCFR2TG4+rJUtGqmmgQGgH80JpvmYS1HvfOghg7XHi0VZnGs6S5WwIfZw2ZDR1D9anfBhK
 8QrlGVW5RYVA79RDtpmwzG7FpdQgO08L349oN7JJ+/3/PW5t5rTd0a/
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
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
Reply-To: jim.cromie@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series improves __drm_debug cacheline placement and restores its
type to unsigned int:

1. Mark __drm_debug as __read_mostly to move it out of the .bss
   cacheline it currently shares with frequently written locks and
   structures. In a 12-vkcube test, its read rate is ~83.3 kHz.

2. Shrink __drm_debug and struct ddebug_class_param.bits from unsigned
   long back to unsigned int, updating lib/dynamic_debug.c and
   lib/test_dynamic_debug.c callers accordingly.

NOTES:

drm and dyndbg are coupled on __drm_debug's size and type, so changing
the size requires coordination between DRM and dyndbg. The coupling
allows dyndbg to keep state in __drm_debug while letting drm use it in
cases where static-key drm_*dbg() macros do not fit.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Jim Cromie (2):
      drm/print: Mark __drm_debug as __read_mostly
      drm/print,dyndbg: restore __drm_debug to uint from ulong

 drivers/gpu/drm/drm_print.c   | 4 ++--
 include/drm/drm_print.h       | 2 +-
 include/linux/dynamic_debug.h | 2 +-
 lib/dynamic_debug.c           | 8 +++++---
 lib/test_dynamic_debug.c      | 2 +-
 5 files changed, 10 insertions(+), 8 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261216-drm-print-rd-mostly-eab4475db9c2

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


