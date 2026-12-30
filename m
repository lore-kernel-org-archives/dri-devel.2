Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC089606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 02:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=MXN6feLx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37C2510E107;
	Wed, 30 Dec 2026 02:39:30 +0000 (UTC)
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EA1610E107
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 02:39:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0CADA1780A7; Wed, 30 Dec 2026 03:39:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
 s=dkim; t=1798598361; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=opjV9UIHpGIuBSQ1wfgizxpZjWrZ7q5zhKudsLA/4QU=;
 b=MXN6feLxsTIZha3WzUmjRt5kvp29sP75AfOO7LBOig2jiIxmntluwLkzLQg5Tqpvi6Y/KX
 jX8w7+/fig9ueh9pSTrFrCDPROHLDFSaNPkcNjKdopJYBp8QIjiH16FTfeCfEfKbw7i/Z8
 uzkCP5nDihrC52R5NAOFadskQVGCYObP8DNT3VAacfUTb3p0VVOC/hLVQROGCPzOuiViV3
 ZTSV4qBDnaLnlaNCcXfYPi5beWmsjo5sH6FTNCJVU2DHriOHRCTxAdKWAyKp1rPk2nkarm
 Qo6zzmc7sanbZlhZ5SxfIWl9LiU5BGFAINUFUaHV8iU1ftoiSnQnz87akBhnYw==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>,
 Luigi Santivetti <luigi.santivetti@imgtec.com>,
 Frank Binns <frank.binns@imgtec.com>,
 Matt Coster <opensource@mtcoster.net>,
 Brendan King <brendan.king@imgtec.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, imagination@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/imagination: Let running jobs finish before unmapping
 on file close
Date: Wed, 30 Dec 2026 03:39:18 +0100
Message-ID: <20261230023918.2133489-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com>
References: <20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ryan,

I see the same bug on a TrimUI Smart Pro (Allwinner A133, GE8300), and
your patch fixes it there. I killed each client 20 times while it was
rendering, on 7.4 plus my patches for the A133:

                    without        with your patch
  vkmark            34 resets      0
  glmark2          183 resets      0
  vkcube             0             0

Without the patch, every vkmark and glmark2 run caused at least one reset.

Tested-by: Leonard Widler <leow149@lucidmail.xyz>

About the polling and the 500 ms limit: I've been using a different fix
since November. It adds the finished fence of each job to the reservation
object of the VM, and pvr_vm_unmap_all() waits for those fences. It also
had no resets in the same test.

There is one catch: a finished fence keeps its context alive, so the
fences have to be removed again. Before I did that, every run leaked a
context. A hung job can also block the close for up to 60 seconds.

I don't plan to send it, since yours is already on the list, but feel free
to use any of it:
https://github.com/leow149/trimui-a133-mainline-port/blob/57ec92b/patches/linux/0010-drm-imagination-Let-in-flight-jobs-finish-before-a-c.patch

My patch was written with Claude.

Leonard
