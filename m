Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01E4606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfcJxFCD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C41910E688;
	Tue,  8 Dec 2026 03:45:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4747710E688
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 03:45:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7006B62010;
 Tue,  8 Dec 2026 03:45:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7661F00936;
 Tue,  8 Dec 2026 03:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796701519;
 bh=1jCG91GIhnS0qJNk9q+WFiRkIjf/y1nOzDhDvBsNpR0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BfcJxFCD6YWHgGTAa8VQ4vRSHVHD0DwAvY7Mo/bevw3m65e4wCKmr4pUNtRSupUtB
 g12qnI3ojQSzhpAPqWTOLnzsC45aQkSvzPVSSedsEhpw4/a8MZBwgH9sdteInm2e1q
 lrs1x0oGKE3uX3ee3wdt9lD6RmqztbLLwmoBRp7qlPLLqLceMBsmIiWwvaIqGNC99c
 eCO3D3cNewJuka4QL0k7la9kLLJoup9Pi+P1aMrU7bWe1EmrI5zWIMpgl+8VTD1Uhh
 qo0Equp1EgzuduH2ZDRtk80CiR1XOlepaehHg5wquK2dSS9kwDisyFNXBTk/YYDrip
 3RiEcNZuEuI1A==
Message-ID: <sashiko-outbox-255703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 34/34] gpu: nova-core: mm: keep BAR1 self-test page
 tables alive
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
In-Reply-To: <7f4417619c424dc70b56af326815d933ad327f3d.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <7f4417619c424dc70b56af326815d933ad327f3d.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 03:45:16 +0000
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nova-core: commit message wrongly claims temporary BarUser in
  run_self_test()
--

commit e476267818fd8958be7f7cd46fe57b76824d5671
Author: Zhi Wang <zhiw@nvidia.com>

gpu: nova-core: mm: keep BAR1 self-test page tables alive

This commit changes run_self_test() to lock bar_user.vmm instead of
allocating a temporary Vmm instance, keeping the installed BAR1 page
tables owned by the persistent BarUser until GPU teardown.

> The BAR1 self-test creates temporary Vmm and BarUser instances on the
> live BAR1 page directory. Dropping them releases their page-table pages
> while parent PDEs still point to those pages.

[ ... ]

> Use the supplied persistent BarUser for all tests so the installed page
> tables remain owned until GPU teardown.

[Severity: Low]
Is the commit message accurate in claiming that run_self_test() creates
a temporary BarUser?

Test 4 already uses the supplied bar_user since commit 05e647ea4069
("gpu: nova-core: mm: get rid of Arc<BarUser> in BarUserAccess"), so
this patch only replaces the temporary Vmm::new() in Tests 1-3 with
bar_user.vmm.lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D34
