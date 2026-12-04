Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71480606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPqrP+gx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF81510E7F4;
	Fri,  4 Dec 2026 12:23:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A8E610E7F4
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 12:23:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DF84540A7B;
 Fri,  4 Dec 2026 12:23:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3648C1F000CE;
 Fri,  4 Dec 2026 12:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796387012;
 bh=0Omp/p3K+X7cmKEVVucfFFylSfuGJv3Ij1c3+ksHsto=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=FPqrP+gx8CdKFkUX3igqoRLvF1avO19KkReDM06MBRKt7X88P3qOLHm+HJadDaSfX
 r+nZBNTCSgoSvoBNYzgfhcMzDb0h9rVRmnJUUhnmFW0EqrW9PKKfCWaPq9PL/upoL4
 V8/Ps4JMfoMW+Iwf8GjQ96/40pWdUMQpqVC+NP78HgamHOA96jN3o9iY4O/tLdObQT
 A/gmg7Tat4KZUJc00k9RrjbYdLf8gB2QkxelLPmAezsg7eMoqNBY9DuioaMViRB3Ra
 191KMZT9QvX8Q2BAjq2J1bk1WQK4WXzyueL3sbP9YKDcIHvx1+T141wOhJbYENw3b2
 hrPgnJAkLYEQQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:23:29 +0100
Message-Id: <DNBY1RISPQVS.1K9Q9UXO0PN4K@kernel.org>
Subject: Re: [PATCH] gpu: nova-core: migrate to `kernel::num::casts`
Cc: "Gary Guo" <gary@garyguo.net>, "Gary Guo" <gary@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>
To: "Alexandre Courbot" <acourbot@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261130-dev-nova-num-v1-1-6f8e19907b9d@garyguo.net>
 <DNA1TZ0WZKWN.1F08MI3NYYCZA@nvidia.com>
 <DNA9RV0UX5G4.2TDR5PSQM2FPC@garyguo.net>
 <DNBX6Q4QNPBA.YD1QCKC4X80A@nvidia.com>
In-Reply-To: <DNBX6Q4QNPBA.YD1QCKC4X80A@nvidia.com>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 12:42 PM CET, Alexandre Courbot wrote:
> The latter because there is a lot of stuff in-flight at the moment, but
> we can have a LLM take care of that.

Agreed, and in this case the conflicts should be rather insignificant and
straightforward to resolve.

More in general, due to the nature of the project we'll always have a lot o=
f
work in flight, so there will always be some interactions.

Of course it has to be looked at case by case and it can make sense to hold=
 back
a patch that significantly interacts with something that e.g. has been in f=
light
for a while and is close to land, but in general once a patch is ready we s=
hould
try to land it as soon as possible.

Especially when in-flight series need a respin anyway I rather have them re=
solve
a potential conflict than e.g. defer a refactor (especially when they are
motivated by core infrastructure changes) as it helps to reduce overall
maintainance cost.
