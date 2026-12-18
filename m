Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069E9606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSZ+RVOP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E19510F20D;
	Fri, 18 Dec 2026 15:33:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B13BF10F219
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:33:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6C68343C33;
 Fri, 18 Dec 2026 15:33:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2E01F000DB;
 Fri, 18 Dec 2026 15:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797607983;
 bh=2dWULOWCdw8Chyrc4TaE/xU2hcd46To6oB42TVM0WS4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bSZ+RVOPJ7TV8xkhT6qrvgkthBdG8qOw27cYLJFNnLLpDUTdGXjhXTn8X+7oF9jZT
 PzistBKglqyNPi1m64wxxec5QdMxLLKLOT/LiziQcc03M7m2ZjCJqTWkxd0VTxmjip
 rglkcgDHT1TqPbh66LD5BTsETz8wRaAasZuzFNoNC4Yhqh96XqNvmFoAbgrrnSsZtV
 JHz52oVxq2Buk0hURwPcUn+64xC+AQOdBDZKNpHgkkJNsyzhD93i8Lfg2UX9I0wrOQ
 BPPnGNcS3uvjhirBE6hzSl3XlIOF4zT5jzluUamoFDnOw/xQe7Br3yHyFV+R/Q7cqi
 lPCO1xYDCEy8g==
Message-ID: <sashiko-outbox-278033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/6] drm/imagination: Fix size of FW header members
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-b4-commonize-fw-segment-loading-v8-2-bbb8791b2dfb@imgtec.com>
References: <20261218-b4-commonize-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com>
 <20261218-b4-commonize-fw-segment-loading-v8-2-bbb8791b2dfb@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:33:02 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: missing Fixes trailer for FW header member size
  fix
--

commit cafd03053a342a94a640c9bd31afc82550507251
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

> drm/imagination: Fix size of FW header members
>
> Don't use enum types directly in the FW header structures, since these are
> not guaranteed to be the required 32-bits.
>
> Signed-off-by: Matt Coster <matt.coster@imgtec.com>
> Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>

[Severity: Low]
This fixes the non-fixed-width enum fields in struct pvr_fw_layout_entry
introduced when firmware header parsing was added.  Should this include:

  Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware lo=
ading")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-commoni=
ze-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com?part=3D2
