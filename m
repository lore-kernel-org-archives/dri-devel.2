Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A48606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUHuqNQN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA3CC10FD88;
	Tue, 15 Dec 2026 12:14:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F3A410FE34
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:13:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 45A054160B;
 Tue, 15 Dec 2026 12:13:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED4B1F00936;
 Tue, 15 Dec 2026 12:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797336834;
 bh=h/VQmzCfeX5If+uPHev2zEBcrAknq8ly3HgoYXdS5TA=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=NUHuqNQNbExX9weESLZnyAffXKexT2lXWrFeKq2xF3Bo09G8JOY0llAoSYHyZgCSf
 rEA6i541XKC229ksYpFY9D7INxi83S8gsgHXDlzsF5JK9gq4Ltp90DAgav2voL1iTD
 4fEfMD1PLWNonN4AogAHUXYREtcdNHzJ7U0AxH2biXYjmjsrJq/esTjT58EeE9ReXL
 mJd4EeOBALGc+w4foZbcqHiyw5eAYbXaLGQGV+XTccT44+gs6nZ6XOFUi+tMU2QCbx
 7/J8Nr/mcTUVLbOw7N/8bLLV4OUHut0OpOokM/eI9003vAVFLkdkLbC+OtY5BnY5O9
 9W9eq3vZnwtaw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 13:13:50 +0100
Message-Id: <DNLAQD6AMXE2.16OSRQU8VJKS5@kernel.org>
Subject: Re: [PATCH] gpu: nova-core: resolve PCI resource index for all GPU
 BARs
Cc: "Eliot Courtney" <ecourtney@nvidia.com>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
To: "Alexandre Courbot" <acourbot@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261214-b4-r000-preqs-v1-1-0083b9985784@nvidia.com>
 <DNLAEA4WVGBP.1JS344S1R71BX@nvidia.com>
In-Reply-To: <DNLAEA4WVGBP.1JS344S1R71BX@nvidia.com>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 15, 2026 at 12:58 PM CET, Alexandre Courbot wrote:
> I think we can also consider having it at the PCI device layer, if
> that's possible at all.

I had this thought too when I first looked at this patch.  But this actuall=
y is
as common of a problem as one might think, and introducing different meanin=
gs of
what a bar index is may just lead to more confusion for most users. So, I'd=
 keep
this to nova-core for now.
