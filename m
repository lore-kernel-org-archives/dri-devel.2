Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800A9606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKuKZE/q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC72C10F683;
	Mon, 21 Dec 2026 14:06:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1915A10F683
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:06:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4349E60ED0;
 Mon, 21 Dec 2026 14:06:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DABC11F000D9;
 Mon, 21 Dec 2026 14:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797861964;
 bh=zLAUlBR0K5/Z3krjLOGNeSuRmB9dAFZjIL/U6ZFu3cM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JKuKZE/qlMccJBSHjbmv6rtfCe2H6H7bXfSoTPF8cwD1rRRtSlPFLzc2olvQdwlEv
 ptofJ35oIUZA3I58HXiOwVMHkJ0RUOS1PbdjfBkG0aUToJxs45WrkJBeajbvO3lifD
 fgzNWoVBu1M1Dxig958ZI7rM6uH+OCp5tLUC+FXTIY0k0yepMue6MQinCI3cjK9TY5
 N629ZsEQbtRL4YhZHVvL4620AY4SAT0TZjS3YjG8DFdNB8d9AWJ7o0AtRSYIok4q0t
 EM+w++4JXFQB46DPEHHd1a4EGPSlwlFaBds3JYI5e9oh+fedAXkRak+v5S1slp5j8y
 I+lwhwgYLECFQ==
Message-ID: <sashiko-outbox-281770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/6] drm/imagination: Fix size of FW header members
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221-b4-commonize-fw-segment-loading-v9-2-814d2f42b8a7@imgtec.com>
References: <20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com>
 <20261221-b4-commonize-fw-segment-loading-v9-2-814d2f42b8a7@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:06:03 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit 6bd7ba5bf3ae694f1840a6e0eb0467e386e24e12
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

> drm/imagination: Fix size of FW header members
>
> Don't use enum types directly in the FW header structures, since these are
> not guaranteed to be the required 32-bits.
>
> Signed-off-by: Matt Coster <matt.coster@imgtec.com>
> Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>

[Severity: Low]
This looks like a bug fix for the enum fields in struct pvr_fw_layout_entry.
Should this include:

  Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware lo=
ading")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-commoni=
ze-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com?part=3D2
