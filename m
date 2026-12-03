Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568C3606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OykDBhRM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9AB610E0DC;
	Thu,  3 Dec 2026 16:16:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F15FF10E0DC
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 16:16:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A57BB419B6;
 Thu,  3 Dec 2026 16:16:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4DC1F00893;
 Thu,  3 Dec 2026 16:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796314560;
 bh=BY0PjJBer+mlbbOm6fMn5QZ63T9GB5DFeOnxZrFjAss=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=OykDBhRMcmwmBht0wNkSGjNj54MUDk51vQ7nPhPLuR8sKeYhXrCN0QIFx3lMI1SML
 +aYV6sktGqKBsyp+pKd8+9Ro/rlWqeS7fJW/giDj8LKze66vcJjYpuAmdBboLEI0Xz
 RtYCJd/MKFmfohxd09i8xshRyCGKGEq+keIflmuORO7BcwD3MEsPKt/8xBZdBg/PPG
 rwM9JCMv+zsFJ1hH+K3QC/cIiqfG6g4vtExUneLVb2xYH3x5VdV8vUv1p9rw6FomzX
 q9l/kXy+UdsU1JSiJMBmL6S+zrR9IKS3I7XWJrPVoJzMiVpLbIHfQrcnZRB1pHygKt
 kEa+ZaMJJEULA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 17:15:52 +0100
Message-Id: <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
Subject: Re: [PATCH v6 0/7] Clk improvements
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, "Viresh Kumar"
 <viresh.kumar@linaro.org>, "Alice Ryhl" <aliceryhl@google.com>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Michal
 Wilczynski" <m.wilczynski@samsung.com>, "Drew Fustini"
 <fustini@kernel.org>, "Guo Ren" <guoren@kernel.org>, "Fu Wei"
 <wefu@redhat.com>, =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Tamir Duberstein" <tamird@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>, <linux-pm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-riscv@lists.infradead.org>, <linux-pwm@vger.kernel.org>,
 <linux-clk@vger.kernel.org>, <rust-for-linux@vger.kernel.org>, "Boris
 Brezillon" <boris.brezillon@collabora.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Maurice Hieronymus" <mhi@mailbox.org>
To: "Daniel Almeida" <daniel.almeida@collabora.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
In-Reply-To: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Oct 13, 2026 at 7:07 PM CEST, Daniel Almeida wrote:
> This series contains a few improvements that simplify clock handling for
> drivers.
>
> Patch 1 converts clk.rs to the kernel-vertical style for imports.
>
> Patch 2 replaces OptionalClk with Clk::get_optional(). There is no struct
> optional_clk in C, and Clk already allows a NULL pointer.
>
> Patch 3 implements the same typestate pattern that has been used
> successfully for Regulators. This is needed because otherwise drivers
> will be responsible for unpreparing and disabling clocks themselves and
> ultimately handling the reference counts on their own. This is
> undesirable. The patch automatically encodes this information using the
> type system so that no misuse can occur.
>
> Patch 4 adds guards that prepare and/or enable a clock for the lifetime
> of the guard without consuming the Clk, so that a driver can keep a
> long-lived Clk<Prepared> and enable it for scoped sections.
>
> Patch 5 makes things more convenient by offering devres-managed APIs. Thi=
s
> lets drivers set clock parameters once and forget about lifetime
> management.
>
> Patch 6 adds ExclusiveClk<T>, which holds rate exclusivity over a Clk<T>
> in any state until it is dropped.
>
> Patch 7 uses it in pwm-th1520 to lock the clock rate for the lifetime of
> the driver data.

Except for the devres one,

Acked-by: Danilo Krummrich <dakr@kernel.org>

Constraining the driver facing types with the Device<Bound> lifetime is fin=
e for
me to address in a follow up series.
