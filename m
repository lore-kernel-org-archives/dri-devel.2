Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743D2606A699
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oqww2+Fw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DCD0B10F557;
	Mon,  7 Dec 2026 20:40:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55FCD10F557
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 20:40:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0D01942392;
 Mon,  7 Dec 2026 20:40:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7936C1F00936;
 Mon,  7 Dec 2026 20:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796676028;
 bh=N9jFDFv/yb+0aCZXOqvmfWm0vShwd0d14enAygxgt0E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Oqww2+FwT3NdXqDoOiIM955elmkoWiUlT5BJtHWhOOBRjEyESmh9jPxwZU3fiO17N
 3qIwGDyDL9eMjCHLlDjADhmkd6uXdV3KJflRBIyeVo0IIBaKlBAtnK7ss4GNkdmGpn
 9PVTcEe79RHqAvKQBeplyXexYzur4rIgWc4XcNlFnh2Ml5d/5Ii66VoiBLVBcSbljP
 mlMLWeQzixzmig5RQYwKGyc7R8ujtZcXN8t/6uoPQ7cIKI3mT/hmEpq+ESgV1L9Q6O
 dnPMeU9Sp512VSHiHitZeyc7Db78opJgp7FF8rl0lpmPwgfYU54XsZC9X6I3XdRqIz
 c4ob1J51qvn1w==
Message-ID: <sashiko-outbox-255047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/34] gpu: nova-core: mm: borrow BarUser for
 temporary BAR1 access
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com,
 kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com,
 skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com,
 simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
 markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com,
 joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com,
 smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com,
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <53752d867c9cc1a18b624569807ebd91ab38e10c.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <53752d867c9cc1a18b624569807ebd91ab38e10c.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:40:26 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gpu: nova-core: commit message describes already-merged
  BarUser changes
--

commit b33912cabdb2969cd56a9b1bbe83ebf643201dce
Author: Zhi Wang <zhiw@nvidia.com>

> gpu: nova-core: mm: borrow BarUser for temporary BAR1 access
>
> Temporary BAR1 access needs a borrow of the GPU-owned BarUser. Store
> BarUser inline in Gpu and borrow it in BarUserAccess, avoiding a separate
> allocation and reference counting for these accesses. Update the existing
> self-test entry points to accept the borrowed interface.
>
> No functional change is intended.
>
> Cc: Alistair Popple <apopple@nvidia.com>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>

[Severity: Medium]
Does the commit message match the actual changes in this patch?

Storing BarUser inline in Gpu, borrowing it in BarUserAccess, and updating
the self-tests to take &BarUser were already merged in 224618807575 ("gpu:
nova-core: remove unnecessary Arc around BarUser") and 05e647ea4069 ("gpu:
nova-core: mm: get rid of Arc<BarUser> in BarUserAccess").

The diff only replaces &this.bar_user with this.bar_user.as_ref().get_ref()
in Gpu::run_selftests() and narrows bar_user::run_self_test() from
pub(crate) to pub(super).  Should this patch be dropped as a rebase remnant,
or rewritten to describe these two cleanups?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D10
