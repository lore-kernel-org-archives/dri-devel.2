Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FEA606A322
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zo9QpAuY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A16A610E03B;
	Tue, 15 Dec 2026 19:43:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7E5510E03B
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:42:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3773A611A8;
 Tue, 15 Dec 2026 19:42:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08461F00936;
 Tue, 15 Dec 2026 19:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797363772;
 bh=JtAQFoGRwoS4WYxFjowf9CZ2u+QDNHL6UMJqI4BoKU4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Zo9QpAuYJ4OM4NQuWsRvQdXdSCKsxRLzhV41+fbRQl1t/+MOccgfdsMPIabJQlQ0V
 pT3aW+fLrZoNA5CPG21FarwCoHyhFTMchaVL6iLzn8Vlaqmajps5JcnKiz4nfALsbf
 JV44IM0RTl0XpQNq/lNa3j4uwEiyKONOR1w4jGOkf8E7/9O5G+FgqzKVSfvGdp0aXb
 TV4Kxo2WyT+4If/Vp4Jzs6N1SFZdwFkIKIKEgYgh95NSoQnGftYjB4gZV9hk6/aUhw
 CHp5dbP+Kuw6MAmTJ9ZmRHsAc6p8mBINIWeX8igQGVOb7aGbV3bamVz9aQTau0vFd1
 Y/HrmkGV7nN4A==
Message-ID: <sashiko-outbox-271364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/nouveau/bar: order BAR2 WC writes before the
 GSP-RM flush read
To: "Mohamed Ahmed" <mohamedahmedegypt2001@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215193227.60877-4-mohamedahmedegypt2001@gmail.com>
References: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
 <20261215193227.60877-4-mohamedahmedegypt2001@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:42:52 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau: Fixes trailer cites 4ffab70118f8 instead of
  5bf0257136a2
--

commit f78e11b496515cd09598bfe8a0d56203faa97d37
Author: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

> drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
>
> With BAR2 mapped write-combining, both BAR2 data writes and the
> bar->flushBAR2 read in r535_bar_flush() target WC memory. Callers such
> as nv50_instobj_release() only issue wmb() before nvkm_bar_flush(),
> which orders stores against stores and does not prevent the WC flush
> read from issuing ahead of prior WC writes.
>
> Issue mb() before the flush read in r535_bar_flush() so prior BAR2
> writes drain before the read is issued.
>
> Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from=
 the BAR2 io_mapping")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

[Severity: Low]
Should the Fixes tag point to 5bf0257136a2 ("drm/nouveau/mmu/r535: initial
support") instead of 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush
pointer from the BAR2 io_mapping")?

r535_bar_flush() has missed mb() before ioread32_native(bar->flushBAR2) sin=
ce
it was added.  Runtime flushes via nvkm_kmap(bar->flushFBZero) and BAR2
instobj writes already used WC memory before 34e27b90552a ("nouveau/instmem:
use iomapping interface for instmem handling").

Citing the later x86 PAT overlap fix alongside Cc: stable@vger.kernel.org
stops stable backporting there and leaves older affected kernels unpatched.
Consider:

  Fixes: 5bf0257136a2 ("drm/nouveau/mmu/r535: initial support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215193227.6087=
7-1-mohamedahmedegypt2001@gmail.com?part=3D3
