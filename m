Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC21E606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKQ3MOaX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4909E10E37B;
	Tue,  8 Dec 2026 10:40:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6999E10E37B
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 10:40:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2FA6441830;
 Tue,  8 Dec 2026 10:40:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015451F0092B;
 Tue,  8 Dec 2026 10:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796726408;
 bh=B4w10mq3LOICMzqcskL7EpExDwmhQENwZczfN1S+pZw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VKQ3MOaXjLse920FjoiKFxTBxHXaTW40lxEFf3rAZzl9RnBteY3vE7WudOt5WH2Hd
 NUo2vjJD9tWfXPSIWiDDnDgQCbD5sM98rMSj4S3V36Fi1sVt/3q8vHPLdGsMyWSA8T
 P+3HhHwCdwULeEAi1c0/zZ0bovGFl6n31xVvqhChKXSXP1aj3Hu38CIwfF6P0UMp22
 pRZWD0z02QapcA+vpndkq/GEqG8drtga6/E7VzbObcROzCxj+H2BsXJZxd8p3enHcR
 PbBwY+4aXyoaN+PMedhD/QwsbYN5dKCB+Ta83Ws2LBYYwLUDo/UkfaT1EbYr3xublb
 LJO5YB2S7UUdw==
Message-ID: <sashiko-outbox-256214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] misc: fastrpc: exclude mapped buffers from inline
 overlap calculation
To: "Juntao Hu" <hujt25@mail2.sysu.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208101641.11732-4-hujt25@mail2.sysu.edu.cn>
References: <20261208101641.11732-1-hujt25@mail2.sysu.edu.cn>
 <20261208101641.11732-4-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:40:07 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] misc: fastrpc: Fixes trailer cites c68cfb718c8f instead of
  25e8dfb83cda
--

commit 56fe4f3816e257c41ac9fdbc7f7dd7370e314566
Author: Juntao Hu <hujt25@mail2.sysu.edu.cn>

> misc: fastrpc: exclude mapped buffers from inline overlap calculation
>
> fastrpc_get_buff_overlaps() merges user address ranges across all
> invoke arguments without distinguishing dma-buf-backed ("mapped",
> fd !=3D 0 && fd !=3D -1) arguments from inline arguments. However,
> fastrpc_get_payload_size() only reserves payload space for inline
> arguments because mapped arguments are not copied into the invoke
> payload buffer.
>
> When an inline argument overlaps a mapped argument's user virtual
> address range, the mapped argument inflates olaps[oix].offset without
> contributing any bytes to the payload buffer. fastrpc_get_args() then
> computes rpra[i].buf.pv =3D args - olaps[oix].offset before
> ctx->buf->virt and performs an out-of-bounds kernel write via
> copy_from_user() (or out-of-bounds read in fastrpc_put_args()).
>
> Skip mapped and zero-length arguments when computing inline overlap
> offsets in fastrpc_get_buff_overlaps(), while retaining all raix
> entries for iteration. Also verify inline copy spans remain within the
> allocated invoke payload buffer in fastrpc_get_args() and
> fastrpc_put_args().
>
> Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke metho=
d")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>

[Severity: Low]
Should the Fixes tag cite 25e8dfb83cda ("misc: fastrpc: take into account of
overlapping buffers") instead?

fastrpc_get_buff_overlaps() and the olaps[oix].offset subtraction in
fastrpc_get_args() were introduced there rather than in c68cfb718c8f ("misc:
fastrpc: Add support for context Invoke method").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208101641.1173=
2-1-hujt25@mail2.sysu.edu.cn?part=3D3
