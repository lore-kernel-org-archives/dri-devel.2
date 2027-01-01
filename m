Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AD1606A685
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 02:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrUL7txt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 171EA10E95C;
	Fri,  1 Jan 2027 02:07:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE7F310E451
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 02:07:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7843E40864;
 Fri,  1 Jan 2027 02:07:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401A01F000C4;
 Fri,  1 Jan 2027 02:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798769271;
 bh=Ijzqg6kw5IJPbLTFj3JSZhUH/yxt+gK2E6RGZDxRwcc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lrUL7txtxqXGTCrv0hWGTWVvWN+oGCzBARmXpYgOPxptvj98oKAedGhnj5BYeDd9F
 oqGaDYYF5PsCZW9+MEba2o1Z9gFn62Uc2wNfW7ePT2SZQM2q/Cc1j6qqLHajewkvBs
 HVr1yVqvyfeXaC9PYv8SD0RBytuaRKQe9ftWV5USWkkN3x2DPzNsS7+EcgRJDLMWc7
 r/mGrhwKxhIEUxzi4pKkTlgM0CYNG2/Kb4kQX4RHg9ClVZBZnq8enJVYcFkt50Syr0
 N/fcGs3pag5oYapgl4qcWIkA6NMoaf5gGCWqWXcfBTSldvbCEilN3Leg6s49L24Hz2
 IYnF+XcGk/hQg==
Message-ID: <sashiko-outbox-294453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/qaic: record BO metadata only after prepare succeeds
To: 15515732093@163.com
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <179876868887.6329.422235625523487865.prepare.e2622a1b9161740f@163.com>
References: <179876868887.6329.422235625523487865.prepare.e2622a1b9161740f@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 02:07:50 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] accel/qaic: pasted mbox headers in commit body and Author/SoB
  mismatch
--

commit 571ce52c2d9c5d83291e5a721f945399fcdfeac6
Author: 15515732093@163.com <15515732093@163.com>

> accel/qaic: record BO metadata only after prepare succeeds
>
> From Hao Liu <15515732093@163.com> Fri Jan  1 00:00:00 2027
> From: Hao Liu <15515732093@163.com>
> Date: Fri, 1 Jan 2027 00:00:00 +0000
> Subject: [PATCH] accel/qaic: record BO metadata only after prepare succee=
ds
>
> If qaic_prepare_bo() fails, it still records the BO direction, DBC, and
> slice count. The attach ioctl returns before setting bo->sliced, so
> the metadata does not match the BO state. Consumers reject unsliced
> BOs. Record the metadata only after the BO mapping succeeds.
>
> Fixes: 76d42aa951ae ("accel/qaic: Update BO metadata in a central locatio=
n")
> Signed-off-by: Hao Liu <15515732093@163.com>

[Severity: Low]
The commit body starts with pasted mbox and email headers, and the commit
Author is recorded as 15515732093@163.com instead of Hao Liu, mismatching
the Signed-off-by line.

Because the mbox "From " line precedes the in-body "From:" header, git am
leaves all four lines in the changelog and keeps the email address as the
Author name.  Resending without the pasted mbox headers (keeping only an
in-body "From:" line first if needed) will fix both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179876868887.6329.4=
22235625523487865.prepare.e2622a1b9161740f@163.com?part=3D1
