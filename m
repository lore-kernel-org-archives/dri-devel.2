Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA2B606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPh4Wxyk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E06CD10E58B;
	Sun, 27 Dec 2026 17:31:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F20710E58B
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 17:31:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EAFBA609E0;
 Sun, 27 Dec 2026 17:31:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905001F000D9;
 Sun, 27 Dec 2026 17:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798392677;
 bh=3sTDcmw5z8Kdikvt5G1ip5LWsSNYj0+nI8zfVdcO3lI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IPh4WxykOV0eGcMryYZMcE4KLnAnJk+YeZ8R9cBVfwDk5tCyUk2khJt3MeujZwoul
 vgtbDWFZ8Vzkq1qmQ9OtWU9cEzKycaIlf2AK1t7kkS+fqPt/+EHz2eFH06siZL1v9m
 mwpxvZ+TigEpKzroWEjS1hlhlDII+qFh2swgQpfbwdaeXl/+GUP06zUdAA7tcR5rDd
 RYREhkcyz3qbUoNDPhaYBm8IicmDDrsm7/ezJspxgl+OVz99cQeNryUcN41Im1W8Cf
 Toy9OoSgv563bEk6v8PwEmeQbKIt+tXVEy3I0Drl1yR74yaTDbHpgIjokrEQLikmfv
 sTtR/MaGYHBiw==
Message-ID: <sashiko-outbox-289707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/etnaviv: validate perfmon result offsets
To: "Shawn Shao" <shawnq1@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261225103933.2552855-1-shawnq1@163.com>
References: <20261225103933.2552855-1-shawnq1@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 17:31:17 +0000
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/etnaviv: guard-page probe in KUnit test hangs UML and
  trips KASAN
- [Low] drm/etnaviv: commit message omits KUnit test and Kconfig bundled
  with Fixes
--

commit 88e6ad3f1743bbf49172b1134e3609245aadfebc
Author: Shawn Shao <shawnq1@163.com>

> drm/etnaviv: validate perfmon result offsets
>
> The PMR read_offset is a u32 index, but submit_perfmon_validate() compares
> it with the BO size in bytes. For a 4 KiB BO, offset 1024 passes the check
> and the later u32 store lands at byte 4096, beyond the mapping.
>
> Compare the index with the number of u32 entries in the BO. Keep the zero
> offset invalid because it is reserved for the sequence number.
>
> Fixes: c8e4a7fdea98 ("drm/etnaviv: copy pmrs from userspace")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Should the new KUnit test and CONFIG_DRM_ETNAVIV_KUNIT_TEST option be
split into a separate patch, or at least mentioned in the commit message?

The commit message only describes the bounds-check fix, so the permanent
log omits a new user-visible Kconfig option that defaults to
KUNIT_ALL_TESTS, and bundling test infrastructure into a Fixes commit
complicates stable backports.

[ ... ]

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.c b/drivers/gpu=
/drm/etnaviv/etnaviv_perfmon_test.c
> new file mode 100644
> index 0000000000000..128d573e2d0e5
> --- /dev/null
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_perfmon_test.c
> @@ -0,0 +1,54 @@

[ ... ]

> +static void etnaviv_perfmon_offset_bounds_test(struct kunit *test)
> +{
> +	const u32 offset =3D PAGE_SIZE / sizeof(u32);

[ ... ]

> +	vaddr =3D vmap(pages, ARRAY_SIZE(pages), VM_MAP, PAGE_KERNEL);

[ ... ]

> +	ret =3D copy_to_kernel_nofault((u32 *)vaddr + offset, &value, sizeof(va=
lue));
> +	KUNIT_EXPECT_EQ(test, ret, -EFAULT);

[Severity: Medium]
Does this copy_to_kernel_nofault() write to the vmap() guard page hang UML
and trip KASAN?

On KUnit's default UML target (including kunit.py run --alltests, since
DRM_ETNAVIV_KUNIT_TEST defaults to KUNIT_ALL_TESTS), a kernel fault in the
vmalloc range hits the um_tlb_sync() branch before segv() checks
current->pagefault_disabled:

arch/um/kernel/trap.c:segv() {
    ...
	if (!is_user && address >=3D start_vm && address < end_vm) {
		err =3D um_tlb_sync(&init_mm);
		if (err =3D=3D -ENOMEM)
			report_enomem();
		if (err)
			panic("Failed to sync kernel TLBs: %d", err);
		goto out;
	}
	else if (current->pagefault_disabled) {
    ...
}

When no TLB sync is pending, um_tlb_sync() returns 0 and segv() returns to
the faulting store without jumping to segv_continue, causing an infinite
fault loop until the KUnit runner times out.

With CONFIG_KASAN=3Dy on UML, vmap() leaves the guard page poisoned and UML=
's
__put_kernel_nofault() uses a C put_unaligned() store in KASAN-instrumented
mm/maccess.c.  KASAN reports a vmalloc-out-of-bounds error before the store
faults, failing the test and tainting the kernel.

Removing the vmap() and copy_to_kernel_nofault() probe to test
etnaviv_pm_offset_in_bounds() directly avoids both issues and also lets the
test build as a module.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225103933.2552=
855-1-shawnq1@163.com?part=3D1
