Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A35606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqijBPMo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5942310FBB4;
	Tue,  8 Dec 2026 15:43:23 +0000 (UTC)
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com
 [209.85.215.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 645BA10E02E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 02:48:43 +0000 (UTC)
Received: by mail-pg1-f180.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso1300782a12.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 18:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796525323; x=1797130123; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
 b=rqijBPMoZCDRHmp14tWZN8l10Q4djjPHIKSQ2upnfLgFM4XZlCgJ+G5Gz8pUNiQ/wo
 Bm046QsHgCf52GEr2KWRZeY3aHateOzHJrQ+eFs1kDvLFHSrmZPzx8rBkpjt/TnDDG10
 GqAIKfLrk/PyYJXa8ukoHQs2DkXs4+7SA6QdwFvDOi1TWBBVPzWY62fqjGTOa5N+afsL
 0BG2h+HPiGJpZqTtWu8C1aZ5Cq6k68FBumvloOSl+EXJIc9+xNoBpdCYqpcDmRnsZCYz
 9sKf5o1ECQbPjOz9/AUAmp1C9yHpH61iORUnO3F1MRrIJ/Ozhy/CPRnO0JxPS7sHU7mw
 ny+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796525323; x=1797130123;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
 b=Q2oJ56mzL4NMzqDDcMbOOH1hCfK02M6fxRJA8CqjqKEHdMevpNjBPFo2nDzfwwL1U1
 kDukaj2Io2LnnE1m1mPJK63LY+Kyi7pXyWE9UPrrgTl6Un8R1e3atkSKMswA4i/hTRNt
 NiDv1RS9Gl9ypCHeJZJclbULTLaN+5ZF6jAZcd14o8pIDktqxkkJlf7yF84wmcO2IclS
 I+Q2YMYncPmOAwMDUr+za99wSX8A6NxZa6JcssQ5u0ZA0edr012PSaFmU4VAghrNEsiS
 jVUakXYTnjMGwxsDJ7/1hTnJRkSorLPSxEc5tDutgGHg6LzJSUXcaM3QAwf3nVs1f+9R
 UKyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFNmLzdeHsR7ozig0WmhbnUYECIZvVUpdpy4nYiJ/h+kIjFOAU+e0gKbJxfdLIIfajo/ktWuPpn7X8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z93mDTOFnpJUDQINHpvBzi4OJArtPbJqd8Ht3gb6phpPB7pLISM
 emXkWCFxTVTekpZCL/6CiwBWkXrhfkMRRzjoKMzGMNk6IdShkyJNqLXf
X-Gm-Gg: AZFdTZckg6/F8iWbtGXD0i3GUyYW6vnzSTGpd2xnsnkXiQHcdVhsZCMm70KA/F5Lera
 oB1Bx7Q7L8NNZo4Z4g3AOk/58UL/DRbu1FRIgg3ZIRAOm4N+sbQjUDrN3mCnnD9VmKJEhvLr5Cr
 YMk56MaaFIhdg7QKRSyPBLEO8uggZwnMI/gk7Njg2RnHUaq182nbPtf6QQM8kKNy7F3ZRrd0fmM
 s/4QruYiNN4fHZR2g46/DR3R74mjm699+Q0BaPhQGaAcCyLnRpNESBCJ51WrfIOooZo7wrt3dwc
 V2UwUd+JvpZ70e9Ep0VqR+JTrPUdCeoIYL0XoD97NSVNOtfi144CmqmbCru92FOYDcTDkF+r8WH
 ipixNnHLXT3LKufIyYWv3TuOvnlAIZb72VJZa/iAZuEGV7+iuhnlf/lDdoQGC1FDPUV8E3XiMqj
 209hKKOBcSHf17++OQm+q+I0tZDaL49fzdpFBgfzxCtxkI5N4ZVBdTJH2cKtdQKoVcveHBHnab5
 Qqm6V9agMhsQwjv/64FX/scAOfGJb35Dxj+2U2ROdjDFj5NIq9lLvfDfXzeapXPPol4Pn4meLhO
 krulku6dbZnZDZwLm9Fh5TeWtkH+JYc0kUyQwTYqNYIgGl6kIygC+xi5PDhsLD8fBTpgGkT0MAL
 dmA==
X-Received: by 2002:a05:6a21:687:b0:3f8:87a0:9267 with SMTP id
 adf61e73a8af0-41562323f9amr6720550637.62.1796525322825; 
 Sat, 05 Dec 2026 18:48:42 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 05 Dec 2026 18:48:41 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
 Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, dri-devel@lists.freedesktop.org,
 driver-core@lists.linux.dev, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v3 0/2] component: fix match add failure handling
Date: Sun,  6 Dec 2026 10:48:31 +0800
Message-ID: <20261206024833.37825-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

v2 fixed component_match_add_release() allocation failures in individual
ASoC codec helpers. Review pointed out that the underlying problem is in
the component helper: component_match_add_release() has a void interface,
so callers that pass owned data through wrappers such as
drm_of_component_match_add() cannot reliably drop it on failure. The same
error state can later be passed to component_master_add_with_match(),
which dereferences match->num.

This v3 moves the match-data cleanup and ERR_PTR handling into the
component core. The wcd938x us/euro mux cleanup that was previously
bundled with the match allocation fix is kept as a separate patch with
its own Fixes tag.

Changes since v2:
- Replace the per-codec match allocation checks with one component core
  fix.
- Split the wcd938x mux cleanup into a separate patch.
- Route wcd938x_populate_dt_data() failures through mux deselect as well.

v2: https://lore.kernel.org/r/20261204125837.81419-1-zhiqizhangg@gmail.com

Zhiqi Zhang (2):
  component: release match data on add failure
  ASoC: codecs: wcd938x: deselect mux on probe failures

 drivers/base/component.c   | 17 ++++++++++++++++-
 sound/soc/codecs/wcd938x.c | 24 +++++++++++++++++-------
 2 files changed, 33 insertions(+), 8 deletions(-)

-- 
2.54.0 (Apple Git-157)

