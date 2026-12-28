Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C772606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:26 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3740910F4C6;
	Tue, 29 Dec 2026 10:22:18 +0000 (UTC)
X-Greylist: delayed 493 seconds by postgrey-1.36 at gabe;
 Mon, 28 Dec 2026 13:34:40 UTC
Received: from avoton.xop.fr (avoton.xop.fr [51.159.23.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40C0610E564;
 Mon, 28 Dec 2026 13:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=benjamin.gaillard.name; s=2017-08-15; t=1798464385;
 bh=ERC6kTZVzZ/j0nJmNJ9A3l+K04twguECw+p0Kxd7rGs=;
 h=From:To:Cc:Subject:Date:From;
 b=R352r4XJG+ZtBpKNGMKoMXsrLKveTNkMjvxb5F/quK+YWkB1LOQlqILu7WHTZlqZp
 hYCFVpCOwIevNwrHQi3jdR2yPIipdIKDSOSB1zfl3IwuhJDfoKtrZUZENF3TvpZDTa
 BwIV2VHptoftsCeLyuLd94wTNDg4p/empA9xx4bDq7Su01yMadh8Hpvkzcn0mY0MjX
 NUpG3kBOxhwJbV/cJoCjOMeuh1ovd867bAW2gGPpn3gp2eHkdqDXLhvWgCjuqaDmJg
 VX49pSVk+ALy6VhchS9wxcN7xkLNNR2KYwDKAtXHVaZP/aCZ7gwKBJ1Jv6ToD7Ar+4
 mNWxHMJdJfNFA==
Received: by avoton.xop.fr (Postfix) id DA4F28D847;
 Mon, 28 Dec 2026 14:26:25 +0100 (CET)
From: Benjamin Gaillard <git@benjamin.gaillard.name>
To: lyude.paul@maintainer.cc,
	dakr@kernel.org
Cc: dparravicini@gmail.com, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org,
 Benjamin Gaillard <git@benjamin.gaillard.name>
Subject: [PATCH v2 0/2] drm/nouveau: fix dual-mode DisplayPort connectors
 losing the output
Date: Mon, 28 Dec 2026 14:25:40 +0100
Message-ID: <20261228132542.13871-1-git@benjamin.gaillard.name>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 1.4.6 at avoton
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a respin of Daniele's series [1], which fixes external DisplayPort
outputs that disappeared after 6.1 on NVAC (GeForce 9400M), and possibly on
other GPUs where the VBIOS lists the TMDS output of a dual-mode connector
before the DP one. v1 had its whitespace mangled and didn't apply.
Daniele agreed to me sending this v2.

Patch 1 restores the connector itself (broken since 6.5), and patch 2 the
detection of native DisplayPort sinks (broken since 6.7).

Tested on a MacBook5,1 (NVAC), with a 1920x1080 display connected through a
passive HDMI adapter, on Debian's 6.12.122+deb13-amd64 kernel with nouveau
rebuilt with both patches:
- The display is detected when connected at boot
- The display is detected when plugged in while running, after booting with
  nothing connected
- The native 1920x1080 mode works

Not tested:
- Native DisplayPort sinks with this version. Daniele tested v1 with one, on
  the same GPU and Linux 7.2.5. The adapter only exercises the fallback to
  the TMDS output in patch 2.
- Running a current mainline kernel. The patches apply to it unchanged, and
  were build-tested on 7.3.8.
- GSP-RM GPUs, DMS-59 connectors, MST.

An LLM (Claude) was used to compare the logs of working and broken kernels,
to find the cause in the source and the commits to blame, to rework the
code from v1, and to write the commit messages and this cover letter. I
reviewed the result and tested it on the hardware above.

Changes in v2:
- Fix the whitespace, and send one patch per mail
- Patch 1: rework the lookup, no functional change intended on DP connectors
- Patch 2: probe the DP output only once, and drop the list of connector
  types, as looking for a DP output is enough
- Add Fixes and Cc: stable tags

[1] https://lore.freedesktop.org/CA+eWHqcvKvBoW=piGbbRLOMQi99Hsd_Qo3Ge+BGAMQ1ucOg03w@mail.gmail.com/

Daniele Parravicini (2):
  drm/nouveau/nvkm: pick an AUX-capable output for DP IRQ events
  drm/nouveau: probe the DP output first on DisplayPort connectors

 drivers/gpu/drm/nouveau/nouveau_connector.c   | 22 ++++++++++++------
 .../gpu/drm/nouveau/nvkm/engine/disp/uconn.c  | 23 +++++++++++++++----
 2 files changed, 34 insertions(+), 11 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

