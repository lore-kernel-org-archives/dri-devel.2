Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADC3606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrqFBajk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 864A910ECAC;
	Mon, 14 Dec 2026 22:31:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF76A10ECAC
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:30:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D04B961D90;
 Mon, 14 Dec 2026 22:30:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742C01F00936;
 Mon, 14 Dec 2026 22:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797287456;
 bh=pYPh+8JOPiwI01jAPYpKUF20JLvdYPPSQLDkgale2WI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BrqFBajkzMjxIf4VwUmZqsp/Pwugn2CtD/hNQADhXxRGmfdTtqlHAhZ433S2Uf8GI
 DhPnjqbXqwr0xaf+PI1/5v4JsM2uPbuAzJluL5kzutbADmCYpanvDe8FGEs75VOAej
 okweXpCvbYqmUFEE6wwk7zL9XKw3RUqgYXrD22TjXll40/q7CYwf3cLwD24GFA4Evs
 OIPU/Tu3bzEEiA4sqbGgzFOtKIFvO5Bd3ijhktcTAeVGkqc4fknWL35aVCOg9IN+pK
 F6Gr2XDZvjp3vfQEpVk55sUKaW4nNiC3gLDv6DhmdcPfDYMt7WNBm+Ju9XiuvkuavR
 G/NjVaz72H9Qw==
Message-ID: <sashiko-outbox-269544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/vmwgfx: Fix use-after-free of the DX query context
To: "Zack Rusin" <zack.rusin@broadcom.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214221801.2890169-1-zack.rusin@broadcom.com>
References: <20261214221801.2890169-1-zack.rusin@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 22:30:56 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/vmwgfx: missing Signed-off-by trailer in commit message
--

commit 056208b1ea1a2528fcbd881be8c5e5c85a250d19
Author: Zack Rusin <zack.rusin@broadcom.com>

> drm/vmwgfx: Fix use-after-free of the DX query context
>
> When a DX query MOB is moved to system memory, the driver uses its
> context to read back the queries. Since context destruction doesn't
> take the binding_mutex, the context can be freed while the driver
> is still using it.
>
> Take the binding_mutex when setting and clearing the query MOB's
> context pointer, just as we already do when reading it. Make sure
> we don't clear the pointer if another context has since bound the
> same MOB.
>
> Fixes: fd11a3c0bd39 ("drm/vmwgfx: Add DX query support. Various fixes.")
> Reported-by: Zero Day Initiative <zdi-disclosures@trendmicro.com> # ZDI-C=
AN-33336
> Cc: stable@kernel.org

[Severity: High]
This commit is missing a Signed-off-by: trailer, which is required by the
Developer Certificate of Origin before a patch can be applied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214221801.2890=
169-1-zack.rusin@broadcom.com?part=3D1
