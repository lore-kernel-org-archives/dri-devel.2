Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B967D606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 23:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOEZ3vZZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E64D10E21C;
	Wed, 30 Dec 2026 23:48:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E6D810E21C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 23:48:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 587CD609F2;
 Wed, 30 Dec 2026 23:48:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F072D1F000DA;
 Wed, 30 Dec 2026 23:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798674510;
 bh=n3UdN7VBLNMdGtMvq0pQQlaYj+DmrGxiOYE/iVnCDpE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TOEZ3vZZ8uS9tVz/nJwqImr7Xb0oAm9iBw10TgQwXxTw9RsUV6dFuoPtd4ZymRfeI
 gbwbefwB87g6wrUNeP+zmc4S2oI1kJEqc1WOBcEdnqXGz+3sL/+QenvwWq2YhtsLid
 cZqPbmL0P8UCF4nTkRG6+08pmQxTknsd0QnBs2Xj9MG7VBCjngEosaHoQBQztN6mfU
 zUjXfOd+P3GvWw7SvYfQJm3HGiBVglvaMP6x6WtC8BWZXlnba69EtyNmbMgdokEBTr
 MDF9+PrNBOggktqXXMO1CEphRMbxylsBqcnd+JhSP8Rud7o43oVEcCTzRw/nc7wBdj
 1RzRFtwMJNluw==
Message-ID: <sashiko-outbox-293416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau/kms: fix dithering_depth property comparison
To: "Zakaria Mahsin" <zakariamahsin@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-nouveau-dithering-depth-v1-1-c44bbd060d74@gmail.com>
References: <20261230-nouveau-dithering-depth-v1-1-c44bbd060d74@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 23:48:29 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau: missing Fixes trailer for
  nouveau_conn_atomic_set_property() fix
--

commit 8347351f63efd729342cb94bb16d6a3b2d027f8e
Author: Zakaria Mahsin <zakariamahsin@gmail.com>

> drm/nouveau/kms: fix dithering_depth property comparison
>
> In nouveau_conn_atomic_set_property(), handling of the dithering_depth
> property erroneously compares val against asyc->dither.mode instead of
> asyc->dither.depth. Fix the comparison so updating dithering_depth works
> properly when val matches the current dithering_mode.
>
> Signed-off-by: Zakaria Mahsin <zakariamahsin@gmail.com>

[Severity: Low]
This looks like a bug fix for the dithering_depth comparison introduced
in nouveau_conn_atomic_set_property().  Should this include:

  Fixes: 616915ec7629 ("drm/nouveau/kms: subclass atomic connector state")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-nouveau-di=
thering-depth-v1-1-c44bbd060d74@gmail.com?part=3D1
