Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11C3606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EO4zKi9V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A09810FA2D;
	Mon, 14 Dec 2026 20:03:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8B1610E830
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:03:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 984D84038B;
 Mon, 14 Dec 2026 20:03:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E981F00936;
 Mon, 14 Dec 2026 20:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797278593;
 bh=Qq8TQ2KMUJl6F70eOW/r6DIT5qFAYNbk4PEfPjaB+/U=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EO4zKi9VBmV9L3uYE5JD+8K2OcoitqmXiz7y1yKyJI7WDAy62b7gxCzv76KXfR0ha
 Ixt9PrGSFvS38i+hdZ3HD9Q8LSSiPzm1F4PZuJXghXotMHZOg9f7+/tYitVwCa78cF
 tSbKDj5Cx83lO1BriFZ7axP6GcyQHrpJQq/cyVUNMDR59lCa0YJuIo/R379+x1n3In
 1POji/Qqv1V+dAtV2vnFnT3UTLnvwiN5Or8SHB3FxtxCMgzStETh3joIExyKmZ6aEa
 3691u1/lUlqwhHYwaLMM/8qgnXvCa7RBscwioY4NUMN662Jfm00uCpqqFWbSSCu86j
 ySQbWxS51+xXw==
Message-ID: <sashiko-outbox-269399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Signed-off-by: Jan Jager <janjager843@gmail.com>
To: "Jan Jager" <janjager843@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214195639.112305-1-janjager843@gmail.com>
References: <20261214195639.112305-1-janjager843@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:03:12 +0000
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
- [Low] drm/mipi-dsi: missing commit subject line and misspelled
  function name
--

commit a3734119bd2a55b777c7061aa5925fe7f91a8279
Author: Jan Jager <janjager843@gmail.com>

> Signed-off-by: Jan Jager <janjager843@gmail.com>
>
> TODO: Transition away from using deprecated MIPI DSI functions.
> Remove the mipi_dsi_shutdown_peripherals() and
> mipi_dsi_turn_on_peripheral() functions.
> Put their bodies inside the _multi() functions.
> This removes an unnecessary function call and makes code more readable.
>
> Signed-off-by: Jan Jager <janjager843@gmail.com>

[Severity: Low]
The commit message has a duplicate Signed-off-by line where the subject
line belongs, leaving the commit without a summary title for git log and
patch headers.

Also, the body names mipi_dsi_shutdown_peripherals(), whereas the removed
function is mipi_dsi_shutdown_peripheral().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214195639.1123=
05-1-janjager843@gmail.com?part=3D1
