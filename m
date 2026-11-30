Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D25F606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDcnIcEJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDB6410E106;
	Mon, 30 Nov 2026 14:56:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4125D10E106
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 14:56:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AA83940107;
 Mon, 30 Nov 2026 14:56:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D450A1F0089C;
 Mon, 30 Nov 2026 14:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796050581;
 bh=DJh78ZEkP6TfA7PfDF2j+gFQ8pb6/XmW2UXfHr5ExmY=;
 h=Date:From:To:Subject:In-Reply-To:References:Cc;
 b=dDcnIcEJvI+fHBB9bRcvgLugPL6EiMaCttCFDbJ2vh1Rlj3ou+luEod40V6ixiHd2
 1WaKEAxvwVQkZMZEs75q5c4iJSAXDzU2+MSpWRwgmoUo4enEPk1nRsOGNj1p/LuOZ1
 aF9yC3SYQ8vmsXqG6Qc4yUZ/3FLiaPlGCcUbYfIdTFg1+SNM4+CaXW4U3Sw6uf9hFi
 3ujDQSTjucfrODkODxqxdV+NsFvWc6wX9UpQGQKxwsYNyhpQ1suyv3qlWUheUlSWmo
 1zpMly+h2YMOY14D06w4mwwIG4bGKMTtfdM0rpFjlTeZYgqit3DHOkcCqqacLqX/Bj
 nLJ0qZuZV+QMQ==
Message-ID: <039937c360418f10c5761c3d4e10b5b6@kernel.org>
Date: Mon, 30 Nov 2026 14:56:18 +0000
From: "Maxime Ripard" <mripard@kernel.org>
To: =?utf-8?b?SmFuIENsYXXDn2Vu?= <jan.claussen10@web.de>
Subject: Re: [PATCH v6 1/8] drm/connector: Fix typo in colorspace error
 messages
In-Reply-To: <20261121160725.6344-2-jan.claussen10@web.de>
References: <20261121160725.6344-2-jan.claussen10@web.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, "David
 Airlie" <airlied@gmail.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "Simona Vetter" <simona@ffwll.ch>, "Thomas
 Zimmermann" <tzimmermann@suse.de>
Content-Transfer-Encoding: quoted-printable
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
X-Archived-By: <archiver.kernel.org>

On Sat, 21 Nov 2026 17:06:53 +0100, Jan Clau=C3=9Fen wrote:
> Change provded to provided.
>=20
> Signed-off-by: Jan Clau=C3=9Fen <jan.claussen10@web.de>

Acked-by: Maxime Ripard <mripard@kernel.org>

Thanks!
Maxime
