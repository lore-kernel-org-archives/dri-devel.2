Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75CF606A32F
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCv91x3j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33AE610E1EB;
	Mon, 30 Nov 2026 03:09:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AF1E10E1EB
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:09:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3C67761B26;
 Mon, 30 Nov 2026 03:09:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ABF41F0089B;
 Mon, 30 Nov 2026 03:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796008157;
 bh=l2G1T5FcTG+fbZ6nt/g/FdbhDjfxrGQm3ZIYAGm6Bqk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZCv91x3j6MMG420qwbF2HKUmYGF5XVfoxcrpe7pGMMOnCbai7m6mxEOnquZnCTXl0
 2YK34kvNsFv7dtZ9kdBEiWVJNAHDUHsbxHZcNFD01h/Nu7bCpCZG4+1cXOlms6mXNZ
 mpM/3a9Bs1pQw1zAYbjQ2CnJO0xlFsQBvr/60PkJ0oBkutLXHCNoZsrkM6WPwYkTlq
 HMGeVhOqqFdv5WhirCbni60V3RVR+KPN4TiKWN+Hqp1mr382sbl9dhFgYspcnYNVim
 tZiHrFaNedfoXdL1SfXzPe0wtCjX1U/LmgeCWH4DkBXsa404y4BMHtoukO1hOOpUSM
 gjFfYng+4unkg==
Message-ID: <sashiko-outbox-240289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/rocket: Reject zero-sized BOs in
 rocket_ioctl_create_bo()
To: "Hu Xinyao" <huxinyao@kylinsec.com.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <89ABE9BE453F2F3D+1796007386.199131-1-huxinyao@kylinsec.com.cn>
References: <89ABE9BE453F2F3D+1796007386.199131-1-huxinyao@kylinsec.com.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 03:09:17 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: inaccurate commit message on zero-size BO
  failure path
--

commit 16a770184fb1378b86d900df5443b48c32c09ac4
Author: Hu Xinyao <huxinyao@kylinsec.com.cn>

accel/rocket: Reject zero-sized BOs in rocket_ioctl_create_bo()

This commit rejects zero-sized buffer objects in rocket_ioctl_create_bo()
with -EINVAL before calling drm_gem_shmem_create().

> rocket_ioctl_create_bo() passes args->size directly to
> drm_gem_shmem_create() and drm_gem_shmem_get_pages_sgt(). When
> args->size is zero, drm_gem_get_pages() allocates a zero-element page
> array (ZERO_SIZE_PTR), and drm_gem_shmem_get_sg_table() calls
> sg_alloc_append_table_from_pages() with n_pages =3D=3D 0, which initializ=
es
> chunks =3D 1 and dereferences pages[0].

[Severity: Medium]
Is the commit message accurate about how a zero-sized request fails?

When args->size is 0, drm_gem_shmem_create() calls __drm_gem_shmem_init()
-> drm_gem_create_mmap_offset() -> drm_vma_offset_add() ->
drm_mm_insert_node_in_range() with size =3D=3D 0, which rejects the 0-page
VMA offset allocation and returns -ENOSPC.  rocket_ioctl_create_bo()
returns ERR_PTR(-ENOSPC) from drm_gem_shmem_create() without reaching
drm_gem_shmem_get_pages_sgt().  The patch changes the return value from
-ENOSPC to -EINVAL and avoids allocating and releasing a zero-length
shmem object.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/89ABE9BE453F2F3D+17=
96007386.199131-1-huxinyao@kylinsec.com.cn?part=3D1
