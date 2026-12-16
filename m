Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D958606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/+AmszA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67FEC10E6F0;
	Wed, 16 Dec 2026 19:47:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85A4610EE91
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:47:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 82AB662560;
 Wed, 16 Dec 2026 19:47:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797450444;
 b=yVC7SaWIvZek5o+goVswln1sZ896zgYM+nuSguGLaHUT+zUflhLSYKQM7x0qRb5tGWG4
 nd1skv+H4arKDEP13uT60tQZgcnqrZ3Wop7Snm+9DMzpA6S1FctBWZBlaJaFYTnVvJFXe
 we0ZzHSa4QtVk/2ItfjKmzm65iMZv1YBGkL/TNEYmzBVvMIxNXJu50U39kskkq6wMZ+Up
 GQfaPL/VNu1UNkAYtkxwmhu3xoPcLV0QNszPjJYNqJRDwmBgJFCK9qqAer11tmH+2AM8D
 ZavY4kUX0qYiHoMXAhG8FqBGbp0CU1oHI97U+nJUbCswxX8UEhJ5oJuVXTMD8vN0fvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797450444;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=GK3Arx8Bwx2xpP6LUGV54rGKGh7c7OfjMzUZQf372KA=;
 b=ACpnzeRo61JTP8gioIKItw1YMQyyK5D3rLybhEawOtPVSUNtmX43aJPRmpIp1jjhJgL2
 BgaPMqEkhmMj0nnKK6Isq+a12txNkQLc828wbHsQFYGb7b1DTjEXKrmk9ZnS7ip7RHDqK
 0HF9fCQq8f97K9wxUISdoMAPZD/P3Zf+ptzeApbelpnqG53sjK/n8MNWIPuYl8Or2LN/H
 7b4lb/8uGQaBCvmRnFo6XtRmt1+2i4UoXf3dyW54EmRRqgrDZzxP9MG90znoX/MHZYoIB
 qj2YOSV0Wv+l4vb31jbdQzW2ayzghRuus2NdSR+PcBfjayfKhxZ9y4jZB5IJo3V0bzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9DB681F01562;
 Wed, 16 Dec 2026 19:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797450444;
 bh=GK3Arx8Bwx2xpP6LUGV54rGKGh7c7OfjMzUZQf372KA=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=I/+AmszAY3m3YU6S0lAOyjCRNiPmT2+xE0r7guxe+Ol5xOIZK9icCI8ORtrvNXIG5
 N8t3rVBeG52cFM8mh757LJInShPjBxjchHJVXqaKdHKPZxZKj8a+cm9Hd1+Dt9m0O2
 lzzddy0Eo8jbrBg8kDVWU03ziOKlalG46lGewYHLnpdrL+QeOvxXpFl3KQvpw5SNUE
 p7QVCAQXbd0b+P60oNw7IhP8MYA/UnpDA+9GoHy2O3WeO65kkvojb683qQ/aBm0XIQ
 nKDlwEwom7EpB4hm+G7j6jqJYOQKpUD+amQEX7qDzIZ5cLZWqFfYjIXot4dP10UrqF
 R3N9vhqTEQbOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 02B7D548A3;
 Wed, 16 Dec 2026 19:47:23 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] drm/print,dyndbg: mark __drm_debug __read_mostly,
 restore to uint
Date: Wed, 16 Dec 2026 12:47:20 -0700
Message-Id: <20261216-drm-print-rd-mostly-v2-0-64906b347d03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDQAwF0KuEvzagwSrOVUoX6qRtQEfJiLSId
 xd8B3gHsrppRqADrrtlWxICSUEYv336KFtEIEgpTSVVw9FnXt3Sxh55XvI2/Vn7oa7bRxy6UVA
 QVte3/e71+TrPC3LJFD9lAAAA
X-Change-ID: 20261216-drm-print-rd-mostly-eab4475db9c2
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jason Baron <jbaron@akamai.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797450442; l=1686;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=cBUgPcxIvq/pLYMk8/saOqgtzUkNqsee73ZlsuQtDdU=;
 b=SqE+zW5UI8499Z7niRRKQTg+NCDqht97D6+Ul1f+eiiS64hdvOq3tFW1H8dmCB1KCkfYPVCef
 LeuGo46gxjgBPWi8L9DinOC/uAZ2VkpJJYwW3eq44pasT3v9KNf8bTG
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

1. Mark __drm_debug as __read_mostly to move it out of .bss into
   .data..read_mostly, isolating it from writable .bss globals in
   built-in DRM builds. In a 12-vkcube test, its read rate is ~83.3 kHz.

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
Changes in v2:
- Reword patch 1 commit message and cover summary to explain drm-y
  alphabetical .bss packing across separate files and CONFIG_DRM=y vs
  CONFIG_DRM=m .data..read_mostly alignment, dropping the claim that
  the neighboring .bss globals are hot writers (per sashiko v1).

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


