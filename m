Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F36B606A329
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dd29g5+R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BACC41134DF;
	Fri, 11 Dec 2026 15:46:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5420E1134CF
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:46:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DED894568C;
 Fri, 11 Dec 2026 15:46:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF801F01562;
 Fri, 11 Dec 2026 15:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797003960;
 bh=HQ8C+xKDWxFjKzLyoCTxlPOBVGUwYEXzWrvaMm1KuMI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dd29g5+RRTkd/nEvWN5WNuFG1bA/5SCb1QL1Wz/98utwVMRfHkd+zVk46UP7x+FJ9
 gDINMzazv1N8lDKQOG/x73mSDg3N2+mcOy/fh73KUB+rcgfmgWlpX8IBZ1pzEXE56a
 TY9uQ2caryTSO+eDWoVWnZmvDwORg6bywC2VXGaGbHFrSgkRw3nJ9yix1IgUpnt7pZ
 i6Gn68xX3PEVNWHDsNdx0t8gjejvzg0v60DpiSvHh4YjXXywlucCYCYn4mi+NPnfwY
 W4vJMBO3blmhcTeAkEDZxKz+QVMXe8iYdzuFoXNUADjgdX7J8TXW3QXjMXdr0dCnSG
 a5HBa6rtBMi3w==
Message-ID: <sashiko-outbox-263858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/habanalabs: reject oversized VMA in
 hl_hw_block_mmap()
To: "Li Sheng" <wirsbf@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211152921.3704854-1-wirsbf@gmail.com>
References: <20261211152921.3704854-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:46:00 +0000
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
- [Low] accel/habanalabs: commit message misstates 33-bit vm_pgoff mask
  width
--

commit 8f082dada552156b7c232eb3dd8c792e63465600
Author: Li Sheng <wirsbf@gmail.com>

accel/habanalabs: reject oversized VMA in hl_hw_block_mmap()

This commit adds bounds checks in hl_hw_block_mmap() to reject
vma->vm_pgoff or VMA sizes exceeding U32_MAX before truncating them to
u32 block_id and block_size.

> hl_hw_block_mmap() truncates both vma->vm_pgoff (up to 33 bits after
> HL_MMAP_OFFSET_VALUE_GET()) and (vma->vm_end - vma->vm_start) when
> assigning them to u32 block_id and block_size.

[Severity: Low]
Is the 33-bit claim for HL_MMAP_OFFSET_VALUE_GET() accurate on this tree?

In drivers/accel/habanalabs/common/habanalabs.h, HL_MMAP_OFFSET_VALUE_MASK
is defined as (0x0FFFFFFFFFFFull >> PAGE_SHIFT).  Because
DRM_ACCEL_HABANALABS depends on X86 && X86_64, PAGE_SHIFT is 12, so the
mask evaluates to 0xFFFFFFFF (32 bits, equal to U32_MAX).

Since __hl_mmap() is the only caller of hl_hw_block_mmap() and applies
HL_MMAP_OFFSET_VALUE_GET() before calling it, vma->vm_pgoff > U32_MAX in
hl_hw_block_mmap() is unreachable on mainline.

The commit message could note that this check is defensive (or for older
stable trees with a wider mask); if non-zero upper offset bits should be
rejected, the check would need to happen in __hl_mmap() before masking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211152921.3704=
854-1-wirsbf@gmail.com?part=3D1
