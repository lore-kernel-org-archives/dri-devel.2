Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8C9606A339
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Da/UDxNA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3185910FB39;
	Tue, 22 Dec 2026 14:51:44 +0000 (UTC)
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AA8A10FB2D
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:51:37 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jtykb0KPJzKmGZ;
 Tue, 22 Dec 2026 15:51:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1797951095; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sqf22ac78GiXaJeKryoJeeGxK4SK5bf2BJMDkogQjw4=;
 b=Da/UDxNAo0VUvOb+Fvjd/0ry4X0re0TYd+G7CGGFuKnwPehy6Z0Jn4/RPGqHRG1ocPlbZU
 NS/8qfOZySvhxzcU+1l3a4AHP9p59XckBr4E37DjzavnLmDoLf8bVHXmDc1nrDchQ5iBPU
 5aCpeQ0uiP/8/zsuto/oQBKtLGzZSfA5aZdctmgRVotWSgTKKjfJ6BlCVMW4ilXOaAzG5l
 O6nc3HrWT+nm73inj1nzL1D0rDstWvm3TGJoUpKMJ+ezSDc2o8AY8aDS0O09oxpvBOmJU1
 lAPaFIldkV6vrbc9bZ/rN/zjVcynpP+abefIOlv5/MUR0FNICqfbDj2SZAeprA==
Message-ID: <d367de240ff1c1ef18b0ccef5f6643c207da47b7.camel@mailbox.org>
Subject: Re: [PATCH v2] dma-buf/dma-fence: Mark two callbacks as deprecated
From: Philipp Stanner <phasta@mailbox.org>
To: Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>, Philipp
 Stanner <phasta@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 dakr@kernel.org
Cc: linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Date: Tue, 22 Dec 2026 15:51:33 +0100
In-Reply-To: <c783ded7-7d87-433b-814e-0631b0418bcc@amd.com>
References: <20261012171939.390365-2-phasta@kernel.org>
 <c783ded7-7d87-433b-814e-0631b0418bcc@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-META: gfxgoct789i7qdhkfcwhykc9suks5k5o
X-MBO-RS-ID: 19d3c01980455bea644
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
Reply-To: phasta@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-10-13 at 08:50 +0200, Christian K=C3=B6nig wrote:
> On 10/12/26 19:19, Philipp Stanner wrote:
> > dma_fence's backend_ops functions ops->wait() and ops->release() are
> > problematic because they prevent fence producers from unloading.
> > Moreover, they can easily be implemented through simpler means more
> > aligned with the dma_fence contract.
> >=20
> > Since the declared goal of dma_fence is to move towards an
> > implementation that supports driver-unload in all circumstances, we mus=
t
> > prevent more parties from implementing those callbacks.
> >=20
> > Deprecate ops->release() and ops->wait() and document what users should
> > do instead.
> >=20
> > Signed-off-by: Philipp Stanner <phasta@kernel.org>
>=20
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>=20
> Going to push it to drm-misc-next later today.

Seems we forgot :)

I pushed it now. Thx.

P.
