Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18320606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KF5aqsCt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76C9610E273;
	Fri, 18 Dec 2026 08:47:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA7C710E273
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:47:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7F70140052;
 Fri, 18 Dec 2026 08:47:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50BD11F000D9;
 Fri, 18 Dec 2026 08:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583650;
 bh=JjwQW62YWTraqHX7RT5Alrg8q1ruDdBul/+6yBFtDB8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KF5aqsCtcQSOVr90MAhGb6EJKxaHRkTezPsjOrm1LCDHCG6NLJc78exSZYmQX2yow
 mv9pJ36LRMEEl1VtQUjC9brzdGmsjmiBVHRk6WpratrYaaPhsQ1EjYxnqXlAEfRk3Z
 McPYbMScmgX8nQRZ6BNrQZwg8ie+KF2PyzCt6/tb4c/MZ3fp6GbXNA96bTxb+OQ1+V
 iYtKslS7bk86OxW52/TTp2OeXoMu4pwPr33Rzc9K3JaRQjIRlpm8ZdktAzWRaMybXq
 9jDIcT1YEZvgU3+yOU1ZpK2uCwQoWFIdLHv9nSiB2NMyel5mqhpPegYF0Ss0C5t389
 0dTfP1IQPfwvQ==
Message-ID: <sashiko-outbox-277034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/etnaviv: validate perfmon result offsets
To: "Shawn Shao" <shawnq1@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217145646.3923510-1-shawnq1@163.com>
References: <20261217145646.3923510-1-shawnq1@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:47:29 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/etnaviv: modular KUnit build fails on
  copy_to_kernel_nofault() and license
- [Medium] drm/etnaviv: missing MODULE_LICENSE() and
  MODULE_DESCRIPTION() in KUnit test
- [Low] drm/etnaviv: Fixes tag cites wrong commit for
  submit_perfmon_validate()
--

commit c7e25546118b8585eadd4cb55ee00eaa15f11bad
Author: Shawn Shao <shawnq1@163.com>

> drm/etnaviv: validate perfmon result offsets
>
> The perfmon request's read_offset is an index into a u32 result buffer, b=
ut
> submit_perfmon_validate() compares it with the BO size in bytes. For a 4 =
KiB
> BO, read_offset 1024 passes validation. etnaviv_perfmon_process() uses the
> value as a u32 index, so the store is at byte offset 4096, immediately be=
yond
> the mapped object. Etnaviv creates the mapping with VM_MAP, so sampling t=
his
> request faults on the guard page.
>
> Compare read_offset with the number of u32 slots in the BO. Keep the sepa=
rate
> zero-offset rejection because that slot is reserved for the sequence numb=
er.
>
> Fixes: 249300c740e5 ("drm/etnaviv: add performance monitor request proces=
sing")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Does the Fixes tag point to the wrong commit?  Commit 249300c740e5
("drm/etnaviv: add performance monitor request processing") only added
etnaviv_perfmon_process().  The byte-size bounds check and error log in
submit_perfmon_validate() were introduced in:

  Fixes: c8e4a7fdea98 ("drm/etnaviv: copy pmrs from userspace")

[ ... ]

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.c b/drivers/gpu=
/drm/etnaviv/etnaviv_perfmon_test.c
> new file mode 100644
> index 0000000000000..128d573e2d0e5
> --- /dev/null
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.c

[ ... ]

> +	ret =3D copy_to_kernel_nofault((u32 *)vaddr + offset, &value, sizeof(va=
lue));

[Severity: Medium]
Can this build when CONFIG_DRM_ETNAVIV_KUNIT_TEST=3Dm?

DRM_ETNAVIV_KUNIT_TEST is tristate and defaults to KUNIT_ALL_TESTS, so
allmodconfig builds etnaviv_perfmon_test.o as a loadable module.
copy_to_kernel_nofault() in mm/maccess.c is not exported, so modpost
fails with an undefined symbol error.

[ ... ]

> +kunit_test_suite(etnaviv_perfmon_test_suite);

[Severity: Medium]
Does this file need MODULE_LICENSE() and MODULE_DESCRIPTION() (along with
linux/module.h) for modular builds?  When CONFIG_DRM_ETNAVIV_KUNIT_TEST=3Dm,
modpost fails the build on the missing MODULE_LICENSE() and warns on the
missing MODULE_DESCRIPTION().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145646.3923=
510-1-shawnq1@163.com?part=3D1
