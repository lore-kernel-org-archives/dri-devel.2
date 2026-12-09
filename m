Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ECC606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HclC8rHF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA8A110FCA9;
	Wed,  9 Dec 2026 06:44:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CEFC10FCA9
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 06:43:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 54F4E434BD;
 Wed,  9 Dec 2026 06:43:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B7D1F00936;
 Wed,  9 Dec 2026 06:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798635;
 bh=Fk8d/PYNYtzMlf8+yy3jWHxt4y+JeQ3oeplwmC3yQBw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HclC8rHF3qbppv75Z2iH3l/TA3puSvAtrznRVu0UW2nHnjqz/rO5hrC869jpcoe8l
 vvpVoh/GCBE9xJACFfuUp8342yEXg12RyXAPyotlZDaI++plJFagvXniM13oLeg7Ll
 nsHEBZtp4rNchuuCgV6t60fuvAfWWYQNfg6laJEPm8hVkzVWcAMbTYHOID/b1itrQb
 PEehdjiSa/VFyvSUqK6K5Zis+4iS0adjI9JyJQJQLT/5RIa0lCJg9GkyvHp3ubBnes
 QSbjAO1x9StuZAIA/CMg0hfX0Or1+udf4D/Z7QYYJT4jqENOvQesxskC6XOvisuDnt
 uYJtTYd0hYBLw==
Message-ID: <sashiko-outbox-258155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/6] drm/imagination: Fix size of FW header members
To: "Alexandru Dadu" <alexandru.dadu@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-b4-commonize-fw-segment-loading-v5-2-baa12b04ed20@imgtec.com>
References: <20261209-b4-commonize-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com>
 <20261209-b4-commonize-fw-segment-loading-v5-2-baa12b04ed20@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:43:54 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: missing Fixes trailer for FW header enum size
  fix
--

commit 4fef8e7071a6575d9425d8582b65213ffb29fe97
Author: Alexandru Dadu <alexandru.dadu@imgtec.com>

> drm/imagination: Fix size of FW header members
>
> Don't use enum types directly in the FW header structures, since these are
> not guaranteed to be the required 32-bits.
>
> Signed-off-by: Matt Coster <matt.coster@imgtec.com>
> Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>

[Severity: Low]
This fixes the enum fields originally added to struct pvr_fw_layout_entry.
Should this include:

  Fixes: f99f5f3ea7ef ("drm/imagination: Add GPU ID parsing and firmware lo=
ading")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-commoni=
ze-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com?part=3D2
