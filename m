Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0343606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEsfc+od
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D611A10F282;
	Tue, 29 Dec 2026 01:41:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A5EF10F282
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:41:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 42CCC60107;
 Tue, 29 Dec 2026 01:41:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F811F000DA;
 Tue, 29 Dec 2026 01:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798508465;
 bh=S2e0RHPxmW1uhyG0zJCikAQIyGxYnQvUnDcz4/PuJ98=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JEsfc+odYmDAsvpmbXaTMCPl9Rk7AQZIGBDPc6BkfbkhsZ7iFpYYkCawd42864sVP
 tOw03S9neRIULpGtqRTx1COwBYltKJfP5JPBEg0cnJxqchGlUPoSVjp/EBnx+aF/gc
 LWbxBaedhB9tSngPpwTIjPVNi+0PsqI39rnpItYatE3vPj0AxyxG6UDvxuT8iLHfMF
 5y7ABnriHjKqIeUY6U+oCuuz0ZD8OJWz7WFv+BJTJXpdLsVn8kYFwVxLUUNUYs3PAg
 nNRso9UY1pA11h7fbM1HiVs63+NYtv+Gor7B9SOx/qRCwhsckoQ1ZKbzvgDN7EZQff
 /gsgdXKAcfyWQ==
Message-ID: <sashiko-outbox-291042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu
 passthrough
To: "Chia-I Wu" <olvaffe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-remoteproc@vger.kernel.org
In-Reply-To: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 01:41:04 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] misc: fastrpc: missing Fixes trailer for commit 5bdab8e3f765
--

commit 8a327670a1a4761025d481e05dba8695f1fd8028
Author: Chia-I Wu <olvaffe@gmail.com>

> misc: fastrpc: skip remote heap with iommu passthrough
>
> Commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote heap into
> remoteproc IOMMU domain") maps remote heap into remoteproc iommu domain.
> When the domain is IOMMU_DOMAIN_IDENTITY, iommu_map is unnecessary and
> fails with -EINVAL. Skip iommu_map/iommu_unmap instead.
>
> Assisted-by: LLM
> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>

[Severity: Low]
This looks like a bug fix for IOMMU passthrough domains.  Should this
include:

  Fixes: 5bdab8e3f765 ("misc: fastrpc: map ADSP remote heap into remoteproc=
 IOMMU domain")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-adsp-=
v2-0-4605bb83dce9@gmail.com?part=3D3
