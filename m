Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5468606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 06:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJJ/qwbj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53ACC10E96D;
	Sat, 12 Dec 2026 06:34:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9D8110E0BD
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 06:34:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D6E1D60E46;
 Sat, 12 Dec 2026 06:34:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087E91F00936;
 Sat, 12 Dec 2026 06:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797057248;
 bh=FQf/SSROxdVxJLDhAVfDUzf5MXo9FL/g/5akYdIm+aI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AJJ/qwbjJhLLlYkO9qqCjh5m00HNv9rFLuj2hBEkUotIkLq0e5yNqivqF5hpA2syJ
 S2grMZ6LNjl+X9/N4ucREO9W8RsY3a5qt4R7WacKojwfNUxFh1BWQMztCmEeZa2E6K
 6IddXmlXjGSlBQJs9FiacojoGcnBGO1Zg0gJmM32BUNoD+c98ScEP4GAljwZ3N3Wqz
 Xi4kCDcKkaXNZpDRN2uymVM81kDf6v0JsClJWH1fSOH+GpJ1T5PPiNU9Ph6OGe7T4x
 H0HU1BlJ1+BATx9awWnPsARPSD/Qt8FDjITXpma1SOFJTuCWsCvQGsu/qLQVntXNsr
 KPd5A6O0OFV1g==
Message-ID: <sashiko-outbox-265127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/amdxdna: Fix hwctx use-after-free in
 amdxdna_cmd_submit()
To: "ZiYue Luo" <yyymoon3@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212062413.162082-1-yyymoon3@163.com>
References: <20261212062413.162082-1-yyymoon3@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 06:34:07 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] accel/amdxdna: commit message misstates
  amdxdna_drm_wait_cmd_ioctl() tracing
--

commit 6f3ab59a8d2aa50a59f47b6a8b42afa62000d7b4
Author: Ziyue Luo <yyymoon3@163.com>

accel/amdxdna: Fix hwctx use-after-free in amdxdna_cmd_submit()

This commit moves trace_amdxdna_debug_point() before srcu_read_unlock()
in amdxdna_cmd_submit() so hwctx->name is not dereferenced after
releasing the SRCU read lock.

> Move trace_amdxdna_debug_point() before srcu_read_unlock(), matching
> amdxdna_drm_wait_cmd_ioctl().

[Severity: Low]
Is the comparison to amdxdna_drm_wait_cmd_ioctl() still accurate?

amdxdna_hwctx_wait_cmd() calls srcu_read_unlock() before returning, and
amdxdna_drm_wait_cmd_ioctl() calls trace_amdxdna_debug_point() after that
with current->comm rather than hwctx->name.  Dropping that reference
would keep the commit message accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212062413.1620=
82-1-yyymoon3@163.com?part=3D1
