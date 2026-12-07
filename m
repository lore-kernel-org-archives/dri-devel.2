Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F2C606A698
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=JtVwXkY9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 123CA10F5AD;
	Mon,  7 Dec 2026 18:18:21 +0000 (UTC)
X-Greylist: delayed 370 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 18:18:14 UTC
Received: from forward205a.mail.yandex.net (forward205a.mail.yandex.net
 [178.154.239.88])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78CB110E609
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:18:14 +0000 (UTC)
Received: from forward504a.mail.yandex.net (forward504a.mail.yandex.net
 [IPv6:2a02:6b8:c0e:500:1:45:d181:d504])
 by forward205a.mail.yandex.net (postfix) with ESMTPS id 8D0C6C1D77;
 Mon, 07 Dec 2026 21:12:01 +0300 (MSK)
Received: from mail-nwsmtp-smtp-production-main-66
 (mail-nwsmtp-smtp-production-main-66.yp-c.yandex.net)
 by forward504a.mail.yandex.net (postfix) with ESMTPS id CDF46C0214;
 Mon, 07 Dec 2026 21:11:57 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-66 with ESMTPSA id
 eBV8GHxfuqM0-HA64B1N9; Mon, 07 Dec 2026 21:11:57 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
 t=1796667117; bh=ue0ROrOpaAygsZYlx4VCYm20eX1M0M4GOug6gP4aY+0=;
 h=Cc:Message-ID:References:Date:In-Reply-To:Subject:To:From;
 b=JtVwXkY974mqJZY6KwYPKL9eBKF/jcwosYAmKve5ZoWTsbv08EfU0rrCPiAlqeGB5
 YLlQ+Qbw50E6wCmZmSOmxGknZosihJRP4Qwioq2jrdk7jo3UVBTj3ijFvLpg4y5C+H
 K8tBmgi44lfsxYbWpQhB+nub39fKHHazQleUn760=
Authentication-Results: mail-nwsmtp-smtp-production-main-66;
 dkim=pass header.i=@yandex.com
From: Alex <xnderv@yandex.com>
To: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2] drm/nouveau/fifo/gf100-: reset the faulting engine
 even if it switched channels
Date: Mon,  7 Dec 2026 21:11:37 +0300
Message-ID: <20261207181137.44897-1-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127113005.981725-1-frederic.mahe@cirad.fr>
References: <20261127113005.981725-1-frederic.mahe@cirad.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Nov 27, 2026 at 12:30 PM CET, Frédéric Mahé wrote:
> Tested on GF108 and GF119 only. gf100_fifo_mmu_fault_recover() is also used by
> gk104, gm107, gv100 and tu102 (non-GSP), so the change applies to those
> too; feedback from such hardware is welcome.

A third Fermi chip: GeForce GTX 560 Ti (GF114), with the author's
nv-mmu-fault tool. v2 was applied on top of a 7.0 tree that also
carries our out-of-tree clock changes; nvkm/engine/fifo in it is
identical to v7.0.14 before the patch.

"nv-mmu-fault -e noctx" (fault READ at 0, HUB/CTXCTL):

  without the patch   GPU lost at the first run, on Ubuntu's
                      7.0.0-48 module and on our own 7.0 build: runlist
                      timeout, WARNING in nv50_runl_wait(), SCHED_ERROR
                      0d, WARNING in nvkm_runl_preempt_wait()
  with v2             60 of 60 runs recovered, no timeouts, GPU keeps
                      working

With debug=fifo=debug, 20 more runs: the GR status at recovery was
0x01040007 every time (not busy, so no valid context), and GR was reset
through the new mask in all 20.

"nv-mmu-fault -e gr" once a second while three shader_runner processes
keep GR busy, 40 rounds (fault WRITE at 0, HUB/DISPATCH): 40 of 40
recovered with v2.  On this chip the unpatched module also recovered
40 of 40.  A debug=fifo=debug run with v2 shows why: GR was still on
the faulting channel in every one of 40 faults (status 0x111000NN or
0x110000NN with NN the faulting channel), so none of them needed the
new mask.  This case does not show the bug on GF114; only the noctx
case does.

So for GF114: the regression is there, and v2 fixes it.

Tested-by: Alex <xnderv@yandex.com> # GTX 560 Ti (GF114)

The test runs were prepared and their logs analysed with the help of an
AI assistant (Claude); I ran them on my own card.
