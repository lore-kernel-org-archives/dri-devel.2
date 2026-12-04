Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD19F606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=dBrOOmuZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39B7110E828;
	Fri,  4 Dec 2026 20:35:29 +0000 (UTC)
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com
 [165.173.182.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBA2210E828
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 20:35:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796416518; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=mhQjxgssoYB3Zc8tHM5duyBBPaNii28jjjvM3lXxM/G111mCSeZvzTATqNThGaX/YI/q5YwftJM1PZ8HB57XJKOQk5Yk1qTbd0eSNPQZ/nMe/2+XLok6pn9OefFiwf//ONLaEiFh1K9YZ0b8GYsvhCaFt6hadQh4Ws/8UGGfTXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796416518;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=ZuSWI+FbN8UQsytynEhM89A6RcSj0i9GRsUHdQgi7R8=; 
 b=YKYu3jt0VXGxC1V5+Bki59PuLsyoBdyvMo1TCALMECpKbvjY/INyl1Gs8O80FrzmsjifD16yqbwu2mmWWp8EToOayT6HzhOHaeKtSHeHV8jnkkdA5NhuRLK4nI2Lu+BunCSTh0wH/Zek8Mah0jgcAjudzQ4cDzbejNRTf6Sp1VE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
 dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=dBrOOmuZa/nNjB/Rol4a+xGEtxArOjpq/yTInTyom47NhFk9ph+hA2s3s7nY0Duu0BKolstkWE4+nQUFoZF+8x48UTEIrmf8YUmMqdLHCf7K7UT8QAOwJkx8NsbXEVR9X9a85o+Z0X0AYkkXLx8kA/AAyBHeZ/dJaggjSXRBmzw=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=ZuSWI+FbN8UQsytynEhM89A6RcSj0i9GRsUHdQgi7R8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796416516523197.20335998746998; 
 Fri, 4 Dec 2026 12:35:16 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/3] drm/tyr: use pin-init self-referential support
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261130231950.955224-1-dakr@kernel.org>
Date: Fri, 4 Dec 2026 17:34:59 -0300
Cc: aliceryhl@google.com, airlied@gmail.com, simona@ffwll.ch,
 lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org, boqun@kernel.org,
 bjorn3_gh@protonmail.com, a.hindborg@kernel.org, tmgross@umich.edu,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <4A20ABD0-3C29-4EB2-BD92-030914C3A07D@collabora.com>
References: <20261130231950.955224-1-dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 30 Nov 2026, at 20:19, Danilo Krummrich <dakr@kernel.org> wrote:
>=20
> This series uses pin-init's self-referential support to replace Arcs =
for
> resources whose lifetimes are bounded by their owners.
>=20
> It also cleans up lifetime names and simplifies firmware loading =
cleanup with
> ScopeGuard.
>=20
> Changes in v2:
> - Use generic names for covariant lifetime parameters and resource =
names
>  for invariant ones.
> - Include VmAsData, GpuVmData, the VM operation types and =
PtUpdateContext
>  in the lifetime cleanup.
> - Drop the pin-init lint suppression patch and temporarily allow
>  clippy::multiple_bound_locations in Tyr instead.
>=20
> Danilo Krummrich (3):
>  drm/tyr: clarify resource lifetime names
>  drm/tyr: use pin-init self-referential support
>  drm/tyr: use ScopeGuard for firmware loading cleanup
>=20
> drivers/gpu/drm/tyr/driver.rs            |  38 +++--
> drivers/gpu/drm/tyr/fw.rs                | 151 +++++++++----------
> drivers/gpu/drm/tyr/gem.rs               |  15 +-
> drivers/gpu/drm/tyr/mmu.rs               |  56 ++++----
> drivers/gpu/drm/tyr/mmu/address_space.rs |  54 +++----
> drivers/gpu/drm/tyr/tyr.rs               |   5 +
> drivers/gpu/drm/tyr/vm.rs                | 175 +++++++++++------------
> 7 files changed, 247 insertions(+), 247 deletions(-)
>=20
>=20
> base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
> --=20
> 2.56.1
>=20

For the whole series,

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Tested-by: Daniel Almeida <daniel.almeida@collabora.com>


