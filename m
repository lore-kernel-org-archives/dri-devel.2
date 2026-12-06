Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A4C606A322
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 17:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AHoBE6U0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D87C910E2FC;
	Sun,  6 Dec 2026 17:20:35 +0000 (UTC)
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E79BB10E2FC
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 17:20:28 +0000 (UTC)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-387568f8f14so2601953eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 09:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796577628; x=1797182428;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+6EntkJbUlCIhxkWFXOW+PJ0YH9jgQLbLLt6EJjX7h8=;
 b=AHoBE6U0Vm1rR/hspj9/QI1/5WkLc82sIhj6C2z7qiyIWkUsgLlDV6msZhUUZ+uLuR
 AQvC01fk0SA7Jl+bp39RH2XLE1SvQnKAcvvVmC+oN2NXdRhqSEXKX2mqXDa0uypH1fOV
 aJqwMFoGwGshC5Mr8Zl3k5FzwDXXiC3Z5tZhdEj6Cq9Hax4Z2yrNL6vWhNFOtKaREGh3
 1tlw4aeOKCk7EUSDZl43LqlrC4UoSa+MeK3MCLC7P1UsczDdwuPU2DaHh5IyMrILw69p
 ejIAactY/6wYsLJ7EUcqAqGsUbyFROFb46MX/ME1JY61PnBu/lXjzCwJkrT9zgWUCPQQ
 SxVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796577628; x=1797182428;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+6EntkJbUlCIhxkWFXOW+PJ0YH9jgQLbLLt6EJjX7h8=;
 b=jiojPcpQJdeMEiCpOcocKFFP1TjCoapNexcpEkph/imBXQdvKxRr3ZrYXa88Mm2HD4
 i3eer+6E4IvS20ekCx4Yz/lz+nxurdqmSCe+kVywc9GZTFVwz/IX4pC+Qra70/36n711
 DidXd44dbOA2S79IeHf3xla7TLZSNet1rTJJVqiuXfM5wYfbGKrnuSheVZ9J0UdByrsB
 hkDEKtQl1FNsGf2B5DxFBVbEN2QqpECxrVu4J0IrsQJzpZF7pYS1iI2ccHzunbh92qe0
 dTi1lSBXQnsupz4Gi3z5Hg8AiVeJeTd91uSrzxLuAKx0qwfCCdMe/OABGNHZdfbVM4bb
 1zqw==
X-Forwarded-Encrypted: i=1;
 AL+hErFADAdBGYrh2D8WrOBnDpi8natsunCMg9BpgFArSyit8MH46wOcZ4oUBwRzQHLnMZVdpvmIP0n7TzE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGSnnepqYXU7Wrrk/+lfRx7aAYqqrUj4Kmym39LAgM3MeKZ2ZC2
 n+5JCli7mTT2NALitut/pTt3fLtXz1Dt8ndqrhMxez9ogZWBwRovcf1XD9VUlr4s4Spqlfn2M9c
 Ma7A2Qutymw==
X-Received: from dyjt21.prod.google.com ([2002:a05:7300:7b15:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:65d1:b0:376:13e5:e8fe
 with SMTP id 5a478bee46e88-38751fe5019mr7537897eec.3.1796577627590; Sun, 06
 Dec 2026 09:20:27 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:22 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172023.3905134-1-irogers@google.com>
Subject: [PATCH] misc: fastrpc: Set .owner = THIS_MODULE in fastrpc_fops
From: Ian Rogers <irogers@google.com>
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fastrpc_device_register() registers /dev/fastrpc-* character devices via
misc_register() using fastrpc_fops. When userspace opens a miscdevice,
misc_open() calls fops_get(iter->fops), which runs
try_module_get(fops->owner) to prevent the owning module from being
unloaded while file descriptors remain open.

Because fastrpc_fops omits .owner, try_module_get(NULL) silently
succeeds without taking a module reference. Although
fastrpc_device_open() takes a reference on fastrpc_channel_ctx, nothing
pins fastrpc.ko itself, so rmmod fastrpc can unbind the rpmsg driver and
unload the module while userspace still holds open file descriptors. Any
subsequent ioctl() or release() on those descriptors then jumps into
unmapped module text.

Set .owner = THIS_MODULE in fastrpc_fops so the core miscdevice open
path pins the module while any /dev/fastrpc-* fd is open.

Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing .owner
  fields across kernel registration structures and miscdevice/chrdev
  file_operations ahead of follow-up __must_init work after v7.5-rc1.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  An AI coding assistant helped scan call sites, verify Kconfig tristate
  eligibility and Fixes commits, and draft the changelog. Build-tested
  as a module with LLVM=1 (x86_64 allmodconfig) and checked with
  scripts/checkpatch.pl --strict; not runtime-tested on hardware.

 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cdc2627bdaf2..a8403bcb5a73 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2327,6 +2327,7 @@ static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 }
 
 static const struct file_operations fastrpc_fops = {
+	.owner = THIS_MODULE,
 	.open = fastrpc_device_open,
 	.release = fastrpc_device_release,
 	.unlocked_ioctl = fastrpc_device_ioctl,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.915.g69d5ec7298-goog

