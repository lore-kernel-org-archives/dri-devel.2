Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E65606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KuS1PUcH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B61B410E072;
	Tue, 29 Dec 2026 11:56:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6B8910E072
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 11:56:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7D12A4372C;
 Tue, 29 Dec 2026 11:56:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2223C1F000DD;
 Tue, 29 Dec 2026 11:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798545381;
 bh=zSOpDY1DQALOzIFMLWuyqXdDNeFV62VV5HInpELn6Vk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KuS1PUcHnHy0G1FpV+F+IIR3rOZE3mnQslwD2l6DMd2O/cDhjCompX+c+QVVMe1Ps
 OKrFbxx4fJY/ebckQPfhfGrH/zBKIAzI9gRwtEmbac/GeX3d1vzs17l1wv7cXyD5sX
 4b1U+BhK2M0hHL9kZ8Wc4T4UAXAFcKaDOjfZAjf9V8f/F8hKvakBjk7JhjCGpqZbbV
 8lyrWX7NR6n+b6cTUck9XHtjq8QB4AOt4Ruu9199PR+NN/qiYNbDaFdqqMzWkg0WHl
 x41+kFCgTkHZAImwFpSe8uwiL2i21gyr20QNS+N51lWvE3oIlyDRUw4P/csCCKopjQ
 x335e6t/HOBYw==
Message-ID: <sashiko-outbox-291470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/12] clk: sprd: Handle divider_get_val() errors
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-sunxi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 wsa+renesas@sang-engineering.com
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-10-7a2384e5ab56@amlogic.com>
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
 <20261229-clk-divider-get-val-checks-v1-10-7a2384e5ab56@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 11:56:20 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: sprd: unreachable error check contradicts commit message
  and Fixes tag
--

commit a5686f7ec1a1f73741b183d5a284a0f8b9ff4cd8
Author: Jian Hu <jian.hu@amlogic.com>

> clk: sprd: Handle divider_get_val() errors
>
> divider_get_val() returns -EINVAL when the requested rate cannot be
> represented by the divider table or flags. sprd_div_helper_set_rate()
> stores the result in an unsigned long and writes it shifted into the
> divider register without checking for an error, so an invalid rate
> corrupts the register instead of failing.
>
> Store the result in an int and return the error before updating the
> register.
>
> Fixes: e3f05d3b18e6 ("clk: sprd: add divider clock support")
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>

[Severity: Low]
Can divider_get_val() ever return an error here?

sprd_div_helper_set_rate() passes NULL for table and 0 for flags, so
_is_valid_div() unconditionally returns true and divider_get_val() never
returns -EINVAL.  The clamped result is always non-negative for all
Spreadtrum divider widths (1 to 6), making the val < 0 check unreachable.

In addition, clk_change_rate() discards the return value of
core->ops->set_rate(), so returning an error here would not fail
clk_set_rate().

Because commit e3f05d3b18e6 ("clk: sprd: add divider clock support") did
not introduce a register-corruption bug, the Fixes: tag should be dropped
to avoid unnecessary stable backports, and the commit message revised if
the change is kept as a defensive cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-clk-divide=
r-get-val-checks-v1-0-7a2384e5ab56@amlogic.com?part=3D10
