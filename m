Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E70E606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQmwwmK7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05C4010ED3E;
	Sun, 20 Dec 2026 22:26:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AF3010ED3E
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:26:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7DA3843685;
 Sun, 20 Dec 2026 22:26:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8A11F000DA;
 Sun, 20 Dec 2026 22:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797805572;
 bh=ujbyP0gGM31Njdv8fSmAJa5k3ZkRFmby5aixkXlFjU8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PQmwwmK7R7wBAjmbBTaUVwxuwC7bdXf0KqCXy+j6n+wjHfvT9CBSmiSOHV2Ar65iV
 2XfQAbLUrx749d3qckZchJrPY7pI6YVpISZdTqFj9IaLWsV+HVPLshsuJXNScNlCDb
 4SGYvK4kZevR0Faw/fnq0+9QlkPGf2uRSmBeJReksMxQUmomspPf5HC6n6unzhcUij
 DeoxdQpFMRr48Hta+X+zEDMkAXYeFq+JEcRCJwbaK5lvwhGfkEWPLf22GuKQB8YAih
 hUFqLSmPpeRasNiev5DFQPP+q3EqAHQ4Hoz3ZbimLDEtGMkg4amHMhFURgTblLDbPt
 BzsLij9ovHdAA==
Message-ID: <sashiko-outbox-280685@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/9] drm/etnaviv: Stop the IRQ handler and the sync
 point worker for hang recovery
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-2-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
 <20261220-etnaviv-gpu-freq-trace-v3-2-87db5bb351af@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 22:26:11 +0000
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/etnaviv: missing mandatory Signed-off-by trailer in commit
  message
--

commit 1d8219ea2d06ef423a27b5dbfc7e2b239e367732
Author: Christian Gmeiner <cgmeiner@igalia.com>

> drm/etnaviv: Stop the IRQ handler and the sync point worker for hang reco=
very
>
> Hang recovery frees all events, but the IRQ handler or a queued sync
> point worker can free the same events. The worker also restarts the FE
> of the reset GPU. Disable the IRQ and flush the worker first.
>
> Fixes: a8c21a5451d8 ("drm/etnaviv: add initial etnaviv DRM driver")
> Fixes: 357713ce9bc8 ("drm/etnaviv: add 'sync point' support")
> Cc: stable@vger.kernel.org

[Severity: High]
This commit is missing a Signed-off-by trailer.  Every Linux kernel patch
requires a Signed-off-by line certifying the Developer Certificate of
Origin before it can be applied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-etnaviv-gp=
u-freq-trace-v3-0-87db5bb351af@igalia.com?part=3D2
